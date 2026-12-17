import { preencherCampo, clicarBotao } from "./helpers";

// Login reaproveitado entre cenários com cy.session():
// a autenticação roda uma vez e a sessão é restaurada nos testes seguintes.
Cypress.Commands.add("loginComSessao", () => {
  const email = Cypress.env("USER_EMAIL");
  const senha = Cypress.env("USER_PASSWORD");

  if (!email || !senha) {
    throw new Error(
      "Defina USER_EMAIL e USER_PASSWORD em cypress.env.json (local) ou nos Secrets do GitHub (CI)."
    );
  }

  cy.session(
    [email],
    () => {
      cy.visit("/login/");
      preencherCampo("E-mail", email);
      preencherCampo("Senha", senha, { sensivel: true });
      clicarBotao("Entrar");
      cy.url().should("not.include", "/login");
    },
    { cacheAcrossSpecs: true }
  );
});
