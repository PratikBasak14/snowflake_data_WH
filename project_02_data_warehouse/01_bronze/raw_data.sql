use role pharma_role;
use database pharma_db;
use schema bronze;

-- table for suppliers
create or replace table suppliers_raw (
    id string,
    name string,
    contact string,
    address string,
    city string,
    region string,
    ingest_date string
);

-- table for shipments
create or replace table shipments_raw (
    ship_id string,
    supp_id string,
    med_name string,
    qty string,
    unit_price string,
    ship_date string,
    status string
);

-------------------------------------------------------------------------------------------------
--Load the data from the stage 'pharma_raw_stage' into the raw tables

-- load suppliers
copy into suppliers_raw
from @pharma_raw_stage/suppliers.csv
on_error = 'continue';

-- load shipments
copy into shipments_raw
from @pharma_raw_stage/shipments.csv
on_error = 'continue';

-- check the data in the raw tables
select * from suppliers_raw;
select * from shipments_raw;

