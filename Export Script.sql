SELECT * FROM nashvilla_housingdb.nashville_housing;
use nashvilla_housingdb;

(
  SELECT
    'UniqueID','ParcelID','LandUse','SaleDate','SalePrice','LegalReference',
    'SoldAsVacant','OwnerName','Acreage','TaxDistrict','LandValue',
    'BuildingValue','TotalValue','YearBuilt','Bedrooms','FullBath','HalfBath',
    'PropertyStreet','PropertyCity','OwnerStreet','OwnerCity','OwnerState',
    'OwnerName_1','OwnerName_2'
)
UNION ALL
(
  SELECT
    COALESCE(UniqueID,''),
    COALESCE(ParcelID,''),
    COALESCE(LandUse,''),
    COALESCE(SaleDate,''),
    COALESCE(SalePrice,''),
    COALESCE(LegalReference,''),
    COALESCE(SoldAsVacant,''),
    COALESCE(REPLACE(REPLACE(OwnerName,'\r',' '),'\n',' '),''),
    COALESCE(Acreage,''),
    COALESCE(TaxDistrict,''),
    COALESCE(LandValue,''),
    COALESCE(BuildingValue,''),
    COALESCE(TotalValue,''),
    COALESCE(YearBuilt,''),
    COALESCE(Bedrooms,''),
    COALESCE(FullBath,''),
    COALESCE(HalfBath,''),
    COALESCE(REPLACE(REPLACE(PropertyStreet,'\r',' '),'\n',' '),''),
    COALESCE(REPLACE(REPLACE(PropertyCity,'\r',' '),'\n',' '),''),
    COALESCE(REPLACE(REPLACE(OwnerStreet,'\r',' '),'\n',' '),''),
    COALESCE(REPLACE(REPLACE(OwnerCity,'\r',' '),'\n',' '),''),
    COALESCE(REPLACE(REPLACE(OwnerState,'\r',' '),'\n',' '),''),
    COALESCE(REPLACE(REPLACE(OwnerName_1,'\r',' '),'\n',' '),''),
    COALESCE(REPLACE(REPLACE(OwnerName_2,'\r',' '),'\n',' '),'')
  FROM nashville_housing
)
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/nashville_housing_clean.csv'
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n';