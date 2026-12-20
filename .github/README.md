# GitHub Actions - Build & Release Automation

Esta pasta contém a configuração para build e release automatizado da aplicação WPF **iFredApps.TimeTracker**.

## ?? IMPORTANTE: Configuração de Permissões

**Antes de executar os workflows, configure as permissões do repositório:**

?? **[LEIA: PERMISSIONS_FIX.md](PERMISSIONS_FIX.md)** ??

Isso evitará o erro `403 Permission denied` no GitHub Pages.

---

## ?? Documentação

| Arquivo | Descrição |
|---------|-----------|
| **[PERMISSIONS_FIX.md](PERMISSIONS_FIX.md)** | ?? **Configure primeiro!** - Permissões do workflow |
| **[QUICKSTART.md](QUICKSTART.md)** | ?? Guia rápido para decidir qual solução usar |
| **[SETUP_GITHUB_ACTIONS.md](SETUP_GITHUB_ACTIONS.md)** | ?? Configuração completa (com PAT) |
| **[SOLUTION_INCLUDE_LIBS.md](SOLUTION_INCLUDE_LIBS.md)** | ? Solução mais simples (incluir bibliotecas) |
| **[scripts/check-setup.ps1](scripts/check-setup.ps1)** | ?? Script de verificação automática |

## ? Início Rápido

### 0?? **PRIMEIRO: Configurar Permissões** ??

**Siga as instruções em**: [PERMISSIONS_FIX.md](PERMISSIONS_FIX.md)

Resumo:
1. Settings ? Actions ? General ? Workflow permissions
2. Selecione: **Read and write permissions**
3. Marque: ? **Allow GitHub Actions to create and approve pull requests**
4. Save

### 1?? Verificar qual solução usar

Execute o script de verificação:

```powershell
.\.github\scripts\check-setup.ps1
```

Este script verificará automaticamente se os repositórios `iFredApps.Lib` e `iFredApps.Lib.WPF` existem no GitHub.

### 2?? Escolher a solução

**Se o script encontrou os repositórios:**
- Siga: [SETUP_GITHUB_ACTIONS.md](SETUP_GITHUB_ACTIONS.md)
- Você precisará configurar um Personal Access Token (PAT)

**Se o script NÃO encontrou os repositórios:**
- Siga: [SOLUTION_INCLUDE_LIBS.md](SOLUTION_INCLUDE_LIBS.md) ? **Mais simples!**
- Não precisa de PAT, apenas mover as pastas

## ?? Qual é a diferença?

| Aspecto | Com PAT | Incluindo Libs |
|---------|---------|----------------|
| Complexidade | ??? | ? |
| Configuração | Criar PAT + Secret | Apenas mover pastas |
| Manutenção | Atualizar token periodicamente | Nenhuma extra |
| Tamanho do repo | Menor | Maior |
| **Recomendado para** | Bibliotecas reutilizadas | Primeiro setup |

## ?? Workflows Disponíveis

### 1. Build and Release WPF Application
**Arquivo**: `build-and-release.yml`

**Gatilhos**:
- Push de tag: `v*.*.*` (ex: `v1.0.0`)
- Execução manual via GitHub Actions UI

**O que faz**:
1. ? Checkout do código
2. ? Build da aplicação WPF (.NET 9)
3. ? Publicação como executável único (self-contained)
4. ? Criação de pacote ZIP
5. ? Geração de XML para auto-update
6. ? Release no GitHub
7. ? Deploy no GitHub Pages

### 2. Update Feed XML
**Arquivo**: `update-feed.yml`

**Gatilhos**:
- Quando uma release é publicada
- Execução manual

**O que faz**:
1. ? Obtém informações da última release
2. ? Gera XML de atualização
3. ? Atualiza o feed principal no GitHub Pages

## ?? O que é gerado em cada release?

Cada release automática cria:

```
Release v1.0.0
??? iFredApps.TimeTracker-v1.0.0.zip    (Aplicação completa)
??? updates.xml                         (Feed de atualização)

GitHub Pages
??? releases/
    ??? v1.0.0/
        ??? iFredApps.TimeTracker-v1.0.0.zip
        ??? updates.xml
```

## ?? URLs Importantes

Após a primeira release:

| Recurso | URL |
|---------|-----|
| **Feed de atualizações** | `https://ifredsantos.github.io/iFredApps.TimeTracker/updates.xml` |
| **Releases** | `https://github.com/ifredsantos/iFredApps.TimeTracker/releases` |
| **GitHub Pages** | `https://ifredsantos.github.io/iFredApps.TimeTracker/` |

## ?? Exemplo de Uso

### Criar uma release

**Opção 1: Via Tag (Automático)**
```bash
git tag v1.0.0
git push origin v1.0.0
```

**Opção 2: Via GitHub UI (Manual)**
1. Vá em **Actions**
2. Selecione **Build and Release WPF Application**
3. Clique em **Run workflow**
4. Digite a versão: `1.0.0`
5. Clique em **Run workflow**

### Configurar auto-update na aplicação

No arquivo `iFredApps.TimeTracker.config.json`:

```json
{
  "update_feed_url": "https://ifredsantos.github.io/iFredApps.TimeTracker/updates.xml"
}
```

## ??? Troubleshooting

### ? Erro: "Permission denied" ou "403"

**Causa**: Permissões do workflow não configuradas.

**Solução**: Siga [PERMISSIONS_FIX.md](PERMISSIONS_FIX.md)

### ? Erro: "Not Found - repository"

**Causa**: Repositórios `iFredApps.Lib` ou `iFredApps.Lib.WPF` não foram encontrados.

**Solução**: Siga [SOLUTION_INCLUDE_LIBS.md](SOLUTION_INCLUDE_LIBS.md)

### ? Erro: "Authentication failed"

**Causa**: PAT não configurado ou incorreto.

**Solução**: Siga [SETUP_GITHUB_ACTIONS.md](SETUP_GITHUB_ACTIONS.md)

### ? Erro: "Failed to restore dependencies"

**Causa**: Referências de projeto incorretas.

**Solução**: 
1. Verifique os caminhos no `.csproj`
2. Execute localmente: `dotnet restore`
3. Verifique se todas as dependências estão acessíveis

## ?? Suporte

1. Execute `.github/scripts/check-setup.ps1`
2. Consulte a documentação apropriada
3. Verifique os logs no GitHub Actions
4. Abra uma issue se necessário

---

**Última atualização**: 2024-12-19
**Autor**: Frederico Santos
