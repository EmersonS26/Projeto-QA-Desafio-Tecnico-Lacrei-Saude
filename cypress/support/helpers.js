// Funções auxiliares usadas pelas step definitions.
// ATENÇÃO: os seletores abaixo se baseiam nos TEXTOS visíveis (rótulos e botões),
// por serem mais estáveis que classes CSS. Valide cada um no staging e ajuste
// aqui (um único lugar) quando algum texto for diferente.

const escaparRegex = (texto) => texto.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");

const textoExato = (texto) =>
  new RegExp(`^\\s*${escaparRegex(texto)}\\s*\\*?\\s*$`, "i");

export function preencherCampo(rotulo, valor, { sensivel = false } = {}) {
  cy.contains("label", textoExato(rotulo))
    .invoke("attr", "for")
    .then((id) => {
      cy.get(`[id="${id}"]`).clear().type(valor, { log: !sensivel });
    });
}

export function clicarBotao(texto) {
  cy.contains("button, a", textoExato(texto)).click();
}

export function marcarAceites() {
  cy.get("body").then(($body) => {
    if ($body.find('input[type="checkbox"]').length) {
      cy.get('input[type="checkbox"]').check({ force: true, multiple: true });
    }
  });
}
