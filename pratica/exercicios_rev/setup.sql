CREATE DATABASE estudo_sql;

CREATE TABLE clientes (
  id    INT PRIMARY KEY,
  nome  TEXT,
  tipo  TEXT            -- 'credenciado' ou 'faturado'
);

CREATE TABLE exames (
  id          INT PRIMARY KEY,
  cliente_id  INT REFERENCES clientes(id),
  data        DATE,
  valor       NUMERIC(10,2),
  pago        BOOLEAN
);

CREATE TABLE mensalidades (
  id          INT PRIMARY KEY,
  cliente_id  INT REFERENCES clientes(id),
  mes         DATE,     -- primeiro dia do mês
  valor       NUMERIC(10,2),
  pago        BOOLEAN
);

INSERT INTO clientes VALUES
  (1,'Alfa','faturado'), (2,'Beta','credenciado'), (3,'Gama','faturado');

INSERT INTO exames VALUES
  (1,1,'2026-10-05',100,false), (2,1,'2026-10-20',150,false),
  (3,1,'2026-11-03',80,true),   (4,2,'2026-11-10',200,false);

INSERT INTO mensalidades VALUES
  (1,1,'2026-10-01',300,false), (2,1,'2026-11-01',300,false),
  (3,2,'2026-11-01',250,true);