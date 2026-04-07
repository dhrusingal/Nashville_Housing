use nashvilla_housingdb;
-- Data Overview

-- How many total records are in the dataset?
select count(*) from nashville_housing;

-- What are all the columns and their data types?
describe nashville_housing;

-- Are there any NULL or missing values in each column?
SELECT
  SUM(CASE WHEN ParcelID IS NULL THEN 1 ELSE 0 END) AS Null_ParcelID,
  SUM(CASE WHEN OwnerName IS NULL THEN 1 ELSE 0 END) AS Null_OwnerName,
  SUM(CASE WHEN LandUse IS NULL THEN 1 ELSE 0 END) AS Null_LandUse,
  SUM(CASE WHEN SalePrice IS NULL THEN 1 ELSE 0 END) AS Null_SalePrice,
  SUM(CASE WHEN SaleDate IS NULL THEN 1 ELSE 0 END) AS Null_SaleDate
FROM nashville_housing;

-- How many unique ParcelID, OwnerName, and LandUse entries are there?
SELECT
  COUNT(DISTINCT ParcelID) AS unique_parcelid,
  COUNT(DISTINCT OwnerName) AS unique_ownername,
  COUNT(DISTINCT LandUse) AS unique_landuse
FROM nashville_housing;

-- Are there duplicate rows?
SELECT *
FROM nashville_housing
GROUP BY UniqueID ,ParcelID ,LandUse ,SaleDate ,SalePrice ,LegalReference ,SoldAsVacant ,OwnerName
		 ,Acreage ,TaxDistrict ,LandValue ,BuildingValue ,TotalValue ,YearBuilt ,Bedrooms ,FullBath
		 ,HalfBath ,PropertyStreet ,PropertyCity ,OwnerStreet ,OwnerCity ,OwnerState ,OwnerName_1 ,OwnerName_2
HAVING COUNT(*) > 1;

-- Numeric Columns — Distribution Check

-- What’s the min, max, avg of SalePrice?
select	
	min(SalePrice) ,
	max(SalePrice) ,
    avg(SalePrice) 
from nashville_housing;

-- What’s the same for LandValue, BuildingValue, and TotalValue?
select	
	min(LandValue) , 
    max(LandValue) ,
    avg(LandValue) ,
    
    min(BuildingValue) ,
    max(BuildingValue) ,
    avg(BuildingValue) ,
    
    min(TotalValue) ,
    max(TotalValue) ,
    avg(TotalValue)
from nashville_housing;

-- What’s the correlation between TotalValue and SalePrice?
	/* If correlation ≈ 1.0 → SalePrice and TotalValue move together (highly related).
	If ≈ 0 → No relation (prices vary independently).
	If < 0 → Inverse relationship (rare here). */

SELECT 
    (SUM((SalePrice - avg_saleprice) * (TotalValue - avg_totalvalue)) /
     (SQRT(SUM(POW(SalePrice - avg_saleprice, 2))) * 
      SQRT(SUM(POW(TotalValue - avg_totalvalue, 2))))) AS correlation
FROM (
    SELECT 
        SalePrice,
        TotalValue,
        (SELECT AVG(SalePrice) FROM nashville_housing) AS avg_saleprice,
        (SELECT AVG(TotalValue) FROM nashville_housing) AS avg_totalvalue
    FROM nashville_housing
    WHERE SalePrice IS NOT NULL AND TotalValue IS NOT NULL
) AS t;

-- Which 10 properties have the highest SalePrice and lowest SalePrice?
-- Top 10 properties with highest SalePrice
SELECT *
FROM nashville_housing
ORDER BY SalePrice DESC
LIMIT 10;

-- Bottom 10 properties with lowest SalePrice
SELECT *
FROM nashville_housing
ORDER BY SalePrice ASC
LIMIT 10;

-- What’s the average SalePrice by YearBuilt (to see how age affects price)?
select 
	YearBuilt,
    round(Avg(SalePrice),2) as avg_saleprice
