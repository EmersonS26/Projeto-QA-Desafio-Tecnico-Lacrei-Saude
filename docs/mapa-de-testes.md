# Mapa de testes (rastreabilidade)

Relaciona cada caso do banco **Casos de Teste** (Notion) aos cenários Gherkin do repositório.

> Os textos dos passos nos arquivos `.feature` foram padronizados para a automação (ex.: "vejo" em vez de "visualizo"), mas o comportamento descrito é o mesmo documentado no Notion.

| ID | Caso (Notion) | Fluxo | Tipo | Arquivo `.feature` | Execução | Desktop | Mobile |
|---|---|---|---|---|---|---|---|
| CT01 | Cadastro com dados válidos | Cadastro | Positivo | `cadastro.feature` | Manual | Passou | A executar |
| CT02 | Cadastro com dados inválidos (e-mail) | Cadastro | Negativo | `cadastro.feature` | Manual + automação | Passou | A executar |
| CT03 | Busca de pessoa profissional de saúde | Busca | Positivo e negativo | `busca-contato.feature` | Manual (automação em rascunho) | Passou | A executar |
| CT04 | Confirmação de agendamento (contatar profissional) | Contato | Negativo | `contato-profissional.feature` | Manual (depende de SMS) | Passou | A executar |
| CT05 | Recuperação de senha | Recuperação de senha | Positivo | `recuperacao-senha.feature` | Manual | Passou (com bug 1) | A executar |
| CT06 | Recuperação de senha com dados inválidos | Recuperação de senha | Negativo | `recuperacao-senha.feature` | Manual | Passou | A executar |

Cenários só de automação (sem caso próprio no Notion até o momento):
- Envio do cadastro com dados fictícios exibe a confirmação por e-mail (`@cria-conta`)
- Solicitar o link de redefinição com e-mail cadastrado
- Solicitar o link de redefinição com e-mail não cadastrado (`@rascunho`)

## Bugs encontrados (Notion: Bugs e Melhorias)

| ID | Título | Impacto |
|---|---|---|
| 1 | Tela de link expirado por ~0,5s antes de "Senha alterada com sucesso!" | Médio |
| 3 | Texto longo sem quebra ultrapassa o card e o botão "Agendar consulta" fica sobre o texto (busca) | Médio |
| 4 | Texto longo sem quebra extrapola o card e a página (tela Agendar consulta) | Médio |
