const express = require("express");
const db = require("./database");

const catalogosRoutes = require("./routes/catalogos");
const oportunidadesRoutes = require("./routes/oportunidades");

const app = express();

app.use(express.json());
app.use("/api", catalogosRoutes);
app.use("/api", oportunidadesRoutes);

const PORT = 3000;

app.get("/", (req, res) => {
  res.send("API do Tech Opportunities Hub funcionando!");
});

app.get("/api/status", (req, res) => {
  res.json({
    status: "ok",
    message: "API do Tech Opportunities Hub funcionando!",
  });
});

app.get("/api/db-status", (req, res) => {
  const resultado = db.prepare("SELECT sqlite_version() AS versao").get();

  res.json({
    status: "ok",
    banco: "SQLite",
    versao: resultado.versao,
  });
});

app.listen(PORT, () => {
  console.log(`Servidor rodando na porta ${PORT}`);
});
