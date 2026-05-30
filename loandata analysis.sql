use loandataset;
select * from loan_cleandata limit 10;
-- percentage of loan approved vs denied
select Loan_Status, count(*) as Total_applications, 
count(*)*100/(select count(*) from loan_cleandata) as percentage 
from loan_cleandata
group by Loan_Status;
-- application approved vs credit history
select Credit_History,Loan_Status, count(*) as total
from loan_cleandata
group by Credit_History,Loan_Status
order by Credit_History;
-- approval rate by credit history
-- loan status == 1 == approved  *100 / total count(*), group by credit history
select Credit_History,
round(sum(case when Loan_Status = 1 then 1 else 0 end)*100 / count(*),2) as approval_rate
from loan_cleandata
GROUP BY Credit_History;
-- Income group vs loan approval(can also compare with credit history among income groups)
select IncomeGroup,
count(*) as total_application,
sum(case when Loan_Status = 1 then 1 else 0 end )as approved,
round(sum(case when Loan_Status = 1 then 1 else 0 end)*100/count(*),2) as approval_rate
FROM loan_cleandata
group by IncomeGroup;
-- loan_amount vs loan approval
select Loan_Status,round(avg(LoanAmount),2) as Avg_loanAmount from loan_cleandata
group by Loan_Status;
-- Risk analysis loan-to-income basis
select
case when Loan_to_IncomeR < 0.2 then 'Low risk'
when  Loan_to_IncomeR between 0.2 and 0.5 then 'Medium risk'
else 'High risk'
end as Risk,
count(*) as total_applications,
sum(case when Loan_Status = 1 then 1 else 0 end)as approved
from loan_cleandata
group by Risk;
-- approval rate by property area
SELECT 
    Property_Area,
    ROUND(SUM(CASE WHEN Loan_Status = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS approval_rate
FROM loan_cleandata
GROUP BY Property_Area 
order by approval_rate desc;


