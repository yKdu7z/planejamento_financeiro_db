<?php

// Modelo da configuração da nuvem (InfinityFree).
// 1. Copie este arquivo com o nome config.producao.php (mesma pasta).
// 2. Preencha com os dados do painel do InfinityFree > "MySQL Databases".
// 3. Envie o config.producao.php para o servidor. Ele NÃO vai para o GitHub (.gitignore).
return [
    'banco' => [
        'host'  => 'sqlXXX.infinityfree.com', // "MySQL Hostname"
        'porta' => 3306,
        'nome'  => 'if0_XXXXXXXX_financeiro', // "MySQL Database Name"
        'usuario' => 'if0_XXXXXXXX',          // "MySQL Username"
        'senha' => 'SENHA_DO_PAINEL',         // "MySQL Password" (a mesma da conta de hospedagem)
    ],
];
