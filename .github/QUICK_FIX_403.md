# ? Guia Rápido: Resolver Erro 403

## ?? Erro que Você Está Vendo

```
Error: Action failed with "The process 'C:\Program Files\Git\bin\git.exe' failed with exit code 128"
remote: Permission to ifredsantos/iFredApps.TimeTracker.git denied to github-actions[bot].
fatal: unable to access 'https://github.com/ifredsantos/iFredApps.TimeTracker.git/': The requested URL returned error: 403
```

## ? Solução em 3 Passos (2 minutos)

### Passo 1: Ir para Settings
1. Abra seu repositório no GitHub
2. Clique na aba **Settings** (?? ícone de engrenagem)

### Passo 2: Configurar Permissões
1. No menu lateral esquerdo, clique em **Actions**
2. Clique em **General**
3. Role a página até encontrar **Workflow permissions**
4. Selecione o radio button: ? ? ? **Read and write permissions**
5. Marque a checkbox: ? ? ? **Allow GitHub Actions to create and approve pull requests**

### Passo 3: Salvar
1. Clique no botão **Save** no final da seção

---

## ?? Testar Agora

### Opção A: Executar Workflow Manualmente

1. Vá em **Actions**
2. Selecione **Build and Release WPF Application**
3. Clique em **Run workflow**
4. Digite versão: `1.0.0`
5. Clique em **Run workflow**

### Opção B: Criar uma Tag

```bash
# Deletar tag antiga (se existir)
git tag -d v1.2512.19.1
git push origin :refs/tags/v1.2512.19.1

# Criar nova tag
git tag v1.0.0
git push origin v1.0.0
```

---

## ?? Explicação Técnica (Opcional)

### O que causou o erro?

Por padrão, o `GITHUB_TOKEN` tem apenas permissões de **leitura**. Para fazer push no branch `gh-pages`, ele precisa de permissão de **escrita**.

### O que foi corrigido?

1. **No repositório**: Ativamos permissões de escrita globalmente
2. **No workflow**: Adicionamos declaração explícita de permissões:
   ```yaml
   permissions:
     contents: write
     pages: write
     id-token: write
   ```

3. **No deploy**: Criamos pasta separada sem arquivos `.git` aninhados:
   ```yaml
   - name: Prepare GitHub Pages content
     run: |
       New-Item -ItemType Directory -Force -Path "gh-pages-content"
       Copy-Item "${{ env.ZIP_NAME }}" "gh-pages-content/"
       Copy-Item "updates.xml" "gh-pages-content/"
   ```

---

## ? Como Saber se Funcionou?

Após executar o workflow:

1. **Verificar Actions**: Todos os steps devem estar verdes ?
2. **Verificar Releases**: Uma nova release deve aparecer
3. **Verificar branch gh-pages**: Deve existir com seus arquivos
4. **Verificar GitHub Pages**: 
   - Settings ? Pages ? URL do site
   - Acesse: `https://ifredsantos.github.io/iFredApps.TimeTracker/`

---

## ?? Ainda Não Funciona?

### Se ainda der erro 403:

**Opção 1**: Criar Personal Access Token (mais seguro)

1. Vá em: https://github.com/settings/tokens
2. **Generate new token** ? **Generate new token (classic)**
3. Nome: `GitHub Actions Deploy`
4. Escopo: Marque ? `repo` e ? `workflow`
5. **Generate token** e copie

No repositório:
1. Settings ? Secrets and variables ? Actions
2. **New repository secret**
3. Name: `DEPLOYMENT_TOKEN`
4. Value: Cole o token
5. **Add secret**

Altere o workflow (`.github/workflows/build-and-release.yml`):
```yaml
- name: Deploy to GitHub Pages
  uses: peaceiris/actions-gh-pages@v3
  with:
    github_token: ${{ secrets.DEPLOYMENT_TOKEN }}  # ? Altere aqui
```

**Opção 2**: Verifique se você é o dono do repositório

Se o repositório foi forked, você pode não ter permissões suficientes.

---

## ?? Mais Informações

- [Documentação completa de permissões](PERMISSIONS_FIX.md)
- [Documentação GitHub Actions](https://docs.github.com/en/actions/security-guides/automatic-token-authentication)

---

**Tempo total**: ~2 minutos
**Dificuldade**: ? Fácil
