# ?? Guia Rápido: Qual Solução Usar?

## ? Você tem os repositórios `iFredApps.Lib` e `iFredApps.Lib.WPF` separados no GitHub?

### ? SIM - Os repositórios existem separadamente

**Use o workflow atual**: `.github/workflows/build-and-release.yml`

**Próximos passos**:
1. ?? **OBRIGATÓRIO**: Criar Personal Access Token (PAT)
2. ?? **OBRIGATÓRIO**: Adicionar PAT como secret `PAT_TOKEN` no repositório
3. Seguir instruções em: [SETUP_GITHUB_ACTIONS.md](.github/SETUP_GITHUB_ACTIONS.md)

**Verificar se os nomes dos repositórios estão corretos**:
- [ ] `ifredsantos/iFredApps.Lib` existe?
- [ ] `ifredsantos/iFredApps.Lib.WPF` existe?

Se os nomes forem diferentes, edite `.github/workflows/build-and-release.yml` linhas 27 e 33.

---

### ? NÃO - São apenas pastas locais

**Você tem duas opções**:

#### Opção 1: Mover os projetos para dentro do repositório (Recomendado)

```
iFredApps.TimeTracker/
??? .github/
??? iFredApps.Lib/              ? Mover para cá
??? iFredApps.Lib.WPF/          ? Mover para cá
??? iFredApps.TimeTracker.UI/
??? ...
```

**Passos**:
1. Mova as pastas `iFredApps.Lib` e `iFredApps.Lib.WPF` para o repositório
2. Atualize as referências no `.csproj`:
   ```xml
   <ProjectReference Include="..\iFredApps.Lib\iFredApps.Lib.csproj" />
   <ProjectReference Include="..\iFredApps.Lib.WPF\iFredApps.Lib.WPF.csproj" />
   ```
3. Renomeie o workflow:
   ```bash
   mv .github/workflows/build-and-release-selfcontained.yml.backup .github/workflows/build-and-release.yml
   ```

#### Opção 2: Publicar como pacotes NuGet

1. Publique `iFredApps.Lib` e `iFredApps.Lib.WPF` no NuGet.org
2. Adicione como PackageReference no `.csproj`
3. Use o workflow self-contained

---

## ?? Como Identificar Qual Situação Você Está?

Execute este comando no terminal:

```bash
# Verificar se os repositórios existem
curl -I https://github.com/ifredsantos/iFredApps.Lib
curl -I https://github.com/ifredsantos/iFredApps.Lib.WPF
```

**Se retornar `200 OK`**: Os repositórios existem ? Use Solução 1 (com PAT)
**Se retornar `404 Not Found`**: Os repositórios não existem ? Use Solução 2 (mover pastas)

---

## ?? Checklist de Configuração

### Para Repositórios Separados (Solução 1):
- [ ] Criar Personal Access Token
- [ ] Adicionar PAT como secret `PAT_TOKEN`
- [ ] Verificar nomes dos repositórios
- [ ] Testar workflow manualmente
- [ ] Ativar GitHub Pages

### Para Repositórios Incluídos (Solução 2):
- [ ] Mover pastas para o repositório
- [ ] Atualizar referências no `.csproj`
- [ ] Renomear workflow
- [ ] Fazer commit das mudanças
- [ ] Testar workflow manualmente
- [ ] Ativar GitHub Pages

---

## ?? Teste Rápido

Após configurar, teste o workflow:

1. Vá em **Actions** ? **Build and Release WPF Application**
2. Clique em **Run workflow**
3. Versão: `0.0.1-test`
4. **Run workflow**

Se funcionar, você está pronto! ??

---

## ?? Problemas?

Consulte a documentação completa: [SETUP_GITHUB_ACTIONS.md](.github/SETUP_GITHUB_ACTIONS.md)
