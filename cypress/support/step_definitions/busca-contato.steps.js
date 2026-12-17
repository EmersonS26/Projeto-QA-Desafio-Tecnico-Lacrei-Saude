import { Given, When, Then } from "@badeball/cypress-cucumber-preprocessor";

Given("que estou autenticado como pessoa usuária de teste", () => {
  cy.loginComSessao();
});

Given("que estou na página de busca de profissionais", () => {
  cy.visit("/saude/paciente/profissionais/buscar/");
});

When("clico em {string} no primeiro resultado", (texto) => {
  cy.contains("button, a", texto).first().click();
});

When("pesquiso por {string}", (termo) => {
  // TODO: confirmar o seletor real da barra de pesquisa no staging.
  cy.get('input[type="search"], input[placeholder*="esquis" i]')
    .first()
    .clear()
    .type(termo);
  cy.contains("button", /^pesquisar$/i).click();
});

Then("vejo a tela {string}", (titulo) => {
  cy.contains("h1, h2", titulo).should("be.visible");
});

Then("vejo o campo de celular para confirmação", () => {
  cy.contains("Qual é o seu número de celular?").should("be.visible");
});

Then("vejo a mensagem de nenhum resultado encontrado", () => {
  // TODO: substituir pelo texto exato após o teste manual.
  cy.contains(/nenhum|n[ãa]o encontramos|0 resultado/i).should("be.visible");
});
