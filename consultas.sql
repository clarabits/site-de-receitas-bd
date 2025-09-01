-- -- Quais receitas não foram comentadas? (bianca)
SELECT r.titulo AS receitas_sem_comentarios
FROM Receita r
LEFT JOIN Comenta c ON r.cod = c.cod_receita
WHERE c.cod_receita IS NULL
GROUP BY r.titulo;


-- -- Listar todos os comentários em receitas com um dado ingrediente (bianca)
SELECT texto AS comentario_de_receitas_que_contem_ovo
FROM Comenta c
JOIN Requer re ON c.cod_receita = re.cod_receita
JOIN Ingrediente i ON re.nome_ingrediente = i.nome
WHERE i.nome = 'Ovo';


-- Listar os proprietários de todas as receitas que tenham a avaliação média máxima de 5 estrelas (ana clara)
SELECT nome,foto
FROM Usuario
WHERE email IN (
	SELECT proprietario
	FROM Receita
	WHERE media_avaliacoes = 5
);


-- Quantas receitas postadas possuem tempo de preparo maior que 30 minutos e pertencem a mesma categoria? (ana clara)
SELECT categoria, COUNT(*) AS total_receitas
FROM Categoria_Receita c
JOIN Receita r ON r.cod = c.cod_receita
WHERE r.t_preparo > 30
GROUP BY c.categoria;


-- Qual é o nome dos usuários que fizeram pelo menos 4 comentários (gabriela)
SELECT u.nome, COUNT(c.email_usuario) AS total_comentarios
FROM Usuario u
JOIN Comenta c ON u.email = c.email_usuario
GROUP BY u.nome
HAVING COUNT(c.email_usuario) >= 4;


-- Listar todas as receitas da categoria 'Vegano' (gabriela)
SELECT R.titulo, R.descricao
FROM Receita R
JOIN Categoria_Receita CR ON R.cod = CR.cod_receita
WHERE CR.categoria = 'Vegano';