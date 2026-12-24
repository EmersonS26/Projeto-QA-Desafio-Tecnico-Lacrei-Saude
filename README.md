# QA Lacrei Saúde — Desafio Técnico de Quality Assurance

Testes funcionais (manuais e automatizados) da plataforma **Lacrei Saúde** (área da pessoa usuária), cobrindo três fluxos:

1. **Cadastro** → pós-cadastro → buscar pessoa profissional
2. **Busca** de pessoa profissional → contatar pessoa profissional
3. **Recuperação de senha** (fluxo completo de "esqueci minha senha")

> **Status do projeto:** em andamento. Os seis casos CT01–CT06 foram executados manualmente em Desktop e Mobile e documentados no Notion (veja `docs/mapa-de-testes.md`). A automação Cypress deste repositório tem foco nos cenários Desktop; os cenários Mobile não são executados pela pipeline.

## Documentação pública no Notion

**Link principal:** [Documentação no Notion](https://app.notion.com/p/QA-Lacrei-Sa-de-Desafio-T-cnico-Emerson-4367f84238da81cbb7e4f82a85df2cbe)

**Link alternativo:** [Abrir documentação no Notion](https://lunar-sternum-049.notion.site/QA-Lacrei-Sa-de-Desafio-T-cnico-Emerson-4367f84238da81cbb7e4f82a85df2cbe?pvs=74)

A documentação está organizada em uma página principal com:

| Item | O que contém |
|---|---|
| **Página principal** | Links, checklist dos 8 entregáveis e regras de ouro (LGPD, sem carga real, credenciais fora do Git) |
| **Casos de Teste** (banco de dados) | Cenários em Gherkin, tipo (positivo/negativo), prioridade, resultado esperado e obtido, status em Desktop e Mobile, forma de execução (manual ou automatizada) e evidências |
| **Bugs e Melhorias** (banco de dados) | Título, impacto, categoria, plataforma, passos para reproduzir, esperado x obtido, sugestão de melhoria e evidência |
| **Plano de Testes** | Escopo, ambiente, estratégia, riscos e critérios |
| **Teste de Desempenho** | Medições (Lighthouse/DevTools) e plano teórico de carga (sem execução) |
| **Teste de Acessibilidade** | Lighthouse, teclado e leitor de tela |
| **Teste de Responsividade** | Validação Mobile (350–450px) e Desktop (> 1024px) |
| **Evidências de Execução Manual** | Prints e vídeos organizados por fluxo e plataforma |
| **Uso de IA e Refatoração** | Registro aberto do uso de IA (resumido na seção abaixo) |

## 🧰 Ferramentas e Tecnologias

<div align="center">

### 🧪 Testes e automação
<img src="https://img.shields.io/badge/Cypress-17202C?style=for-the-badge&logo=cypress&logoColor=white" alt="Cypress" />
<img src="https://img.shields.io/badge/Cucumber-23D96C?style=for-the-badge&logo=cucumber&logoColor=white" alt="Cucumber" />
<img src="https://img.shields.io/badge/Gherkin-5BAF4F?style=for-the-badge&logo=cucumber&logoColor=white" alt="Gherkin" />

### ⚙️ Desenvolvimento e CI
<img src="https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black" alt="JavaScript" />
<img src="https://img.shields.io/badge/Node.js-339933?style=for-the-badge&logo=nodedotjs&logoColor=white" alt="Node.js" />
<img src="https://img.shields.io/badge/GitHub_Actions-2088FF?style=for-the-badge&logo=githubactions&logoColor=white" alt="GitHub Actions" />
<img src="https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white" alt="Git" />

### 🤖 IA e documentação
<img src="https://img.shields.io/badge/Claude-D97757?style=for-the-badge&logo=claude&logoColor=white" alt="Claude" />
<img src="https://img.shields.io/badge/Notion-000000?style=for-the-badge&logo=notion&logoColor=white" alt="Notion" />

</div>

> **Nota:** os badges representam ferramentas e tecnologias documentadas neste projeto. O GitHub Copilot não foi incluído porque seu uso neste repositório ainda não está registrado.

## Estrutura do repositório

```
.
├── .github/
│   ├── workflows/cypress.yml        # CI: executa a suíte no GitHub Actions
│   └── ISSUE_TEMPLATE/bug.md        # Modelo de issue espelhando o Notion
├── cypress/
│   ├── e2e/                         # Cenários em Gherkin (.feature)
│   │   ├── cadastro.feature
│   │   ├── busca-contato.feature
│   │   ├── contato-profissional.feature
│   │   └── recuperacao-senha.feature
│   └── support/
│       ├── step_definitions/        # Implementação dos passos
│       ├── helpers.js               # Seletores e ações reutilizáveis
│       ├── dados.js                 # Massa de dados fictícia
│       ├── commands.js              # Comandos customizados (cy.session)
│       └── e2e.js
├── docs/
│   ├── mapa-de-testes.md            # Rastreabilidade cenário ↔ Notion
│   └── evidencias/                  # Prints sem dados pessoais
├── cypress.config.js
├── cypress.env.example.json         # Modelo de credenciais (sem valores reais)
└── package.json
```

## Como configurar o ambiente de testes

**Pré-requisitos:** Node.js 20.12 ou superior, Git e navegador Chrome.

```bash
git clone https://github.com/EmersonS26/Projeto-QA-Desafio-Tecnico-Lacrei-Saude.git
cd Projeto-QA-Desafio-Tecnico-Lacrei-Saude
npm install
```

Crie o arquivo de credenciais **local** a partir do modelo (ele está no `.gitignore` e nunca deve ser enviado ao GitHub):

```bash
# Linux/macOS
cp cypress.env.example.json cypress.env.json

# Windows (PowerShell)
Copy-Item cypress.env.example.json cypress.env.json
```

Edite `cypress.env.json`:

| Variável | Descrição |
|---|---|
| `USER_EMAIL` | E-mail de uma **conta de teste própria**, já criada e com o e-mail confirmado |
| `USER_PASSWORD` | Senha dessa conta de teste |
| `DOMINIO_EMAIL_TESTE` | Domínio usado para gerar e-mails fictícios nos cenários de cadastro |

> A conta de teste deve ser criada por você no staging, com dados fictícios e e-mail temporário. Não use dados pessoais reais.

**Ambiente testado:** `https://paciente-staging.lacreisaude.com.br/` (liberado pela organização de 14 a 18/12/2026).

## Como executar os testes

### Testes manuais

1. Abra o staging em janela anônima do Chrome.
2. **Desktop:** largura acima de 1024px (ex.: 1366 ou 1920). **Mobile:** DevTools (`F12`) → modo dispositivo (`Ctrl+Shift+M`) com largura entre 350px e 450px.
3. Use e-mail temporário e dados fictícios.
4. Siga os cenários dos arquivos `.feature` marcados com `@manual` e os casos do banco **Casos de Teste** no Notion.
5. Registre prints em `docs/evidencias/` (ou no Notion) e os problemas em **Bugs e Melhorias**.

### Testes automatizados

```bash
npm run cy:open       # modo interativo (recomendado para desenvolver)
npm test              # suíte do CI (@automatizado, sem @rascunho e sem @cria-conta)
npm run test:local    # inclui cenários que criam conta fictícia (@cria-conta)
npm run test:rascunhos  # cenários ainda em validação
```

Os relatórios são gerados em `reports/` (JSON e HTML).

### Tags usadas nos cenários

| Tag | Significado |
|---|---|
| `@manual` | Executado manualmente (ex.: depende de ler o e-mail) |
| `@automatizado` | Possui automação em Cypress |
| `@rascunho` | Automação ainda não validada no staging; fora do CI |
| `@cria-conta` | Cria uma conta fictícia no staging; fora do CI padrão |
| `@CT01` a `@CT06` | ID do caso no Notion (veja `docs/mapa-de-testes.md`) |

## Pipeline (GitHub Actions)

O workflow `.github/workflows/cypress.yml` roda a suíte em cada `push` na `main`, em `pull_request` e manualmente (`workflow_dispatch`). Configure em **Settings → Secrets and variables → Actions**:

- **Secrets:** `USER_EMAIL`, `USER_PASSWORD`
- **Variables:** `DOMINIO_EMAIL_TESTE`

Os relatórios do Cucumber e os screenshots de falha ficam como artefatos da execução.

**Última execução do pipeline:** https://github.com/EmersonS26/qa-lacrei-saude/actions/runs/50399101342

## Checklist de segurança aplicado

- [x] `cypress.env.json` está no `.gitignore` e não é versionado
- [x] `cypress.env.example.json` contém apenas placeholders
- [x] Credenciais do CI vêm de **GitHub Secrets** (`CYPRESS_USER_EMAIL`, `CYPRESS_USER_PASSWORD`), nunca do repositório
- [x] Massa de dados **fictícia** gerada em `cypress/support/dados.js` (domínio `example.com`)
- [x] E-mails temporários usados nos testes manuais
- [x] Senhas digitadas pelos testes não aparecem nos logs (`log: false`)
- [x] Prints e vídeos sem dados pessoais reais
- [x] Nenhum teste de carga real foi executado no staging
- [x] `.env`, `reports/`, `cypress/screenshots/` e `cypress/videos/` ignorados pelo Git
- [ ] Revisão final do histórico (`git log -p`) para confirmar que nenhuma credencial foi commitada

## Processo de rollback da automação

Use quando uma alteração quebrar a suíte ou o pipeline de forma crítica.

**1. Contenção imediata (1 minuto)**
- No GitHub: **Actions → Testes E2E (Cypress + Cucumber) → ⋯ → Disable workflow**, para interromper novas execuções.

**2. Reverter o commit problemático**

```bash
git log --oneline                 # identifique o commit com problema
git revert <SHA_DO_COMMIT>        # cria um novo commit que desfaz a mudança
git push origin main
```

**3. Restaurar somente o workflow para uma versão anterior**

```bash
git log --oneline -- .github/workflows/cypress.yml
git checkout <SHA_ANTERIOR> -- .github/workflows/cypress.yml
git commit -m "revert: restaura workflow para versão estável"
git push origin main
```

**4. Restaurar somente a suíte (cenários e passos)**

```bash
git checkout <SHA_ANTERIOR> -- cypress/
git commit -m "revert: restaura suíte de testes para versão estável"
git push origin main
```

**5. Reativar e validar**
- Reative o workflow e dispare uma execução manual (`Run workflow`).
- Se o problema estava em um cenário específico, adicione a tag `@rascunho` nele para tirá-lo do CI enquanto é corrigido.

**6. Registrar**
- Abra uma issue descrevendo a falha, a causa e a correção.

## Uso de IA e Refatoração

O uso de IA é permitido pelo desafio. Este projeto usou **Claude (Anthropic)** e, em um projeto anterior de portfólio, **ChatGPT**. Nenhuma credencial ou dado pessoal real foi inserido em prompts (LGPD).

**Onde a IA foi usada**
- Sugestão da estrutura do Notion (bancos de dados e páginas) e criação inicial por conector.
- Orientação sobre Gherkin e revisão dos cenários escritos por mim.
- Geração do esqueleto do repositório (configuração do Cypress + Cucumber, workflow e README).
- Redação inicial de sugestões de melhoria para os bugs.

**O que foi feito sem IA**
- Toda a execução manual no staging, prints, observação dos comportamentos e identificação dos bugs.

**Falhas e limitações da IA (registro honesto)**
- **Seletores não validados:** o código da automação foi escrito sem acesso ao staging; os seletores por texto são suposições e precisam de validação.
- **Diagnóstico errado inicial:** a IA classificou o bug de redefinição de senha como "intermitente (2 de 3 tentativas)". Ao observar com calma, constatei que a tela de "link expirado" aparece por cerca de meio segundo e o sistema redireciona para "Senha alterada com sucesso!"; o diagnóstico foi corrigido.
- **Falso bug:** a IA tratou como possível defeito o cursor piscando nas opções do pós-cadastro; era o modo de navegação por cursor do Chrome (`F7`).
- **Cobertura excessiva no planejamento:** a IA sugeriu mais casos do que o escopo pedia; reduzi para os três fluxos do desafio.
- **Registro de bug sem sustentação:** um bug de "login recusado" foi registrado a partir de um teste isolado e não se reproduziu; removi do relatório.

**Como refatorei:** ajustei os cenários Gherkin ao comportamento real observado, separei o que é manual do que é automatizável (`@manual`, `@automatizado`, `@rascunho`) e centralizei os seletores em `cypress/support/helpers.js` para facilitar a correção.

## Limitações conhecidas

- Os cenários de ponta a ponta que dependem de **link no e-mail** (confirmação de cadastro e redefinição de senha) são manuais; a automação cobre apenas até o envio.
- Os seletores e textos marcados com `TODO` precisam ser validados no staging.
- Cenários `@rascunho` já foram executados manualmente (quando indicado), mas a automação ainda não foi validada no staging.
- O staging só fica disponível de 14 a 18/12/2026; depois disso, a execução do pipeline depende do ambiente.
- **Mobile:** os seis casos CT01–CT06 foram executados manualmente. A automação Cypress deste repositório tem foco nos cenários Desktop; os cenários Mobile não são executados pela pipeline. Consulte o Notion para os resultados individuais.
