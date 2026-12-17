# language: pt
@cadastro
Funcionalidade: Cadastro da pessoa usuária
  Como pessoa usuária da Lacrei Saúde
  Quero criar minha conta e concluir o pós-cadastro
  Para buscar pessoas profissionais de saúde

  # Executado manualmente (depende de confirmação por link no e-mail) - Notion: CT01
  @manual @CT01
  Cenário: Cadastro completo com dados válidos até a busca de profissionais
    Dado que estou na página inicial da plataforma
    Quando clico em "Criar conta"
    E preencho o formulário de cadastro com dados válidos
    E envio o formulário
    Então vejo a mensagem de agradecimento
    E vejo o aviso de 24 horas para confirmar o link enviado por e-mail

    Quando confirmo o e-mail pelo link recebido
    E informo o e-mail e a senha cadastrados na página de login
    E clico em "Login"
    Então vejo a página de boas-vindas com a opção "Continuar cadastro"

    Quando clico em "Continuar cadastro"
    E respondo as cinco perguntas do pós-cadastro clicando em "Próximo" a cada etapa
    E clico em "Concluir"
    Então vejo a mensagem "Seu cadastro foi concluído!"
    E vejo o resumo das respostas que escolhi

    Quando clico em "Buscar profissionais"
    Então sou direcionado para a página de busca de profissionais
    E vejo a barra de pesquisa

  # Automatizado parcialmente: cria uma conta fictícia e valida a tela de confirmação.
  # Fica fora do CI padrão (@cria-conta) para não gerar contas no staging a cada execução.
  @automatizado @cria-conta
  Cenário: Envio do cadastro com dados fictícios válidos exibe a confirmação por e-mail
    Dado que estou no formulário de cadastro
    Quando preencho o formulário de cadastro com dados fictícios
    E envio o formulário
    Então vejo a mensagem de agradecimento
    E vejo o aviso de 24 horas para confirmar o link enviado por e-mail

  # Notion: CT02
  @automatizado @CT02
  Cenário: Cadastro com e-mail em formato inválido
    Dado que estou no formulário de cadastro
    Quando preencho os campos com dados válidos
    E informo um e-mail em formato inválido
    Então vejo a mensagem de erro no campo de e-mail
    E não consigo concluir o cadastro
