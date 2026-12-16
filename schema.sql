CREATE TABLE "Usuario" (
  "id" INTEGER PRIMARY KEY AUTOINCREMENT,
  "nome" varchar(100) NOT NULL,
  "email" varchar(100) UNIQUE NOT NULL,
  "senha" varchar(255) NOT NULL,
  "objetivo" varchar(255)
);

CREATE TABLE "Empresa" (
  "id" INTEGER PRIMARY KEY AUTOINCREMENT,
  "nome" varchar(150) NOT NULL
);

CREATE TABLE "Oportunidade" (
  "id" INTEGER PRIMARY KEY AUTOINCREMENT,
  "titulo" varchar(150) NOT NULL,
  "descricao" text NOT NULL,
  "requisitos" text,
  "data_final_inscricao" timestamp,
  "modalidade_id" int NOT NULL,
  "area_de_estudo_id" int NOT NULL,
  "nivel_conhecimento_id" int NOT NULL,
  "status_oportunidade_id" int NOT NULL,
  "data_ultima_atualizacao" datetime NOT NULL,
  FOREIGN KEY ("modalidade_id") REFERENCES "Modalidade" ("id"),
  FOREIGN KEY ("area_de_estudo_id") REFERENCES "AreaEstudo" ("id"),
  FOREIGN KEY ("nivel_conhecimento_id") REFERENCES "NivelConhecimento" ("id"),
  FOREIGN KEY ("status_oportunidade_id") REFERENCES "StatusOportunidade" ("id")
);

CREATE TABLE "Modalidade" (
  "id" INTEGER PRIMARY KEY AUTOINCREMENT,
  "nome" varchar(100) NOT NULL
);

CREATE TABLE "Fonte" (
  "id" INTEGER PRIMARY KEY AUTOINCREMENT,
  "endereco_url" varchar(255) UNIQUE NOT NULL
);

CREATE TABLE "NivelConhecimento" (
  "id" INTEGER PRIMARY KEY AUTOINCREMENT,
  "descricao" varchar(255) UNIQUE NOT NULL
);

CREATE TABLE "AreaEstudo" (
  "id" INTEGER PRIMARY KEY AUTOINCREMENT,
  "nome" varchar(150) NOT NULL
);

CREATE TABLE "StatusOportunidade" (
  "id" INTEGER PRIMARY KEY AUTOINCREMENT,
  "nome" varchar(100) NOT NULL
);

CREATE TABLE "Habilidade" (
  "id" INTEGER PRIMARY KEY AUTOINCREMENT,
  "nome" varchar(100) NOT NULL
);

CREATE TABLE "UsuarioHabilidade" (
  "usuario_id" int NOT NULL,
  "habilidade_id" int NOT NULL,
  "nivelconhecimento_id" int,
  PRIMARY KEY ("usuario_id", "habilidade_id"),
  FOREIGN KEY ("usuario_id") REFERENCES "Usuario" ("id"),
  FOREIGN KEY ("habilidade_id") REFERENCES "Habilidade" ("id"),
  FOREIGN KEY ("nivelconhecimento_id") REFERENCES "NivelConhecimento" ("id")
);

CREATE TABLE "EmpresaOportunidade" (
  "empresa_id" int NOT NULL,
  "oportunidade_id" int NOT NULL,
  PRIMARY KEY ("empresa_id", "oportunidade_id"),
  FOREIGN KEY ("empresa_id") REFERENCES "Empresa" ("id"),
  FOREIGN KEY ("oportunidade_id") REFERENCES "Oportunidade" ("id")
);

CREATE TABLE "Inscricao" (
  "usuario_id" int NOT NULL,
  "oportunidade_id" int NOT NULL,
  PRIMARY KEY ("usuario_id", "oportunidade_id"),
  FOREIGN KEY ("usuario_id") REFERENCES "Usuario" ("id"),
  FOREIGN KEY ("oportunidade_id") REFERENCES "Oportunidade" ("id")
);

CREATE TABLE "HabilidadeOportunidade" (
  "oportunidade_id" int NOT NULL,
  "habilidade_id" int NOT NULL,
  PRIMARY KEY ("oportunidade_id", "habilidade_id"),
  FOREIGN KEY ("oportunidade_id") REFERENCES "Oportunidade" ("id"),
  FOREIGN KEY ("habilidade_id") REFERENCES "Habilidade" ("id")
);

CREATE TABLE "OportunidadeFonte" (
  "oportunidade_id" int NOT NULL,
  "fonte_id" int NOT NULL,
  PRIMARY KEY ("oportunidade_id", "fonte_id"),
  FOREIGN KEY ("oportunidade_id") REFERENCES "Oportunidade" ("id"),
  FOREIGN KEY ("fonte_id") REFERENCES "Fonte" ("id")
);

CREATE TABLE "ExperienciaUsuario" (
  "id" INTEGER PRIMARY KEY AUTOINCREMENT,
  "usuario_id" int,
  "cargo" varchar(100),
  "empresa_nome" varchar(150),
  "data_inicio" date,
  "data_fim" date,
  "descricao" text,
  FOREIGN KEY ("usuario_id") REFERENCES "Usuario" ("id")
);

CREATE TABLE "HistoricoStatus" (
  "id" INTEGER PRIMARY KEY AUTOINCREMENT,
  "usuario_id" int,
  "oportunidade_id" int,
  "status" varchar(100) NOT NULL,
  "data_mudanca" datetime NOT NULL,
  FOREIGN KEY ("usuario_id") REFERENCES "Usuario" ("id"),
  FOREIGN KEY ("oportunidade_id") REFERENCES "Oportunidade" ("id")
);