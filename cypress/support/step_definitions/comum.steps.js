import { Given, When, Then } from "@badeball/cypress-cucumber-preprocessor";
import { clicarBotao } from "../helpers";

Given("que estou na página de login", () => {
  cy.visit("/login/");
});

When("clico em {string}", (texto) => {
  clicarBotao(texto);
});

Then("vejo a mensagem {string}", (mensagem) => {
  cy.contains(mensagem, { matchCase: false }).should("be.visible");
});
