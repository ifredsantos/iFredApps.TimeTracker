# Script de Migração Automática
# Este script automatiza a inclusão dos projetos iFredApps.Lib no repositório

param(
    [switch]$DryRun = $false
)

$ErrorActionPreference = "Stop"

Write-Host "================================" -ForegroundColor Cyan
Write-Host "Migração Automática de Bibliotecas" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

if ($DryRun) {
    Write-Host "??  MODO DRY RUN - Nenhuma alteração será feita" -ForegroundColor Yellow
    Write-Host ""
}

# Configurações
$repoRoot = Get-Location
$libSource = "D:\DotNet\iFredApps.Lib"
$libWpfSource = "D:\DotNet\iFredApps.Lib.WPF"
$libDest = Join-Path $repoRoot "iFredApps.Lib"
$libWpfDest = Join-Path $repoRoot "iFredApps.Lib.WPF"
$csprojPath = Join-Path $repoRoot "iFredApps.TimeTracker.UI\iFredApps.TimeTracker.UI.csproj"

Write-Host "?? Verificando estrutura de diretórios..." -ForegroundColor Yellow

# Verificar se as fontes existem
if (-not (Test-Path $libSource)) {
    Write-Host "? Pasta não encontrada: $libSource" -ForegroundColor Red
    Write-Host "   Ajuste a variável `$libSource no script ou crie o repositório no GitHub" -ForegroundColor Gray
    exit 1
}

if (-not (Test-Path $libWpfSource)) {
    Write-Host "? Pasta não encontrada: $libWpfSource" -ForegroundColor Red
    Write-Host "   Ajuste a variável `$libWpfSource no script ou crie o repositório no GitHub" -ForegroundColor Gray
    exit 1
}

if (-not (Test-Path $csprojPath)) {
    Write-Host "? Arquivo não encontrado: $csprojPath" -ForegroundColor Red
    exit 1
}

Write-Host "? Estrutura verificada!" -ForegroundColor Green
Write-Host ""

# Passo 1: Copiar bibliotecas
Write-Host "?? Passo 1: Copiando bibliotecas..." -ForegroundColor Yellow

if (-not $DryRun) {
    if (Test-Path $libDest) {
        Write-Host "   ??  iFredApps.Lib já existe, pulando..." -ForegroundColor Yellow
    } else {
        Copy-Item -Path $libSource -Destination $libDest -Recurse
        Write-Host "   ? iFredApps.Lib copiado" -ForegroundColor Green
    }

    if (Test-Path $libWpfDest) {
        Write-Host "   ??  iFredApps.Lib.WPF já existe, pulando..." -ForegroundColor Yellow
    } else {
        Copy-Item -Path $libWpfSource -Destination $libWpfDest -Recurse
        Write-Host "   ? iFredApps.Lib.WPF copiado" -ForegroundColor Green
    }
} else {
    Write-Host "   [DRY RUN] Copiaria:" -ForegroundColor Gray
    Write-Host "   - $libSource -> $libDest" -ForegroundColor Gray
    Write-Host "   - $libWpfSource -> $libWpfDest" -ForegroundColor Gray
}

Write-Host ""

# Passo 2: Atualizar .csproj
Write-Host "?? Passo 2: Atualizando referências no .csproj..." -ForegroundColor Yellow

$csprojContent = Get-Content $csprojPath -Raw

$oldRef1 = '<ProjectReference Include="..\..\iFredApps.Lib.WPF\iFredApps.Lib.WPF.csproj" />'
$newRef1 = '<ProjectReference Include="..\iFredApps.Lib.WPF\iFredApps.Lib.WPF.csproj" />'

$oldRef2 = '<ProjectReference Include="..\..\iFredApps.Lib\iFredApps.Lib.csproj" />'
$newRef2 = '<ProjectReference Include="..\iFredApps.Lib\iFredApps.Lib.csproj" />'

$needsUpdate = $false

