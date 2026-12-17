import "./commands";

// Falhas de scripts de terceiros (ex.: widgets) não devem derrubar o teste.
Cypress.on("uncaught:exception", () => false);
