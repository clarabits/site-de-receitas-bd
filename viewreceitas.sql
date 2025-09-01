CREATE VIEW ReceitaCompleta AS
SELECT 
    r.cod AS codigo_receita,
    r.titulo,
    r.descricao,
    r.t_preparo::TEXT || ' minutos' AS tempo_preparo,
    r.dificuldade,
    r.rendimento,
    r.data_pub AS data_publicacao,
    r.media_avaliacoes,
    r.qtd_avaliacoes,
    r.total_estrelas,
    u.nome AS proprietario,
    STRING_AGG(DISTINCT c.categoria::TEXT, ', ') AS categorias,
    STRING_AGG(DISTINCT i.nome || ' (' || rq.val_medida || ' ' || i.uni_medida || ')', ', ') AS ingredientes
FROM Receita r
JOIN Usuario u ON r.proprietario = u.email
LEFT JOIN Categoria_Receita c ON r.cod = c.cod_receita
LEFT JOIN Requer rq ON r.cod = rq.cod_receita
LEFT JOIN Ingrediente i ON rq.nome_ingrediente = i.nome
GROUP BY r.cod, u.nome;
