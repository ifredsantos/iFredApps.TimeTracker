# ?? Correção de Permissões do GitHub Actions

## ? Problemas Corrigidos

### 1. Erro de Permissão no GitHub Pages
**Erro anterior:**
```
remote: Permission to ifredsantos/iFredApps.TimeTracker.git denied to github-actions[bot].
fatal: unable to access 'https://github.com/ifredsantos/iFredApps.TimeTracker.git/': The requested URL returned error: 403
```

**Causa**: O `GITHUB_TOKEN` padrão não tinha permissão de escrita suficiente.

**Solução**: Adicionado bloco de permissões no workflow:
```yaml
permissions:
  contents: write
  pages: write
  id-token: write
```

### 2. Repositórios Git Aninhados
**Aviso anterior:**
```
warning: adding embedded git repository: releases/v1.2512.19.1/iFredApps.Lib.WPF
warning: adding embedded git repository: releases/v1.2512.19.1/iFredApps.Lib
```

**Causa**: As pastas `iFredApps.Lib` e `iFredApps.Lib.WPF` contêm `.git` próprios.

**Solução**: Criado diretório separado `gh-pages-content` apenas com os arquivos necessários (ZIP e XML), sem as pastas de código-fonte.

---

## ?? Configuração Necessária no Repositório

### Passo 1: Configurar Permissões do Workflow

1. Vá em **Settings** do repositório
2. No menu lateral, clique em **Actions** ? **General**
3. Role até **Workflow permissions**
4. Selecione: **Read and write permissions**
5. Marque: ? **Allow GitHub Actions to create and approve pull requests**
6. Clique em **Save**

### Passo 2: Ativar GitHub Pages

1. Vá em **Settings** ? **Pages**
2. Em **Source**, selecione:
   - Branch: `gh-pages`
   - Folder: `/ (root)`
3. Clique em **Save**

Após o primeiro deploy bem-sucedido, a URL será:
```
https://ifredsantos.github.io/iFredApps.TimeTracker/
```

---

## ?? O Que Mudou no Workflow

### Antes:
```yaml
- name: Deploy to GitHub Pages
  uses: peaceiris/actions-gh-pages@v3
  with:
    github_token: ${{ secrets.GITHUB_TOKEN }}
    publish_dir: .  # ? Publicava tudo, incluindo .git
    publish_branch: gh-pages
```

### Depois:
```yaml
permissions:
  contents: write
  pages: write
  id-token: write

# ...

- name: Prepare GitHub Pages content
  shell: pwsh
  run: |
    New-Item -ItemType Directory -Force -Path "gh-pages-content"
    Copy-Item "${{ env.ZIP_NAME }}" "gh-pages-content/"
    Copy-Item "updates.xml" "gh-pages-content/"

- name: Deploy to GitHub Pages
  uses: peaceiris/actions-gh-pages@v3
  with:
    github_token: ${{ secrets.GITHUB_TOKEN }}
    publish_dir: gh-pages-content  # ? Publica apenas arquivos necessários
    publish_branch: gh-pages
```

---

## ?? Testar Novamente

Após configurar as permissões:

1. **Deletar a tag anterior** (se existir):
   ```bash
   git tag -d v1.2512.19.1
   git push origin :refs/tags/v1.2512.19.1
   ```

2. **Criar nova tag**:
   ```bash
   git tag v1.0.0
   git push origin v1.0.0
   ```

3. **Ou executar manualmente**:
   - Actions ? Build and Release WPF Application
   - Run workflow ? Versão: `1.0.0`

---

## ? Estrutura do GitHub Pages

Após o deploy bem-sucedido:

```
gh-pages (branch)
??? releases/
    ??? v1.0.0/
        ??? iFredApps.TimeTracker-v1.0.0.zip
        ??? updates.xml
```

**URL do feed de atualizações**:
```
https://ifredsantos.github.io/iFredApps.TimeTracker/releases/v1.0.0/updates.xml
```

**URL do feed principal** (após executar update-feed workflow):
```
https://ifredsantos.github.io/iFredApps.TimeTracker/updates.xml
```

---

## ?? Verificar se Funcionou

1. Vá em **Actions** e verifique se o workflow completou sem erros
2. Vá em **Settings** ? **Pages** e veja a URL do site
3. Acesse a URL para verificar se os arquivos estão lá
4. Verifique se a release foi criada em **Releases**

---

## ?? Troubleshooting

### Ainda dá erro 403?

**Solução 1**: Certifique-se de que as permissões do workflow estão corretas (Passo 1 acima)

**Solução 2**: Use um Personal Access Token ao invés do GITHUB_TOKEN:

1. Crie um PAT: https://github.com/settings/tokens
   - Escopo: `repo` + `workflow`
2. Adicione como secret: `DEPLOYMENT_TOKEN`
3. Altere no workflow:
   ```yaml
   github_token: ${{ secrets.DEPLOYMENT_TOKEN }}
   ```

### Branch gh-pages não foi criado?

Execute o workflow manualmente primeiro. O branch será criado automaticamente na primeira execução.

### Arquivos não aparecem no GitHub Pages?

1. Verifique se o branch `gh-pages` existe
2. Verifique se há arquivos no branch
3. Aguarde alguns minutos (deploy pode demorar)
4. Force refresh: Settings ? Pages ? Source ? Save novamente

---

## ?? Referências

- [GitHub Actions Permissions](https://docs.github.com/en/actions/security-guides/automatic-token-authentication#permissions-for-the-github_token)
- [GitHub Pages with Actions](https://github.com/peaceiris/actions-gh-pages)
- [Workflow Permissions Settings](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/enabling-features-for-your-repository/managing-github-actions-settings-for-a-repository)

---

**Última atualização**: 2024-12-19
