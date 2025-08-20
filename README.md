
# 📊 SQL: Joins & Union

Este repositório contém exemplos práticos de **JOINS** e **UNION** no SQL.
O objetivo é fixar conceitos importantes utilizados para relacionar tabelas em bancos de dados relacionais.

---

## 🔗 JOINS

Os **JOINS** são usados para combinar registros de duas ou mais tabelas, a partir de uma condição de relacionamento.

### 1. **LEFT JOIN**

Retorna todos os registros da tabela da **esquerda** e apenas os correspondentes da tabela da direita.

```sql
select t1.cpf, t1.name, t2.state
from temp_tables.tabela_1 as t1 
left join temp_tables.tabela_2 as t2
  on t1.cpf = t2.cpf;
```

---

### 2. **INNER JOIN**

Retorna apenas os registros que possuem correspondência em ambas as tabelas.

```sql
select t1.cpf, t1.name, t2.state
from temp_tables.tabela_1 as t1 
inner join temp_tables.tabela_2 as t2
  on t1.cpf = t2.cpf;
```

---

### 3. **RIGHT JOIN**

Retorna todos os registros da tabela da **direita** e apenas os correspondentes da tabela da esquerda.

```sql
select t1.cpf, t1.name, t2.state
from temp_tables.tabela_1 as t1 
right join temp_tables.tabela_2 as t2
  on t1.cpf = t2.cpf;
```

---

### 4. **FULL JOIN**

Retorna todos os registros quando há correspondência em uma das tabelas (esquerda ou direita).

```sql
select t1.cpf, t1.name, t2.state
from temp_tables.tabela_1 as t1 
full join temp_tables.tabela_2 as t2
  on t1.cpf = t2.cpf;
```

---

## 📝 Exercícios Práticos com JOINS

1. **Status profissional mais frequente nos clientes que compraram automóveis:**

```sql
select cus.professional_status, fun.paid_date
from sales.funnel as fun
left join sales.customers as cus 
  on fun.customer_id = cus.customer_id;
```

---

2. **Identificar o gênero mais frequente nos clientes que compraram automóveis (utilizando `ibge_genders`):**

```sql
select * 
from temp_tables.ibge_genders 
limit 10;
```

---

3. **Regiões dos clientes que mais visitam o site (utilizando `regions`):**

```sql
select * from sales.customers limit 10;
select * from temp_tables.regions limit 10;
```

---

## 📌 UNION

O **UNION** é utilizado para unir resultados de duas ou mais consultas SQL.
⚠️ Importante: O número de colunas e os tipos de dados devem ser compatíveis entre as consultas.

* `UNION ALL`: une todos os resultados, incluindo duplicados.
* `UNION`: une os resultados, **desconsiderando os linhas ou colunas que apresentam o mesmo conjunto de dados**.

### Exemplo:

```sql
select * from sales.products 
union all
select * from temp_tables.products_2;
```
