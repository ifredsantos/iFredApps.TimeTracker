# Configuração do GitHub Actions para Build e Release

Este documento explica como configurar o GitHub Actions para fazer build automático e release da aplicação WPF iFredApps.TimeTracker.

## Pré-requisitos

A aplicação depende de dois repositórios externos:
- `iFredApps.Lib`
- `iFredApps.Lib.WPF`

## ?? Passo 1: Criar Personal Access Token (PAT)

O workflow precisa acessar repositórios externos. Para isso, você precisa criar um Personal Access Token.

### 1.1. Criar o PAT

1. Acesse GitHub ? **Settings** (seu perfil)
2. No menu lateral, vá em **Developer settings**
3. Clique em **Personal access tokens** ? **Tokens (classic)**
4. Clique em **Generate new token** ? **Generate new token (classic)**
5. Configure o token:
   - **Note**: `GitHub Actions - iFredApps.TimeTracker`
   - **Expiration**: `No expiration` (ou conforme sua política de segurança)
   - **Scopes**: Marque apenas:
     - ? `repo` (Full control of private repositories)

6. Clique em **Generate token**
7. **?? IMPORTANTE**: Copie o token agora! Você não poderá vê-lo novamente.

### 1.2. Adicionar o PAT como Secret no Repositório

1. Vá para o repositório `iFredApps.TimeTracker` no GitHub
2. Clique em **Settings** (do repositório)
3. No menu lateral, vá em **Secrets and variables** ? **Actions**
4. Clique em **New repository secret**
5. Configure:
   - **Name**: `PAT_TOKEN`
   - **Value**: Cole o token que você copiou
6. Clique em **Add secret**

## ?? Passo 2: Verificar Nomes dos Repositórios

Certifique-se de que os repositórios existem com estes nomes:
- ? `ifredsantos/iFredApps.Lib`
- ? `ifredsantos/iFredApps.Lib.WPF`

Se os nomes forem diferentes, edite o arquivo `.github/workflows/build-and-release.yml`:

```yaml
- name: Checkout iFredApps.Lib
  uses: actions/checkout@v4
  with:
    repository: SEU_USUARIO/NOME_DO_REPOSITORIO  # ? Altere aqui
    path: iFredApps.Lib
    token: ${{ secrets.PAT_TOKEN }}
```

## ?? Passo 3: Ativar GitHub Pages

1. Vá em **Settings** ? **Pages**
2. Em **Source**, selecione:
   - Branch: `gh-pages`
   - Folder: `/ (root)`
3. Clique em **Save**

Após a primeira release, o feed de atualizações estará disponível em:
```
https://ifredsantos.github.io/iFredApps.TimeTracker/updates.xml
```

## ?? Como Usar

### Criar Release Manualmente (via GitHub Actions)

1. Vá em **Actions** ? **Build and Release WPF Application**
2. Clique em **Run workflow**
3. Insira a versão desejada (ex: `1.0.0`)
4. Clique em **Run workflow**

### Criar Release Automaticamente (via Tag)

```bash
# Criar e enviar uma tag
git tag v1.0.0
git push origin v1.0.0
```

O workflow irá automaticamente:
1. ? Fazer checkout dos 3 repositórios
2. ? Compilar a aplicação WPF
3. ? Criar arquivo ZIP
4. ? Gerar XML de atualização
5. ? Publicar release no GitHub
6. ? Fazer deploy no GitHub Pages

## ?? O que é Gerado

Cada release gera:
- **ZIP**: `iFredApps.TimeTracker-v{VERSION}.zip` (aplicação completa)
- **XML**: `updates.xml` (feed para AutoUpdater)
- **GitHub Pages**: Deployment no `gh-pages` branch

## ?? Solução de Problemas

### Erro: "Not Found - repository"

**Causa**: O PAT não foi configurado ou está incorreto.

**Solução**:
1. Verifique se criou o secret `PAT_TOKEN`
2. Verifique se o PAT tem permissão `repo`
3. Verifique se os nomes dos repositórios estão corretos

### Erro: "Failed to restore dependencies"

**Causa**: Problema nas referências de projeto.

**Solução**:
1. Verifique se os caminhos no `.csproj` estão corretos
2. Execute localmente: `dotnet restore`

### Build funciona localmente mas falha no GitHub Actions

**Causa**: Diferença de estrutura de diretórios.

**Estrutura Local**:
```
D:\DotNet\
??? iFredApps.TimeTracker\
??? iFredApps.Lib\
??? iFredApps.Lib.WPF\
```

**Estrutura no GitHub Actions**:
```
/home/runner/work/iFredApps.TimeTracker/iFredApps.TimeTracker/
??? iFredApps.TimeTracker\
??? iFredApps.Lib\
??? iFredApps.Lib.WPF\
```

Os caminhos relativos devem funcionar da mesma forma.

## ?? Segurança

- ? **Nunca** commit o PAT no código
- ? Use sempre **Secrets** para tokens
- ? Revogue tokens antigos quando criar novos
- ? Configure expiração nos tokens conforme política de segurança

## ?? Suporte

Se encontrar problemas, verifique os logs do GitHub Actions:
1. Vá em **Actions**
2. Clique no workflow que falhou
3. Analise os logs de cada step

---

**Última atualização**: 2024
**Autor**: Frederico Santos
