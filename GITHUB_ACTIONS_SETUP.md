# ?? ATENÇÃO: GitHub Actions Setup Necessário

Este repositório possui workflows do GitHub Actions configurados, mas requer setup adicional.

## ?? Está com erro 403 Permission Denied?

?? **[SOLUÇÃO RÁPIDA (2 minutos)](.github/QUICK_FIX_403.md)** ??

---

## ?? Problema Atual

O build automático pode estar falhando por dois motivos:

1. **Erro 403**: Permissões do workflow não configuradas
   - **Solução**: [QUICK_FIX_403.md](.github/QUICK_FIX_403.md)

2. **Repositórios não encontrados**: `iFredApps.Lib` e `iFredApps.Lib.WPF`
   - **Solução**: Execute o script de migração (veja abaixo)

## ? Solução Rápida (5 minutos)

### 1?? Configurar Permissões (OBRIGATÓRIO)

Siga: [.github/QUICK_FIX_403.md](.github/QUICK_FIX_403.md)

### 2?? Configurar Dependências

Execute o script de migração automática:

```powershell
.\.github\scripts\migrate-libs.ps1
```

Este script irá:
- ? Incluir as bibliotecas no repositório
- ? Atualizar as referências do projeto
- ? Configurar o workflow automaticamente
- ? Testar o build

## ?? Documentação Completa

Toda a documentação está na pasta `.github/`:

| Arquivo | Descrição |
|---------|-----------|
| [.github/QUICK_FIX_403.md](.github/QUICK_FIX_403.md) | ? **Solução rápida para erro 403** (2 min) |
| [.github/PERMISSIONS_FIX.md](.github/PERMISSIONS_FIX.md) | ?? Detalhes sobre permissões |
| [.github/EXECUTIVE_SUMMARY.md](.github/EXECUTIVE_SUMMARY.md) | ?? Resumo do problema e soluções |
| [.github/DECISION_TREE.md](.github/DECISION_TREE.md) | ?? Árvore de decisão visual |
| [.github/QUICKSTART.md](.github/QUICKSTART.md) | ?? Guia rápido |
| [.github/README.md](.github/README.md) | ?? Documentação completa |

### Scripts Disponíveis

```powershell
# Verificar situação atual
.\.github\scripts\check-setup.ps1

# Migrar automaticamente (com teste antes)
.\.github\scripts\migrate-libs.ps1 -DryRun

# Migrar automaticamente (aplicar mudanças)
.\.github\scripts\migrate-libs.ps1
```

## ?? Qual Solução Escolher?

### Opção 1: Incluir Bibliotecas (Recomendado para início)
- ?? Tempo: 5 minutos
- ? Complexidade: Fácil
- ?? Script automático disponível

? **Execute**: `.\.github\scripts\migrate-libs.ps1`

### Opção 2: Configurar PAT (Para bibliotecas compartilhadas)
- ?? Tempo: 30 minutos
- ? Complexidade: Médio
- ?? Requer Personal Access Token

? **Siga**: [.github/SETUP_GITHUB_ACTIONS.md](.github/SETUP_GITHUB_ACTIONS.md)

## ? Não Sabe o Que Fazer?

1. **Primeiro**: Resolver erro 403 ? [.github/QUICK_FIX_403.md](.github/QUICK_FIX_403.md)
2. **Depois**: Execute o script de verificação:
   ```powershell
   .\.github\scripts\check-setup.ps1
   ```
3. **Então**: Leia o resumo executivo:
   ```
   Abrir: .github/EXECUTIVE_SUMMARY.md
   ```
4. Siga as instruções específicas para sua situação

## ?? Após o Setup

O workflow automático irá:
- ? Build da aplicação WPF
- ? Criar pacote ZIP para distribuição
- ? Gerar feed XML para auto-update
- ? Publicar release no GitHub
- ? Deploy no GitHub Pages

**Feed de atualizações**:
```
https://ifredsantos.github.io/iFredApps.TimeTracker/updates.xml
```

---

## ?? Checklist Completo

### Antes de Executar o Workflow:

- [ ] **Configurar permissões do repositório** ([QUICK_FIX_403.md](.github/QUICK_FIX_403.md))
  - [ ] Settings ? Actions ? General
  - [ ] Read and write permissions
  - [ ] Allow GitHub Actions to create and approve pull requests
  
- [ ] **Configurar dependências** (escolha uma):
  - [ ] Incluir bibliotecas no repo (`.\.github\scripts\migrate-libs.ps1`)
  - [ ] OU configurar PAT para repos externos ([SETUP_GITHUB_ACTIONS.md](.github/SETUP_GITHUB_ACTIONS.md))

- [ ] **Ativar GitHub Pages**
  - [ ] Settings ? Pages
  - [ ] Source: `gh-pages` branch

### Executar Workflow:

- [ ] Actions ? Build and Release WPF Application ? Run workflow
- [ ] Verificar se completou sem erros
- [ ] Verificar se release foi criada
- [ ] Verificar se GitHub Pages foi atualizado

---

## ?? Precisa de Ajuda?

### Ordem de Leitura Recomendada:

1. **Erro 403?** ? [QUICK_FIX_403.md](.github/QUICK_FIX_403.md)
2. **Entender o problema** ? [EXECUTIVE_SUMMARY.md](.github/EXECUTIVE_SUMMARY.md)
3. **Verificar situação** ? Execute `check-setup.ps1`
4. **Escolher solução** ? [DECISION_TREE.md](.github/DECISION_TREE.md)
5. **Implementar** ? [QUICKSTART.md](.github/QUICKSTART.md)

### Problemas Comuns:

| Erro | Solução Rápida |
|------|----------------|
| `Permission denied (403)` | [QUICK_FIX_403.md](.github/QUICK_FIX_403.md) |
| `Not Found - repository` | [SOLUTION_INCLUDE_LIBS.md](.github/SOLUTION_INCLUDE_LIBS.md) |
| `Authentication failed` | [SETUP_GITHUB_ACTIONS.md](.github/SETUP_GITHUB_ACTIONS.md) |
| `embedded git repository` | Já corrigido no workflow atualizado |

---

**Última atualização**: 2024-12-19  
**Documentação completa**: [.github/README.md](.github/README.md)
