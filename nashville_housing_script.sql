use nashvilla_housingdb;

CREATE TABLE nashville_housing (
    UniqueID VARCHAR(50),
    ParcelID VARCHAR(50),
    LandUse VARCHAR(255),
    PropertyAddress VARCHAR(255),
    SaleDate VARCHAR(255),
    SalePrice VARCHAR(255),
    LegalReference VARCHAR(255),
    SoldAsVacant VARCHAR(255),
    OwnerName VARCHAR(255),
    OwnerAddress VARCHAR(255),
    Acreage VARCHAR(255),
    TaxDistrict VARCHAR(255),
    LandValue VARCHAR(255),
    BuildingValue VARCHAR(255),
    TotalValue VARCHAR(255),
    YearBuilt VARCHAR(255),
    Bedrooms VARCHAR(255),
    FullBath VARCHAR(255),
    HalfBath VARCHAR(255)
);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/nashville.csv'
INTO TABLE nashville_housing
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

select * from nashville_housing;

select count(*) from nashville_housing;

-- financial columns
/* SalePrice,
   LandValue ,
   BuildingValue,
   TotalValue */
   
SELECT SalePrice, LandValue, BuildingValue, TotalValue
FROM nashville_housing;

SET SQL_SAFE_UPDATES = 0;

-- finding format problem
SELECT SalePrice, LandValue, BuildingValue, TotalValue
FROM nashville_housing
WHERE SalePrice NOT REGEXP '^[0-9]+$';     -- it is designed to find something other then number

-- SalePrice
select SalePrice
FROM nashville_housing
where SalePrice = '';           -- blank 

select SalePrice
FROM nashville_housing
where SalePrice is null;        -- null

SELECT SalePrice
FROM nashville_housing
WHERE SalePrice NOT REGEXP '^[0-9]+$'; 

SELECT REPLACE(REPLACE(SalePrice, '$', ''), ',', '') AS cleaned_value
FROM nashville_housing
LIMIT 10;

update nashville_housing
set SalePrice = REPLACE(REPLACE(SalePrice, '$', ''), ',', '');

update nashville_housing
set SalePrice = trim(SalePrice);

UPDATE nashville_housing
SET SalePrice = REGEXP_REPLACE(SalePrice, '[^0-9]', '');         -- strong query for gost values

describe nashville_housing;

alter table nashville_housing
modify column SalePrice decimal(10,2);

-- LandValue
select LandValue from nashville_housing;

select LandValue 
from nashville_housing
where LandValue = '';

select LandValue 
from nashville_housing
where LandValue is null;

select LandValue
from nashville_housing
where LandValue not regexp '^[0-9]+$';

update nashville_housing
set LandValue = null
where LandValue = '';

alter table nashville_housing
modify column LandValue decimal(10,2);

describe nashville_housing;
SHOW FULL COLUMNS FROM nashville_housing;

-- BuildingValue
select BuildingValue from nashville_housing;

select BuildingValue
from nashville_housing
where BuildingValue NOT REGEXP '^[0-9]+$';

update nashville_housing
set BuildingValue = null
where BuildingValue ='';

alter table nashville_housing
modify column BuildingValue decimal(10,2);

show columns FROM nashville_housing;

-- TotalValue
select TotalValue from nashville_housing;

select TotalValue 
from nashville_housing
where TotalValue NOT REGEXP '^[0-9]+$';

update nashville_housing
set TotalValue = null
where TotalValue = '';

alter table nashville_housing
modify column TotalValue decimal(10,2);

-- date column
-- SaleDate

select SaleDate from nashville_housing;

-- convert string to date format
select 
	SaleDate ,
    STR_TO_DATE(SaleDate, '%M %e, %Y') AS formatted_date
from nashville_housing;

update nashville_housing
set SaleDate = STR_TO_DATE(SaleDate, '%M %e, %Y');

alter table nashville_housing
modify column SaleDate date;

-- Property Details 
/* Acreage,
   LandUse,
   TaxDistrict,
   YearBuilt */
   
select Acreage, LandUse, TaxDistrict, YearBuilt from nashville_housing;

-- Acreage
select Acreage from nashville_housing;

select Acreage
from nashville_housing
where Acreage NOT REGEXP '^[0-9]+$';

update nashville_housing
set Acreage = trim(Acreage);

update nashville_housing
set Acreage = null
where Acreage = '';

ALTER TABLE nashville_housing
MODIFY COLUMN Acreage DECIMAL(10,2);

-- LandUse
select distinct(LandUse) 
from nashville_housing
order by LandUse asc;

-- Fix Greenbelt variants
UPDATE nashville_housing
SET LandUse = 'GREENBELT/RESIDENTIAL'
WHERE LandUse IN ('GREENBELT/RES', 'GRRENBELT/RES', 'GREENBELT');

-- Fix Vacant Residential Land variants
UPDATE nashville_housing
SET LandUse = 'VACANT RESIDENTIAL LAND'
WHERE LandUse IN ('VACANT RES LAND', 'VACANT RESIENTIAL LAND');

