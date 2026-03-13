use role pharma_role;
use database pharma_db;
use schema silver;


-- select * from pharma_db.bronze.suppliers_raw;
-- select * from pharma_db.bronze.shipments_raw;

use schema pharma_db.silver;
create or replace table shipments_clean as
with clean_shipments as (
    select
    ship_id :: string as shipment_id,
    supp_id :: integer as supplier_id,
    med_name :: string as medicine_name,
    coalesce(qty,0) :: integer as quantity,
    coalesce(unit_price,0) :: float as price,
    ship_date :: date as shipment_date,
    lower(status) :: string as shipment_status,
    current_timestamp() as last_updated_timestamp
    
    from pharma_db.bronze.shipments_raw
)
, deduplicated_data as (
    select 
        *,
        row_number() over(partition by shipment_id order by shipment_date desc) as rn
    from clean_shipments
    )
select * from deduplicated_data
where rn = 1;