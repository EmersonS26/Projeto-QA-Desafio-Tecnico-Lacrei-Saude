# language: pt
@busca-contato
Funcionalidade: Busca de pessoa profissional de saúde e acesso ao contato
  Como pessoa usuária autenticada
  Quero buscar uma pessoa profissional e acessar a etapa de agendamento
  Para encontrar atendimento compatível com o que procuro

  Contexto:
    Dado que estou autenticado como pessoa usuária de teste

  # Manual: Passou no Desktop (CT03). Automação ainda não validada no staging.
  @automatizado @rascunho @CT03
  Cenário: Buscar pessoa profissional e acessar a tela de agendamento
    Dado que estou na página de busca de profissionais
    Quando clico em "Agendar consulta" no primeiro resultado
    Então vejo a tela "Agendar consulta"
    E vejo o campo de celular para confirmação

  # Cenário descrito no CT03; o resultado obtido deste cenário ainda não está registrado no Notion.
  @automatizado @rascunho @CT03
  Cenário: Busca sem resultados correspondentes
    Dado que estou na página de busca de profissionais
    Quando pesquiso por "zzzzzz"
    Então vejo a mensagem de nenhum resultado encontrado