if ($csprojContent -match [regex]::Escape($oldRef1)) {
    $needsUpdate = $true
    if (-not $DryRun) {
        $csprojContent = $csprojContent -replace [regex]::Escape($oldRef1), $newRef1
        Write-Host "   ? Referência iFredApps.Lib.WPF atualizada" -ForegroundColor Green
    } else {
        Write-Host "   [DRY RUN] Atualizaria referência iFredApps.Lib.WPF" -ForegroundColor Gray
    }
}

if ($csprojContent -match [regex]::Escape($oldRef2)) {
    $needsUpdate = $true
    if (-not $DryRun) {
        $csprojContent = $csprojContent -replace [regex]::Escape($oldRef2), $newRef2
        Write-Host "   ? Referência iFredApps.Lib atualizada" -ForegroundColor Green
    } else {
        Write-Host "   [DRY RUN] Atualizaria referência iFredApps.Lib" -ForegroundColor Gray
    }
}

if ($needsUpdate -and -not $DryRun) {
    $csprojContent | Set-Content $csprojPath -NoNewline
} elseif (-not $needsUpdate) {
    Write-Host "   ??  Referências já estão atualizadas" -ForegroundColor Cyan
}

Write-Host ""

# Passo 3: Atualizar workflow
Write-Host "??  Passo 3: Atualizando workflow..." -ForegroundColor Yellow

$workflowPath = Join-Path $repoRoot ".github\workflows\build-and-release.yml"
$backupWorkflow = Join-Path $repoRoot ".github\workflows\build-and-release-selfcontained.yml.backup"

if (Test-Path $backupWorkflow) {
    if (-not $DryRun) {
        Copy-Item $backupWorkflow $workflowPath -Force
        Write-Host "   ? Workflow atualizado para versão self-contained" -ForegroundColor Green
    } else {
        Write-Host "   [DRY RUN] Copiaria workflow self-contained" -ForegroundColor Gray
    }
} else {
    Write-Host "   ??  Arquivo de backup do workflow não encontrado" -ForegroundColor Yellow
    Write-Host "   Execute manualmente a atualização conforme SOLUTION_INCLUDE_LIBS.md" -ForegroundColor Gray
}

Write-Host ""

# Passo 4: Testar build
Write-Host "?? Passo 4: Testando build..." -ForegroundColor Yellow

if (-not $DryRun) {
    Push-Location (Join-Path $repoRoot "iFredApps.TimeTracker.UI")
    
    try {
        Write-Host "   Restaurando dependências..." -ForegroundColor Gray
        dotnet restore 2>&1 | Out-Null
        
        Write-Host "   Compilando..." -ForegroundColor Gray
        $buildResult = dotnet build -c Release 2>&1
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host "   ? Build bem-sucedido!" -ForegroundColor Green
        } else {
            Write-Host "   ? Build falhou!" -ForegroundColor Red
            Write-Host $buildResult -ForegroundColor Gray
            Pop-Location
            exit 1
        }
    }
    finally {
        Pop-Location
    }
} else {
    Write-Host "   [DRY RUN] Executaria: dotnet restore && dotnet build" -ForegroundColor Gray
}

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
Write-Host "? MIGRAÇÃO CONCLUÍDA!" -ForegroundColor Green
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

if (-not $DryRun) {
    Write-Host "?? Próximos passos:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Fazer commit das mudanças:" -ForegroundColor White
    Write-Host "   git add ." -ForegroundColor Gray
    Write-Host '   git commit -m "Include libraries in repository"' -ForegroundColor Gray
    Write-Host "   git push" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. Testar o workflow:" -ForegroundColor White
    Write-Host "   - Vá em Actions > Build and Release WPF Application" -ForegroundColor Gray
    Write-Host "   - Run workflow com versão: 1.0.0" -ForegroundColor Gray
    Write-Host ""
    Write-Host "3. Ativar GitHub Pages:" -ForegroundColor White
    Write-Host "   - Settings > Pages > Source: gh-pages" -ForegroundColor Gray
    Write-Host ""
} else {
    Write-Host "??  Este foi um DRY RUN - Nenhuma alteração foi feita" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Para aplicar as mudanças, execute:" -ForegroundColor White
    Write-Host "   .\\.github\\scripts\\migrate-libs.ps1" -ForegroundColor Gray
    Write-Host ""
}
