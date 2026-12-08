CREATE TABLE marcas (
	 codigo SERIAL PRIMARY KEY, 
	 nome VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE veiculos (
	codigo SERIAL PRIMARY KEY,
	placa VARCHAR(10) NOT NULL UNIQUE,
	modelo VARCHAR(50) NOT NULL, 
	ano INT NOT NULL CHECK (ano >= 1950 AND ano <= EXTRACT(YEAR FROM CURRENT_DATE)),
	marca INT NOT NULL REFERENCES marcas (codigo)
);

CREATE TABLE  log_transacao (
	codigo SERIAL PRIMARY KEY,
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


	
	