# language: pt
@contato
Funcionalidade: Confirmação de agendamento ao contatar pessoa profissional por SMS
  Como pessoa usuária da plataforma Lacrei Saúde
  Quero que o sistema valide corretamente meu número de celular e o código SMS
  Para garantir segurança e impedir confirmações inválidas no agendamento

  # Todos os cenários abaixo dependem de SMS real: execução manual (Notion: CT04, Desktop: Passou)

  @manual @CT04
  Cenário: Confirmar agendamento com código SMS incorreto
    Dado que estou na tela de agendamento da pessoa profissional
    E informei um número de celular válido e solicitei o código por SMS
    Quando insiro um código de verificação incorreto
    E clico em "Confirmar"
    Então o agendamento não é confirmado
    E vejo uma mensagem informando que o código está incorreto

  @manual @CT04
  Cenário: Confirmar agendamento sem preencher o código SMS
    Dado que estou na tela de agendamento da pessoa profissional
    E informei um número de celular válido e solicitei o código por SMS
    Quando deixo os campos do código de verificação em branco
    Então o botão "Confirmar" permanece desabilitado ou o envio é bloqueado com um aviso

  @manual @CT04
  Cenário: Solicitar código SMS com número de celular inválido ou incompleto
    Dado que estou na tela de agendamento da pessoa profissional
    Quando preencho o campo de celular com um número incompleto ou fora do formato válido
    Então o sistema impede o envio do código ou exibe mensagem de formato inválido

  @manual @CT04
  Cenário: Solicitar novo código SMS ao atingir o limite de tentativas
    Dado que estou na tela de agendamento da pessoa profissional
    Quando o limite temporário de solicitações de código SMS é atingido
    Então vejo o aviso para aguardar alguns minutos
    E o botão "Enviar código" fica indisponível para novas solicitações
