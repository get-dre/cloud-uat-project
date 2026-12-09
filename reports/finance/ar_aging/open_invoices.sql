select invoice_id, customer, region, issued, due, amount,
       greatest(date '{{ var("as_of") }}' - due, 0) as days_overdue,
       case
         when due >= date '{{ var("as_of") }}' then 'current'
         when date '{{ var("as_of") }}' - due <= 30 then '1-30'
         when date '{{ var("as_of") }}' - due <= 60 then '31-60'
         when date '{{ var("as_of") }}' - due <= 90 then '61-90'
         else '90+'
       end as bucket
from read_csv('data/invoices.csv')
where not paid and issued <= date '{{ var("as_of") }}'
order by days_overdue desc, customer
