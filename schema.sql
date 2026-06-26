-- Execute este script uma única vez no seu banco Turso
-- (turso db shell <nome-do-banco> < schema.sql)
-- ou cole no console do Turso.

CREATE TABLE IF NOT EXISTS clients (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nome TEXT,
  telefone TEXT,
  email TEXT,
  regiao_mora TEXT,
  renda_bruta TEXT,
  regiao_interesse TEXT,
  possui_filhos INTEGER, -- 0 = não, 1 = sim, NULL = não respondido
  quantidade_filhos TEXT,
  moradia TEXT,
  profissional TEXT,
  estado_civil TEXT,
  fonte TEXT,
  fonte_outros TEXT,
  data_agendamento TEXT,
  horario_agendamento TEXT,
  observacoes TEXT,
  confirmado INTEGER, -- 0 = não, 1 = sim, NULL = não respondido
  status TEXT,
  vendas INTEGER, -- 0 = não, 1 = sim, NULL = não respondido
  tipo_venda TEXT,
  created_at TEXT DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS operators (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  email TEXT UNIQUE,
  senha TEXT,
  palavra_chave TEXT,
  status TEXT DEFAULT 'Pendente', -- 'Pendente' ou 'Aprovado'
  created_at TEXT DEFAULT (datetime('now'))
);
