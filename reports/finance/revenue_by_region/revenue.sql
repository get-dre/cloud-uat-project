select region, entity, strftime(issued, '%Y-%m') as month,
       count(*) as invoices, sum(amount)::decimal(14,2) as revenue
from read_csv('data/invoices.csv')
group by all
order by month, region, entity
