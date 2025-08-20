--UNION: colagem entre tabelas, sendo necessário que o n° de 
-- colunas e linhas sejam iguais entre as tabelas 
--Comandos: UNIOR ALL(pegar todos os conteúdos, pode haver repetição
-- caso haja dados repetidos)  e UNION( cola as informações desconsiderando
-- os dados duplicados) 

--Exemplo 1: Una a tabela sales.products com a tabela 
-- temp_tables.products_2
select * from sales.products 
union all
select * from temp_tables.products_2