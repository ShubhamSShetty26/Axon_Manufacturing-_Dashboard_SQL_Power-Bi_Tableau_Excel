USE manufacture_datasets;
SHOW TABLES;
SELECT * FROM fact_production LIMIT 10;

/* 1.Total Production Quantity*/

select sum(produced_qty) as Total_Production
from fact_production;

-- 2.Total Rejected Quantity

select sum(Rejected_qty) as Total_Rejection
from fact_production;

-- 3 Overall Rejection Rate

select round(sum(Rejected_qty) * 100.0 / sum(Produced_Qty), 2) as Rejection_rate_ptc
from fact_production;

-- 4.Total Production value

select sum(Total_Value) as Total_Poduction_Value
from fact_production;

-- 5. Total Production by Department

select dd.Dept_Name,
	sum(fp.Produced_Qty) as Total_Production
from fact_production fp
join dim_department dd on fp.Dept_ID =dd.Dept_ID
group by dd.Dept_Name
order by Total_Production desc;

-- 6. Production By Machine

select dm.Operation_Name,
	sum(fp.Produced_Qty) as Total_Output
from fact_production fp
join dim_machine dm on fp.Machine_Code = dm.Machine_Code
group by dm.Operation_Name
order by Total_Output desc;

desc dim_machine;

-- 7. Machine Rejection Rate

select dm.Operation_Name,
	round(sum(fp.Rejected_Qty)*100.0 / sum(fp.Produced_Qty), 2) as Rejection_Rate
from fact_production fp
join dim_machine dm on fp.Machine_Code = dm.Machine_Code
group by dm.Operation_Name
order by Rejection_Rate desc;

-- 8.Employee Productivity

desc dim_employees;

select de.Employee_Name,
	sum(fp.produced_Qty) as Productivity
from fact_production fp
join dim_employees de on fp.Employee_Code = de.Employee_Code
group by de.employee_name
order by Productivity desc;

-- 9. Efficiency By Department

select dd.Dept_Name,
	round(avg(fp.Efficiency_Rate_Pct),2) as AVG_Efficiency
from fact_production fp
join dim_department dd on fp.Dept_ID = dd.Dept_ID
group by dd.Dept_Name
order by AVG_Efficiency desc;

-- 10 Monthly Production Trend

desc dim_date;

select dd.month_name,
	   dd.Year,
       sum(fp.produced_Qty) as Monthly_Production
from fact_production fp
join dim_date dd on fp.Date_FK = dd.Date
group by dd.Year, dd.Month_Name
order by dd.Year, dd.Month_Name;

-- 11. Monthly Rejection Treand

select dd.month_name,
	   dd.year,
       sum(fp.Rejected_Qty) as Monthly_Rejection
from fact_production fp
join dim_date dd on fp.Date_FK = dd.date
group by dd.year, dd.Month_Name
order by dd.Year, dd.Month_Name;

-- 12. Top 5 Customer BY Production

desc dim_customer;

select dc.Customer_Name,
       sum(fp.produced_Qty) as Total_Production
from fact_production fp
join dim_customer dc on fp.Customer_Code = dc.Customer_Code
group by dc.Customer_Name
order by Total_Production desc
limit 5;

-- Top Buyers by Production values

select db.Buyer_name,
	sum(fp.total_value) as total_value
from fact_production fp
join dim_buyer db on fp.Buyer_ID = db.Buyer_ID
group by db.Buyer_Name
order by Total_Value desc;

-- 14 Most Defective Items

desc dim_item;
select di.item_name,
	sum(fp.Rejected_Qty) as Total_Rejected
from fact_production fp
join dim_item di on fp.Item_Code = di.Item_Code
group by di.Item_Name
order by Total_Rejected desc;

-- Best Performing Machine by Efficiency

select dm.Operation_Name,
	round(avg(fp.efficiency_rate_pct),2) as avg_efficiency
from fact_production fp
join dim_machine dm on fp.Machine_Code = dm.Machine_Code
group by dm.Operation_Name
order by avg_efficiency desc
limit 1;

-- Machine Utilization Ranking

select dm.Operation_name,
	round(avg(fp.Machine_Utilization_Pct),2) as utillization 
from fact_production fp 
join dim_machine dm on fp.machine_code = dm.Machine_Code
group by dm.Operation_name
order by utillization desc;

-- Department vs Rejection Benchmark

with machine_eff as (
    select 
        dd.Dept_Name,
        dm.Machine_type,
        avg(fp.Efficiency_Rate_Pct) as Machine_Eff
    from fact_production fp
    join dim_department dd on fp.Dept_ID = dd.Dept_ID
    join dim_machine dm on fp.Machine_Code = dm.Machine_Code
    group by dd.Dept_Name, dm.Machine_type
)
select *,
       round(
           Machine_Eff -
           AVG(Machine_Eff) OVER (PARTITION BY Dept_Name),
           2
       ) AS Variance_From_Dept_Avg
FROM machine_eff;

-- Rank Machines by Production Within Each Department (To Find top-performing machine in each department)

select dd.dept_name,
	dm.machine_type,
    sum(fp.produced_qty) as total_production,
    rank() over(
		partition by dd.dept_name
        order by sum(fp.produced_qty) desc
	) as machine_rank
from fact_production fp
join dim_department dd on fp.Dept_ID = dd.Dept_ID
join dim_machine dm on fp.Machine_Code = dm.Machine_Code
group by dd.Dept_Name, dm.Machine_Type;

-- Identify Machines Performing Below Average Efficiency

select dm.machine_type,
	round(avg(fp.Efficiency_Rate_Pct),2) as avg_efficiency
from fact_production fp
join dim_machine dm on fp.machine_code = dm.machine_code
group by dm.machine_type
having avg(fp.Efficiency_Rate_Pct) <
	(select avg(Efficiency_Rate_Pct) from fact_production);
    
-- Best Customer by Profitability Proxy

SELECT 
    dc.Customer_Name,
    SUM(fp.Total_Value) AS Revenue,
    SUM(fp.Rejected_Qty) AS Rejections,
    ROUND(SUM(fp.Total_Value)/NULLIF(SUM(fp.Rejected_Qty),0),2) AS Revenue_Per_Rejection
FROM fact_production fp
JOIN dim_customer dc ON fp.Customer_code = dc.Customer_code
GROUP BY dc.Customer_Name
ORDER BY Revenue_Per_Rejection DESC;

-- Contribution % of Each Department to Total Production

select
    dd.Dept_Name,
    sum(fp.Produced_Qty) as Dept_Production,
    round(
        sum(fp.Produced_Qty) * 100.0 /
        sum(sum(fp.Produced_Qty)) over (),
        2
    ) as Contribution_Pct
from fact_production fp
join dim_department dd on fp.Dept_ID = dd.Dept_ID
group by dd.Dept_Name;
    

