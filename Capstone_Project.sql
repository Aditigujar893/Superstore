create database superstore_db;
use superstore_db;
select * from book2;
select * from book3;

select sub_category,sum(profit) as total_profit 
from book3
group by sub_category
order by total_profit desc
limit 5;

select sub_category,sum(profit) as total_profit 
from book3
group by sub_category
order by total_profit asc
limit 5;

select discount_tier,avg(profit_margin) as avg_profit_margin
from book3
group by discount_tier
order by avg_profit_margin;

select region ,count(*) as loss_making_orders,sum(profit) as total_profit
from book3
where profit<0
group by region
order by loss_making_orders desc;

select 
   case
      when discount >0.40 then 'high discount'
      else 'Other discounts'
      end as discount_group,
      avg(profit) as average_profit,
      sum(profit) as total_profit,
      count(*)as total_orders
from book3
group by discount_group;


