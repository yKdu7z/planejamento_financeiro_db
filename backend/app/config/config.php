<?php

// Rodando no computador (WAMP): usa o MySQL local.
// Rodando na nuvem (InfinityFree): usa config.producao.php, que fica fora do Git
// porque contém a senha do banco (veja config.producao.exemplo.php).
$servidor = strtolower($_SERVER['SERVER_NAME'] ?? 'localhost');
$ehLocal = in_array($servidor, ['localhost', '127.0.0.1', '::1'], true);

if (!$ehLocal) {
    $producao = __DIR__ . '/config.producao.php';
    if (!is_file($producao)) {
        throw new RuntimeException('Falta o arquivo backend/app/config/config.producao.php no servidor.');
    }
    return require $producao;
}

return [
    'banco' => [
        'host'  => 'localhost',
        'porta' => 3306,
        'nome'  => 'planejamento_financeiro',
        'usuario' => 'root',
        'senha' => '',
    ],
];