from nashville_housing
group by YearBuilt
order by YearBuilt asc;


-- Categorical Columns — Frequency & Patterns

-- What are the top 10 most common LandUse types?

SELECT 
    LandUse,
    COUNT(*) AS Count_LandUse
FROM nashville_housing
GROUP BY LandUse
ORDER BY Count_LandUse DESC
LIMIT 10;

-- What’s the average SalePrice per LandUse?
SELECT 
    LandUse,
    ROUND(AVG(SalePrice), 2) AS Avg_SalePrice
FROM nashville_housing
GROUP BY LandUse
ORDER BY Avg_SalePrice DESC;

-- What’s the average SalePrice per TaxDistrict?
SELECT 
    TaxDistrict,
    ROUND(AVG(SalePrice), 2) AS Avg_SalePrice
FROM nashville_housing
GROUP BY TaxDistrict
ORDER BY Avg_SalePrice DESC;

-- How often is property sold as “Vacant”?
SELECT 
    SoldAsVacant,
    COUNT(*) AS Count_SoldAsVacant,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM nashville_housing), 2) AS Percentage
FROM nashville_housing
GROUP BY SoldAsVacant;

-- What’s the most common number of Bedrooms and FullBaths?
SELECT 
    Bedrooms,
    COUNT(*) AS Count_Bedrooms
FROM nashville_housing
GROUP BY Bedrooms
ORDER BY Count_Bedrooms DESC
LIMIT 5;

SELECT 
    FullBath,
    COUNT(*) AS Count_FullBath
FROM nashville_housing
GROUP BY FullBath
ORDER BY Count_FullBath DESC
LIMIT 5;

-- Temporal Patterns (Dates)
-- What’s the earliest and latest SaleDate?
select 
	min(SaleDate) as Earliest_saledate ,
    max(SaleDate) as Lastest_saledate
from nashville_housing;

-- How many properties were sold each year (or month)?
select
	year(SaleDate) as SaleYear ,
    count(*) as PropertySold
from nashville_housing
group by year(SaleDate)
order by SaleYear asc;

-- How does average SalePrice change by year?
select
	year(SaleDate) as SaleYear ,
    (round(Avg(SalePrice),2)) - (round(Lag(Avg(SalePrice)),2)) as Avg_PriceChange
from nashville_housing
group by SaleYear
order by SaleYear asc;
    
-- Any unusual sales spikes or drops in a specific period?

-- Outlier Detection

-- Which properties have an extremely high SalePrice (top 1%)?
select
	ParcelID ,
    PropertyStreet ,
    PropertyCity ,
    SalePrice
from nashville_housing
order by SalePrice desc
limit 1;
-- Which properties have a SalePrice much higher/lower than their TotalValue?
select 
	ParcelID ,
    PropertyStreet ,
    PropertyCity ,
    SalePrice ,
	TotalValue
from nashville_housing
group by ParcelID ,PropertyStreet ,PropertyCity ,SalePrice ,TotalValue
having sum(SalePrice) > sum(TotalValue);

select 
	ParcelID ,
    PropertyStreet ,
    PropertyCity ,
    SalePrice ,
	TotalValue
from nashville_housing
group by ParcelID ,PropertyStreet ,PropertyCity ,SalePrice ,TotalValue
having sum(SalePrice) < sum(TotalValue);

-- Are there SalePrice values = 0 or negative?
select
	ParcelID ,
    PropertyStreet ,
    PropertyCity
from nashville_housing
where SalePrice = 0 or null or like '-';
-- Relationships (Cross Analysis)




-- What’s the relationship between Acreage and SalePrice?

-- Which LandUse types tend to have the biggest properties (Acreage)?

-- How does YearBuilt affect TotalValue or BuildingValue?

-- Do older properties sell for less or more?

-- Geographic Insights (Addresses)

-- Which streets or areas (PropertyAddress) have the highest sale prices?

-- Which owners own multiple properties (OwnerName count > 1)?

-- Which area (TaxDistrict) generates the highest total sales?



