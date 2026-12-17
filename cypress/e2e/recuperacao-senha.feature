# language: pt
@recuperacao-senha
Funcionalidade: Recuperação de senha
  Como pessoa usuária que esqueceu a senha
  Quero redefinir minha senha pelo link enviado por e-mail
  Para voltar a acessar minha conta

  # Manual (Notion: CT05, Desktop: Passou). Bug relacionado: tela de link expirado por ~0,5s (LAC-BUG 1).
  @manual @CT05
  Cenário: Redefinir a senha com e-mail cadastrado
    Dado que estou na página de login
    Quando clico em "Esqueci minha senha"
    E informo o e-mail cadastrado
    E clico em "Enviar link"
    Então vejo a mensagem "Verifique seu e-mail para redefinir a senha"

    Quando clico em "Redefinir senha" no e-mail recebido
    E preencho uma nova senha válida
    E clico em "Cadastrar nova senha"
    Então vejo a mensagem "Senha alterada com sucesso!"

    Quando clico em "Voltar para Login"
    E entro com o e-mail e a nova senha
    Então acesso a conta com sucesso

  # Manual (Notion: CT06, Desktop: Passou). Parte do fluxo exige abrir o link recebido por e-mail.
  @manual @CT06
  Cenário: Impedir cadastro de nova senha sem caractere especial
    Dado que estou na tela "Cadastre nova senha" por meio de um link de redefinição válido
    Quando preencho a nova senha e a confirmação sem caractere especial
    E clico em "Cadastrar nova senha"
    Então o critério de caractere especial permanece pendente em vermelho
    E a senha não é cadastrada nem há redirecionamento para a tela de sucesso

  @manual @CT06
  Cenário: Impedir cadastro de nova senha com regras de complexidade pendentes
    Dado que estou na tela "Cadastre nova senha" por meio de um link de redefinição válido
    Quando preencho a nova senha e a confirmação deixando regras de complexidade pendentes
    E clico em "Cadastrar nova senha"
    Então os critérios não atendidos permanecem destacados em vermelho
    E a redefinição não é concluída

  @manual @CT06
  Cenário: Impedir cadastro de nova senha com menos de 8 caracteres
    Dado que estou na tela "Cadastre nova senha" por meio de um link de redefinição válido
    Quando preencho a nova senha e a confirmação com menos de 8 caracteres
    E clico em "Cadastrar nova senha"
    Então o critério "8 Caracteres ou mais" permanece pendente em vermelho
    E o sistema não prossegue para a confirmação de senha alterada

  @manual @CT06
  Cenário: Impedir cadastro de nova senha com campos em branco
    Dado que estou na tela "Cadastre nova senha" por meio de um link de redefinição válido
    Quando deixo a nova senha e a confirmação vazias
    E clico em "Cadastrar nova senha"
    Então vejo a mensagem "Este campo é obrigatório."
    E a redefinição não é concluída

  # Automatizado até onde é possível sem ler a caixa de e-mail
  @automatizado
  Cenário: Solicitar o link de redefinição com e-mail cadastrado
    Dado que estou na página de login
    Quando clico em "Esqueci minha senha"
    E informo o e-mail cadastrado
    E clico em "Enviar link"
    Então vejo a mensagem "Verifique seu e-mail para redefinir a senha"

  # Ainda sem execução manual registrada no Notion; registrar a mensagem real antes de automatizar
  @automatizado @rascunho
  Cenário: Solicitar o link de redefinição com e-mail não cadastrado
    Dado que estou na página de login
    Quando clico em "Esqueci minha senha"
    E informo um e-mail não cadastrado
    E clico em "Enviar link"
    Então vejo a resposta do sistema para e-mail não cadastrado
