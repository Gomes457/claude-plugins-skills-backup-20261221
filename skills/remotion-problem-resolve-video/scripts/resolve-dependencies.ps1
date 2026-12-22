$ErrorActionPreference = 'Stop'

$projectRoot = Join-Path (Split-Path -Parent $PSScriptRoot) 'examples\poco-artesiano'
if (-not (Test-Path (Join-Path $projectRoot 'package.json'))) {
    throw "Não encontrei package.json em: $projectRoot"
}

Push-Location $projectRoot
try {
    Write-Host 'Gerando package-lock.json a partir do package.json, sem executar scripts de instalação...'
    & npm install --package-lock-only --ignore-scripts --no-audit --fund=false
    if ($LASTEXITCODE -ne 0) {
        throw "npm não conseguiu resolver as dependências (código $LASTEXITCODE). Verifique a conexão e tente novamente."
    }

    if (-not (Test-Path 'package-lock.json')) {
        throw 'O npm terminou sem gerar package-lock.json.'
    }

    Write-Host 'Validando a árvore de dependências...'
    & npm ls --all --package-lock-only
    if ($LASTEXITCODE -ne 0) {
        Write-Warning 'npm ls reportou problemas na árvore. Revise a saída antes de instalar.'
    }

    Write-Host 'Consultando avisos de segurança do npm...'
    & npm audit --json | Out-File -Encoding utf8 'npm-audit-report.json'
    $auditExitCode = $LASTEXITCODE
    if ($auditExitCode -ne 0) {
        Write-Warning "npm audit reportou avisos ou não conseguiu consultar o registro (código $auditExitCode). Leia npm-audit-report.json."
    }

    Write-Host "Concluído. Lockfile: $projectRoot\package-lock.json"
    Write-Host "Relatório de auditoria: $projectRoot\npm-audit-report.json"
} finally {
    Pop-Location
}
