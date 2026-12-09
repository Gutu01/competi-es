// Isso é ECMAScript. Mas, por padrão, o node interpreta importações em CommonJS
// Para isso ser feito, deve-se trocar o type do packge.json, que está em Common, para module
import express from "express";

const app = express();

app.listen(3000, () => {
  console.log("Servidor rodando na porta 3000");
});
