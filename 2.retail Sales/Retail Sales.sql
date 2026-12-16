select * from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`;

select `Transaction ID`,
        Date,
       `Customer ID`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`;

select distinct (`Product Category`)
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`;

select distinct (Gender)
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`;

select* 
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`
where Age >40;

select*
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`
where `Price Per Unit` between 100 and 500;

select*
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`
where `Product Category` = 'Beauty' or `Product Category`='Electronics';

select*
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`
where `Product Category` <> 'Clothing';

select*
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`
where Quantity >= 3;

select Count (`Transaction ID`) AS `Total_Transactions`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`;

select Avg (Age) AS `Average_Age`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`;

select Sum (Quantity) As `Total_Quantity`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`;

select Max (`Total Amount`) As `Max_Total_Amount`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`;

select Min (`Price Per Unit`) As `Min_Price_Per_Unit`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`;

select distinct (`Product Category`),
       Count (`Transaction ID`) As `Transaction_Count`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`
Group by `Product Category`;

select Sum (`Total Amount`) As `Total_Revenue`,
       Gender
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`
Group by Gender;

select Avg (`Price Per Unit`) As `average_Price`,
       `Product Category`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`
Group by `Product Category`;

select Sum (`Total Amount`) As `Total_Revenue`,
       `Product Category`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`
Group by  `Product Category`
Having Sum (`Total Amount`) > 10000;

select Avg (Quantity) As `Average_Quantity`,
       `Product Category`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`
Group by `Product Category`
Having Avg (Quantity) > 2;

select `Transaction ID`,
       `Total Amount` ,
Case 
    when `Total Amount` > 1000 Then 'High'
else 'Low'
End as `Spending_Level`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4`;

select `Customer ID`,
       Age,
Case
    When Age <30 then 'Youth'
    when Age between 30 And 59 then 'Adult'
    when Age >=60 then 'Senior'
End as `Age_Group`
from `workspace`.`default`.`1772863390983_retail_sales_dataset_4` ;
