// Back-end em PHP: <pasta do site>/backend/... (caminho relativo, funciona no WAMP e na nuvem)
const API_BASE = 'backend';

// Quem está logado é controlado pela sessão do PHP (cookie).
// Aqui guardamos só os dados do usuário para exibir na tela (nome, moeda).
const Sessao = {
  salvar(usuario) {
    localStorage.setItem('pf_usuario', JSON.stringify(usuario));
  },
  logado() {
    return Boolean(localStorage.getItem('pf_usuario'));
  },
  usuario() {
    const raw = localStorage.getItem('pf_usuario');
    return raw ? JSON.parse(raw) : null;
  },
  limpar() {
    localStorage.removeItem('pf_usuario');
  },
  exigirLogin() {
    if (!this.logado()) {
      window.location.href = 'index.html';
    }
  },
};

async function api(caminho, opcoes = {}) {
  const headers = { 'Content-Type': 'application/json', ...(opcoes.headers || {}) };

  // PUT e DELETE vão como POST + ?_method=..., pois hospedagens gratuitas costumam
  // bloquear esses métodos (o back-end restaura o método em Request.php)
  let url = `${API_BASE}${caminho}`;
  let metodo = (opcoes.method || 'GET').toUpperCase();
  if (metodo === 'PUT' || metodo === 'DELETE') {
    url += `${url.includes('?') ? '&' : '?'}_method=${metodo}`;
    metodo = 'POST';
  }

  const resposta = await fetch(url, { ...opcoes, method: metodo, headers, credentials: 'same-origin' });

  // Sessão expirada: volta para o login (exceto na própria tentativa de login)
  if (resposta.status === 401 && caminho !== '/auth/login') {
    Sessao.limpar();
    window.location.href = 'index.html';
    return;
  }

  const dados = await resposta.json().catch(() => ({}));

  if (!resposta.ok) {
    throw new Error(dados.erro || 'Ocorreu um erro inesperado.');
  }
  return dados;
}

function formatarMoeda(valor, moeda = 'BRL') {
  const numero = Number(valor) || 0;
  try {
    return numero.toLocaleString('pt-BR', { style: 'currency', currency: moeda });
  } catch {
    return `R$ ${numero.toFixed(2)}`;
  }
}

function formatarData(data) {
  if (!data) return '-';
  const [ano, mes, dia] = data.split('-');
  return `${dia}/${mes}/${ano}`;
}

function hojeISO() {
  return new Date().toISOString().slice(0, 10);
}

// Escapa caracteres especiais antes de inserir texto em HTML (proteção contra XSS).
// Todo dado vindo do usuário ou do servidor passa por aqui antes de ir para innerHTML.
function escaparHtml(valor) {
  return String(valor ?? '').replace(/[&<>"']/g, (c) => ({
    '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;',
  })[c]);
}
