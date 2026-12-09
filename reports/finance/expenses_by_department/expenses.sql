select month, department, account, amount::decimal(14,2) as amount
from read_csv('data/expenses.csv')
order by month, department, account
