import { Given, When, Then } from "@badeball/cypress-cucumber-preprocessor";
import { preencherCampo, clicarBotao, marcarAceites } from "../helpers";
import { gerarUsuarioFicticio, EMAIL_INVALIDO } from "../dados";

function preencherFormularioCadastro(usuario) {
  preencherCampo("Nome civil ou social", usuario.nome);
  preencherCampo("Sobrenome", usuario.sobrenome);
  preencherCampo("E-mail", usuario.email);
  preencherCampo("Confirme seu e-mail", usuario.email);
  preencherCampo("Senha", usuario.senha, { sensivel: true });
  preencherCampo("Confirme sua senha", usuario.senha, { sensivel: true });
  marcarAceites();
}

Given("que estou no formulário de cadastro", () => {
  cy.visit("/saude/paciente/cadastrar/");
});

When("preencho o formulário de cadastro com dados fictícios", () => {
  preencherFormularioCadastro(gerarUsuarioFicticio());
});

When("preencho os campos com dados válidos", () => {
  preencherFormularioCadastro(gerarUsuarioFicticio());
});

When("informo um e-mail em formato inválido", () => {
  preencherCampo("E-mail", EMAIL_INVALIDO);
  preencherCampo("Confirme seu e-mail", EMAIL_INVALIDO);
});

When("envio o formulário", () => {
  // TODO: validar o texto real do botão de envio no staging.
  cy.contains("button", /^(criar conta|cadastrar|continuar)$/i).click();
});

Then("vejo a mensagem de agradecimento", () => {
  // TODO: validar o texto real da mensagem de agradecimento.
  cy.contains(/obrigad[oae]/i).should("be.visible");
});

Then("vejo o aviso de 24 horas para confirmar o link enviado por e-mail", () => {
  cy.contains(/24\s*h/i).should("be.visible");
});

Then("vejo a mensagem de erro no campo de e-mail", () => {
  cy.contains("Por favor, utilize um formato de e-mail válido").should(
    "be.visible"
  );
});

Then("não consigo concluir o cadastro", () => {
  cy.url().should("include", "/cadastrar");
});
