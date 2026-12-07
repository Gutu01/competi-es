// CommonJS - Maniera original de empacotar código JS para Node.js
const { createServer } = require('node:http');

// Esse script importa o módulo http nativo do node e ele define duas variáveis hostname e port
// Logo, quando nós utilizamos esse endereço IP, n´so estamos fazendo ums requisição para a própria máquina
const hostname = '127.0.0.1';
const port = 3000;

// Criado umas constante que executa CRUD server. CRUD server esse que sai de createServe lá de cima
const server = createServer((req, res) => {
  res.statusCode = 200;
  res.setHeader('Content-Type', 'text/plain');
  res.end('Aplicações Web servida pelo móduglo HTTP nativo do Node.js');
});
server.listen(port, hostname, () => {
  console.log(`Server running at http://${hostname}:${port}/`);
});