-- Optional spelling fix
UPDATE nashville_housing
SET LandUse = 'RESTAURANT/CAFETERIA'
WHERE LandUse = 'RESTURANT/CAFETERIA';

SELECT DISTINCT LandUse
FROM nashville_housing
ORDER BY LandUse;

-- used ai for checking spelling mistake and correction
UPDATE nashville_housing
SET LandUse = 'METRO OTHER THAN OFFICE, SCHOOL, HOSPITAL, OR PARK'
WHERE LandUse = 'METRO OTHER THAN OFC, SCHOOL,HOSP, OR PARK';

UPDATE nashville_housing
SET LandUse = 'OFFICE BUILDING (ONE OR TWO STORIES)'
WHERE LandUse = 'OFFICE BLDG (ONE OR TWO STORIES)';

UPDATE nashville_housing
SET LandUse = 'RESIDENTIAL CONDO'
WHERE LandUse = 'CONDOMINIUM OFC  OR OTHER COM CONDO';

SELECT DISTINCT LandUse
FROM nashville_housing
ORDER BY LandUse;

-- TaxDistrict
select distinct(TaxDistrict) from nashville_housing;

UPDATE nashville_housing
SET TaxDistrict = TRIM(TaxDistrict);

UPDATE nashville_housing
SET TaxDistrict = NULL
WHERE TaxDistrict = '' OR TaxDistrict IS NULL;

-- YearBuilt
select YearBuilt from nashville_housing;

select YearBuilt 
from nashville_housing
where YearBuilt NOT REGEXP '^[0-9]+$';

UPDATE nashville_housing
SET YearBuilt = null
WHERE YearBuilt = '';

ALTER TABLE nashville_housing
MODIFY COLUMN YearBuilt INT;

-- Clean: set blanks and invalids to NULL
UPDATE nashville_housing
SET YearBuilt = NULL
WHERE YearBuilt = '' OR YearBuilt NOT REGEXP '^[0-9]+$';

SELECT MIN(YearBuilt) AS oldest,
       MAX(YearBuilt) AS newest
FROM nashville_housing;

SHOW FULL COLUMNS FROM nashville_housing;

/*  Bedrooms
	FullBath
	HalfBath  */
select Bedrooms ,FullBath ,HalfBath from nashville_housing;

UPDATE nashville_housing
SET Bedrooms = NULL
WHERE Bedrooms = 0;

UPDATE nashville_housing
SET FullBath = NULL
WHERE FullBath = 0;

UPDATE nashville_housing
SET HalfBath = NULL
WHERE HalfBath = 0;

SELECT Bedrooms, FullBath, HalfBath
FROM nashville_housing
WHERE Bedrooms IS NULL OR FullBath IS NULL OR HalfBath IS NULL
LIMIT 20;

SELECT Bedrooms, FullBath, HalfBath
FROM nashville_housing
WHERE Bedrooms IS NULL OR FullBath IS NULL OR HalfBath IS NULL
LIMIT 20;

ALTER TABLE nashville_housing
MODIFY COLUMN Bedrooms INT,
MODIFY COLUMN FullBath INT,
MODIFY COLUMN HalfBath INT;

-- SoldAsVacant
select  distinct(SoldAsVacant) from nashville_housing;

update nashville_housing
set SoldAsVacant = 'Yes'
where SoldAsVacant = 'Y';

update nashville_housing
set SoldAsVacant = 'No'
where SoldAsVacant = 'N';

describe nashville_housing;

-- LegalReference
select LegalReference from nashville_housing;

UPDATE nashville_housing
SET LegalReference = TRIM(LegalReference);

UPDATE nashville_housing
SET LegalReference = NULL
WHERE LegalReference = '' 
   OR LegalReference IN ('N/A', 'NA', 'UNKNOWN', 'NULL', 'NONE');
   
SELECT LegalReference
FROM nashville_housing
WHERE LegalReference NOT REGEXP '^[0-9]{8}-[0-9]{4,7}$';   -- to check 

UPDATE nashville_housing
SET LegalReference = TRIM(LegalReference);                        -- imp

UPDATE nashville_housing
SET LegalReference = REPLACE(LegalReference, ' ', '')               -- imp
WHERE LegalReference LIKE '% %';

UPDATE nashville_housing
SET LegalReference = NULL
WHERE LegalReference NOT REGEXP '^[0-9]{8}-[0-9]{4,7}$';             -- imp

SELECT LegalReference
FROM nashville_housing
WHERE LegalReference IS NULL
LIMIT 20;

SELECT LegalReference
FROM nashville_housing
WHERE LegalReference REGEXP '^[0-9]{8}-[0-9]{4,7}$'
LIMIT 20;

-- OwnerName
-- OwnerAddress
-- PropertyAddress

-- now there will be lot of data changing so i am creating another table for i don't have to do everything from scrach again
-- table name nashville_housing_raw

create table nashville_housing_raw
like nashville_housing;

INSERT INTO nashville_housing_raw
SELECT *
FROM nashville_housing;

SELECT COUNT(*) AS cleaned_table_count FROM nashville_housing;
SELECT COUNT(*) AS backup_table_count FROM nashville_housing_raw;

