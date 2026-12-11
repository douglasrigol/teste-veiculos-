DROP TABLE IF EXISTS log_transacao, veiculos, marcas CASCADE;

CREATE TABLE marcas (
	 codigo INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
	 nome VARCHAR(50) NOT NULL CHECK (trim(nome) <> ''));
	 

CREATE TABLE veiculos (
	codigo INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    placa VARCHAR(7) NOT NULL UNIQUE CHECK (placa ~ '^[A-Z]{3}[0-9][A-Z0-9][0-9]{2}$'),
    modelo VARCHAR(50) NOT NULL CHECK (trim(modelo) <> ''),
	ano INT NOT NULL CHECK (ano >= 1950 AND ano <= EXTRACT(YEAR FROM CURRENT_DATE) + 1),
    marca_codigo INT NOT NULL REFERENCES marcas (codigo)
);

CREATE UNIQUE INDEX marcas_nome_unq ON marcas (lower(trim(nome)));

CREATE INDEX veiculos_marca_codigo_idx ON veiculos (marca_codigo);

CREATE TABLE  log_transacao (
	codigo INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	operacao VARCHAR(50) NOT NULL,
	data_hora TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP NOT NULL );

CREATE OR REPLACE FUNCTION registrar_veiculos ()
	RETURNS trigger AS $$ 
	BEGIN 
    INSERT INTO log_transacao (operacao) VALUES (TG_OP);
	RETURN NULL;
	END;
	$$ LANGUAGE plpgsql;

CREATE TRIGGER  trigger_log_transacao 
	AFTER INSERT OR UPDATE OR DELETE
	ON veiculos
	FOR EACH ROW
	EXECUTE FUNCTION registrar_veiculos ();


	
	
