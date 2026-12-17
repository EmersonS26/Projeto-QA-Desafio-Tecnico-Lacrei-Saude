// Massa de dados 100% fictícia (LGPD): nenhum dado pessoal real é usado ou versionado.
export function gerarUsuarioFicticio() {
  const sufixo = Date.now();
  const dominio = Cypress.env("DOMINIO_EMAIL_TESTE") || "example.com";
  return {
    nome: "Teste",
    sobrenome: "Automacao",
    email: `qa.${sufixo}@${dominio}`,
    senha: Cypress.env("SENHA_FICTICIA") || "Senha@12345",
  };
}

export const EMAIL_INVALIDO = "emailinvalido@.com";
