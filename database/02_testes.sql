-- TESTES PARA FUNCIONAR
INSERT INTO marcas (nome) VALUES ('Toyota');
INSERT INTO veiculos (placa, modelo, ano, marca_codigo) VALUES ('ABC1D23', 'Corolla', 2020, 1);
SELECT * FROM log_transacao;

-- TESTES QUE PRECISAM FALHAR
-- Placa repetida
INSERT INTO veiculos (placa, modelo, ano, marca_codigo) VALUES ('ABC1D23', 'Corolla', 2020, 1);
-- Modelo nulo
INSERT INTO veiculos (placa, modelo, ano, marca_codigo) VALUES ('XYZ9K88', NULL, 2020, 1);
-- Ano menor que 1950
INSERT INTO veiculos (placa, modelo, ano, marca_codigo) VALUES ('XYZ9K88', 'Corolla', 1900, 1);
-- Ano maior que o atual
INSERT INTO veiculos (placa, modelo, ano, marca_codigo) VALUES ('XYZ9K88', 'Corolla', 2030, 1);
-- Marca inexistente
INSERT INTO veiculos (placa, modelo, ano, marca_codigo) VALUES ('XYZ9K88', 'Corolla', 2020, 99);
-- Marca duplicada
INSERT INTO marcas (nome) VALUES ('Toyota');
-- Nome da marca nulo
INSERT INTO marcas (nome) VALUES (NULL);
-- Excluir marca com veículo vinculado
DELETE FROM marcas WHERE codigo = 1;

-- UPDATE E DELETE
UPDATE veiculos SET modelo = 'Corolla X' WHERE placa = 'ABC1D23';
DELETE FROM veiculos WHERE placa = 'ABC1D23';
SELECT * FROM log_transacao;
