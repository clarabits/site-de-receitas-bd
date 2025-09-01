-- criando o trigger para garantir a categoria de preparo rápido
CREATE FUNCTION checar_preparo_rapido() 
RETURNS TRIGGER AS $$
DECLARE 
    tempo_preparo INTEGER;
BEGIN 
    IF NEW.categoria = 'Preparo Rápido' THEN
        SELECT t_preparo INTO tempo_preparo FROM Receita WHERE cod = NEW.cod_receita;
        
        IF tempo_preparo > 30 THEN
            RAISE EXCEPTION 'A receita só pode pertencer ao Preparo Rápido se o seu tempo de preparo for menor ou igual a 30 min';
        END IF;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER checar_preparo_rapido 
BEFORE INSERT OR UPDATE ON Categoria_Receita 
FOR EACH ROW EXECUTE FUNCTION checar_preparo_rapido();

CREATE FUNCTION media_avaliacoes_insercao() RETURNS TRIGGER AS $$
	BEGIN
		UPDATE Receita 
		SET qtd_avaliacoes = CASE 
			WHEN qtd_avaliacoes IS NULL THEN 1
			ELSE qtd_avaliacoes + 1 
		END
		WHERE cod = NEW.cod_receita;

		UPDATE Receita 
		SET total_estrelas = CASE 
			WHEN total_estrelas IS NULL THEN NEW.qtd_estrelas
			ELSE total_estrelas + NEW.qtd_estrelas 
		END
		WHERE cod = NEW.cod_receita;

		UPDATE Receita 
		SET media_avaliacoes = total_estrelas / qtd_avaliacoes
		WHERE cod = NEW.cod_receita;

		RETURN NEW;
	END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER media_avaliacoes_insercao AFTER INSERT OR UPDATE ON Avalia 
FOR EACH ROW EXECUTE FUNCTION media_avaliacoes_insercao();


CREATE OR REPLACE FUNCTION media_avaliacoes_remocao() RETURNS TRIGGER AS $$
BEGIN
    UPDATE Receita
    SET 
        qtd_avaliacoes = qtd_avaliacoes - 1,
        total_estrelas = total_estrelas - OLD.qtd_estrelas,
        media_avaliacoes = CASE 
            WHEN (qtd_avaliacoes - 1) = 0 THEN 0
            ELSE (total_estrelas - OLD.qtd_estrelas) / (qtd_avaliacoes - 1)
        END
    WHERE cod = OLD.cod_receita;

    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER media_avaliacoes_remocao AFTER DELETE OR UPDATE ON Avalia
FOR EACH ROW EXECUTE FUNCTION media_avaliacoes_remocao();
