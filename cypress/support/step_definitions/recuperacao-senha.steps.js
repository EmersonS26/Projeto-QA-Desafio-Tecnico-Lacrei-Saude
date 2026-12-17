import { When, Then } from "@badeball/cypress-cucumber-preprocessor";
import { preencherCampo } from "../helpers";

When("informo o e-mail cadastrado", () => {
  preencherCampo("E-mail", Cypress.env("USER_EMAIL"));
});

When("informo um e-mail não cadastrado", () => {
  const dominio = Cypress.env("DOMINIO_EMAIL_TESTE") || "example.com";
  preencherCampo("E-mail", `nao.cadastrado.${Date.now()}@${dominio}`);
});

Then("vejo a resposta do sistema para e-mail não cadastrado", () => {
  // TODO: substituir pelo texto exato após o teste manual.
  cy.contains(/n[ãa]o (est[áa]|foi|encontr)|verifique seu e-mail/i).should(
    "be.visible"
  );
});
