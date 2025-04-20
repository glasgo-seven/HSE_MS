select * from logs_v2 ;

select * from transactions_v2 ;

-- Фильтрация «хороших» валют (USD, EUR, RUB),
-- подсчёт суммарной суммы транзакций по каждой валюте.
select * from transactions_v2
where currency in ('USD', 'EUR', 'RUB') ;

-- Подсчёт количества мошеннических (is_fraud=1) и нормальных (is_fraud=0) транзакций,
-- суммарной суммы и среднего чека.
select
	is_fraud,
	count(is_fraud) as count
from transactions_v2
group by is_fraud ;

-- Группировка по датам с вычислением ежедневного количества транзакций,
-- суммарного объёма и среднего amount
select
	date(transaction_date) as t_date,
	count(*) as t_count,
	sum(amount) as a_sum,
	avg(amount) as a_avg
from transactions_v2
group by date(transaction_date) ;

-- JOIN с таблицей logs_v2 по transaction_id,
-- чтобы посчитать количество логов на одну транзакцию,
select
	t.transaction_id,
	count(l.log_id) as log_count
from transactions_v2 t
left join logs_v2 l on t.transaction_id = l.transaction_id
group by t.transaction_id ;

-- JOIN с таблицей logs_v2 по transaction_id,
-- чтобы выделить самые частые категории category и т.д.
select
	l.category,
	count(*) as category_count,
	count(distinct t.transaction_id) as transaction_count
from transactions_v2 t
left join logs_v2 l on t.transaction_id = l.transaction_id
group by l.category
order by category_count desc;
