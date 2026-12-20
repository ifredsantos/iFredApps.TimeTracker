# Script de Verificação: GitHub Actions Setup
# Este script verifica se os repositórios externos existem e sugere a melhor configuração

Write-Host "================================" -ForegroundColor Cyan
Write-Host "GitHub Actions Setup Checker" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

$repos = @(
    "ifredsantos/iFredApps.Lib",
    "ifredsantos/iFredApps.Lib.WPF"
)

$allReposExist = $true

foreach ($repo in $repos) {
    Write-Host "Verificando repositório: $repo..." -NoNewline
    
    try {
        $url = "https://api.github.com/repos/$repo"
        $response = Invoke-WebRequest -Uri $url -Method Head -ErrorAction Stop
        
        if ($response.StatusCode -eq 200) {
            Write-Host " ? EXISTE" -ForegroundColor Green
        }
    }
    catch {
        Write-Host " ? NÃO ENCONTRADO" -ForegroundColor Red
        $allReposExist = $false
    }
}

Write-Host ""
Write-Host "================================" -ForegroundColor Cyan
Write-Host "RESULTADO" -ForegroundColor Cyan
Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

if ($allReposExist) {
    Write-Host "? Todos os repositórios externos existem!" -ForegroundColor Green
    Write-Host ""
    Write-Host "?? Próximos passos:" -ForegroundColor Yellow
    Write-Host "1. Criar Personal Access Token (PAT)" -ForegroundColor White
    Write-Host "   - Acesse: https://github.com/settings/tokens" -ForegroundColor Gray
    Write-Host "   - Gere um token com escopo 'repo'" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. Adicionar PAT como Secret no GitHub" -ForegroundColor White
    Write-Host "   - Vá em: Settings > Secrets and variables > Actions" -ForegroundColor Gray
    Write-Host "   - Nome: PAT_TOKEN" -ForegroundColor Gray
    Write-Host "   - Valor: Cole o token gerado" -ForegroundColor Gray
    Write-Host ""
    Write-Host "3. Consultar documentação completa:" -ForegroundColor White
    Write-Host "   .github/SETUP_GITHUB_ACTIONS.md" -ForegroundColor Gray
    Write-Host ""
}
else {
    Write-Host "? Um ou mais repositórios não foram encontrados" -ForegroundColor Red
    Write-Host ""
    Write-Host "?? Você tem duas opções:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Opção 1 (Recomendado): Mover os projetos para o repositório" -ForegroundColor White
    Write-Host "  - Mova as pastas iFredApps.Lib e iFredApps.Lib.WPF para este repositório" -ForegroundColor Gray
    Write-Host "  - Atualize as referências no .csproj" -ForegroundColor Gray
    Write-Host "  - Use o workflow: .github/workflows/build-and-release-selfcontained.yml.backup" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Opção 2: Criar os repositórios no GitHub" -ForegroundColor White
    Write-Host "  - Crie repositórios públicos ou privados para:" -ForegroundColor Gray
    Write-Host "    • iFredApps.Lib" -ForegroundColor Gray
    Write-Host "    • iFredApps.Lib.WPF" -ForegroundColor Gray
    Write-Host "  - Configure o PAT conforme documentação" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Consulte: .github/QUICKSTART.md para mais detalhes" -ForegroundColor Cyan
    Write-Host ""
}

Write-Host "================================" -ForegroundColor Cyan
Write-Host ""

# Verificar se o PAT_TOKEN está configurado (apenas localmente, não funcionará no CI)
Write-Host "?? Dica: Após configurar o PAT, teste o workflow manualmente:" -ForegroundColor Yellow
Write-Host "   Actions > Build and Release WPF Application > Run workflow" -ForegroundColor Gray
Write-Host ""
