select * from orders;

select * from order_items;

-- Группировка по payment_status: подсчитываем количество заказов,
-- сумму (total_amount), среднюю стоимость заказа.
select
	payment_status,
	count(order_id) as order_count,
	sum(total_amount) as total_sum,
	avg(total_amount) as avg_amount
from orders
group by payment_status ;

-- JOIN с order_items: подсчитать общее количество товаров,
-- общую сумму, среднюю цену за продукт.
select
	i.product_name,
	sum(o.total_amount * i.quantity) as total_quantity,
	sum(i.product_price * o.total_amount * i.quantity) as total_sum,
	avg(i.product_price) -- не совсем понял, что за средняя цена, если она точно указана ¯\(°_o)/¯
from orders o
join order_items i
on o.order_id = i.order_id 
group by i.product_name;

-- Отдельно посмотреть статистику по датам
-- (количество заказов и их суммарная стоимость за каждый день).
select
	date(o.order_date) as date,
	count(o.order_id) as total_orders,
	sum(i.product_price * o.total_amount * i.quantity) as total_sum
from orders o
join order_items i
on o.order_id = i.order_id 
group by date(o.order_date);

-- Выделить «самых активных» пользователей
-- (по сумме заказов или по количеству заказов).
select
	o.user_id,
	count(o.order_id) as total_orders,
	sum(i.product_price * o.total_amount * i.quantity) as total_sum
from orders o
join order_items i
on o.order_id = i.order_id 
group by o.user_id ;







