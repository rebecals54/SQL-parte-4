--JOINS: LEFT, RIGHT, FULL, INNER

--EXEMPLO 1: Utilize o LEFT JOIN para fazer join entre as tabelas 
--temp.tables.tabela_1 e temp_tables.tabela_2:
select *  from temp_tables.tabela_1
select *  from temp_tables.tabela_2


select t1.cpf,t1.name,t2.state
from temp_tables.tabela_1 as t1 left join temp_tables.tabela_2 as t2
	on t1.cpf = t2.cpf


--Exemplo 2: Utilize o INNER JOIN para fazer  join entre as tabelas
-- temp_tables.tabela_1 e temp_tables.tabela_2
select t1.cpf,t1.name,t2.state
from temp_tables.tabela_1 as t1 inner join temp_tables.tabela_2 as t2
	on t1.cpf = t2.cpf


--Exemplo 3: Utilize o RIGHT JOIN para fazer  join entre as tabelas
-- temp_tables.tabela_1 e temp_tables.tabela_2
select t1.cpf,t1.name,t2.state
from temp_tables.tabela_1 as t1 right join temp_tables.tabela_2 as t2
	on t1.cpf = t2.cpf


--Exemplo 4: Utilize o FULL JOIN para fazer  join entre as tabelas
-- temp_tables.tabela_1 e temp_tables.tabela_2
select t1.cpf,t1.name,t2.state
from temp_tables.tabela_1 as t1 full join temp_tables.tabela_2 as t2
	on t1.cpf = t2.cpf


-- EXERCÍCIOS ########################################################################

-- (Exemplo 1) Identifique qual é o status profissional mais frequente nos clientes 
-- que compraram automóveis no site
select cus.professional_status,fun.paid_date
from sales.funnel as fun
left join sales.customers as cus 
	on cus.customer_id = cus.customer_id

	

-- (Exemplo 2) Identifique qual é o gênero mais frequente nos clientes que compraram
-- automóveis no site. Obs: Utilizar a tabela temp_tables.ibge_genders
select * from temp_tables.ibge_genders limit 10


-- (Exemplo 3) Identifique de quais regiões são os clientes que mais visitam o site
-- Obs: Utilizar a tabela temp_tables.regions
select * from sales.customers limit 10
select * from temp_tables.regions limit 10




