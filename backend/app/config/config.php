<?php

// Configuração do banco lida de variáveis de ambiente.
// Em produção (InfinityFree) os valores ficam no arquivo .env na raiz do projeto,
// que NÃO vai para o GitHub; o modelo é o .env.example.
// Sem .env (ambiente local no WAMP), valem os padrões do MySQL do WAMP.

$arquivoEnv = dirname(__DIR__, 3) . '/.env';
$env = [];
if (is_file($arquivoEnv)) {
    foreach (file($arquivoEnv, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES) as $linha) {
        $linha = trim($linha);
        if ($linha === '' || $linha[0] === '#' || !str_contains($linha, '=')) {
            continue;
        }
        [$chave, $valor] = array_map('trim', explode('=', $linha, 2));
        $env[$chave] = trim($valor, "\"'");
    }
}

$ler = fn (string $chave, string $padrao) => $env[$chave] ?? (getenv($chave) !== false ? getenv($chave) : $padrao);

return [
    'banco' => [
        'host'    => $ler('DB_HOST', 'localhost'),
        'porta'   => (int) $ler('DB_PORT', '3306'),
        'nome'    => $ler('DB_NAME', 'planejamento_financeiro'),
        'usuario' => $ler('DB_USER', 'root'),
        'senha'   => $ler('DB_PASS', ''),
    ],
];