-- PropertyAddress

SELECT PropertyAddress
FROM nashville_housing
LIMIT 20;

UPDATE nashville_housing
SET PropertyAddress = TRIM(PropertyAddress);

UPDATE nashville_housing
SET PropertyAddress = NULL
WHERE PropertyAddress = '' OR PropertyAddress IS NULL;

ALTER TABLE nashville_housing
ADD COLUMN PropertyStreet VARCHAR(255),
ADD COLUMN PropertyCity VARCHAR(255);

UPDATE nashville_housing
SET 
    PropertyStreet = SUBSTRING_INDEX(PropertyAddress, ',', 1),
    PropertyCity = TRIM(SUBSTRING_INDEX(PropertyAddress, ',', -1));
    
SELECT PropertyAddress, PropertyStreet, PropertyCity
FROM nashville_housing
LIMIT 20;

ALTER TABLE nashville_housing
DROP COLUMN PropertyAddress;

describe nashville_housing;

-- OwnerAddress
UPDATE nashville_housing
SET OwnerAddress = TRIM(OwnerAddress);

UPDATE nashville_housing
SET OwnerAddress = NULL
WHERE OwnerAddress = '' OR OwnerAddress IS NULL;

ALTER TABLE nashville_housing
ADD COLUMN OwnerStreet VARCHAR(255),
ADD COLUMN OwnerCity VARCHAR(255),
ADD COLUMN OwnerState VARCHAR(255);

UPDATE nashville_housing
SET 
    OwnerStreet = SUBSTRING_INDEX(OwnerAddress, ',', 1),
    OwnerCity = TRIM(SUBSTRING_INDEX(SUBSTRING_INDEX(OwnerAddress, ',', 2), ',', -1)),
    OwnerState = TRIM(SUBSTRING_INDEX(OwnerAddress, ',', -1));

SELECT OwnerAddress, OwnerStreet, OwnerCity, OwnerState
FROM nashville_housing
LIMIT 20;

ALTER TABLE nashville_housing
DROP COLUMN OwnerAddress;

-- OwnerName
UPDATE nashville_housing
SET OwnerName = TRIM(OwnerName);

UPDATE nashville_housing
SET OwnerName = NULL
WHERE OwnerName = '' OR OwnerName IS NULL;

SELECT DISTINCT OwnerName
FROM nashville_housing
LIMIT 20;

ALTER TABLE nashville_housing
ADD COLUMN OwnerName_1 VARCHAR(255),
ADD COLUMN OwnerName_2 VARCHAR(255);

UPDATE nashville_housing
SET 
    OwnerName_1 = TRIM(SUBSTRING_INDEX(OwnerName, '&', 1)),
    OwnerName_2 = TRIM(SUBSTRING_INDEX(OwnerName, '&', -1))
WHERE OwnerName LIKE '%&%';

UPDATE nashville_housing
SET OwnerName = CONCAT(
    UPPER(SUBSTRING(OwnerName, 1, 1)),
    LOWER(SUBSTRING(OwnerName, 2))
);

SELECT OwnerName, OwnerName_1, OwnerName_2
FROM nashville_housing
LIMIT 20;

-- ParcelID
UPDATE nashville_housing
SET ParcelID = TRIM(ParcelID);

UPDATE nashville_housing
SET ParcelID = NULL
WHERE ParcelID = '' OR ParcelID IS NULL;

SELECT ParcelID
FROM nashville_housing
LIMIT 20;

SELECT COUNT(*) AS missing_parcel
FROM nashville_housing
WHERE ParcelID IS NULL;

ALTER TABLE nashville_housing
MODIFY COLUMN ParcelID VARCHAR(50);

-- UniqueID
UPDATE nashville_housing
SET UniqueID = TRIM(UniqueID);

UPDATE nashville_housing
SET UniqueID = NULL
WHERE UniqueID = '' OR UniqueID IS NULL;

SHOW COLUMNS FROM nashville_housing LIKE 'UniqueID';

SELECT UniqueID, COUNT(*) AS dup_count
FROM nashville_housing
GROUP BY UniqueID
HAVING COUNT(*) > 1
ORDER BY dup_count DESC;

SELECT *
FROM nashville_housing
WHERE UniqueID IN (
  SELECT UniqueID
  FROM nashville_housing
  GROUP BY UniqueID
  HAVING COUNT(*) > 1
);

ALTER TABLE nashville_housing
MODIFY COLUMN UniqueID INT PRIMARY KEY;

-------------------------------------------------------------------------------------------------------------
-- Check for NULL UniqueID
SELECT COUNT(*) FROM nashville_housing WHERE UniqueID IS NULL;

-- Check for duplicates
SELECT UniqueID FROM nashville_housing GROUP BY UniqueID HAVING COUNT(*) > 1;

-- Check numeric columns for non-numeric issues
SELECT * FROM nashville_housing
WHERE SalePrice IS NULL OR LandValue IS NULL OR BuildingValue IS NULL;

-- Check if any date failed to convert
SELECT SaleDate FROM nashville_housing WHERE SaleDate IS NULL;
