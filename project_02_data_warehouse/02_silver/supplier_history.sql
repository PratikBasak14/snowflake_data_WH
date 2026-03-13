use role pharma_role;
use database pharma_db;
use schema silver;

create or replace table dim_suppliers_history as
with unique_suppliers as (
    select 
        id::integer as supplier_id,
        lower(name)::string as supplier_name,
        lower(contact)::string as contact_person,
        lower(address)::string as street_address,
        lower(city)::string as city,
        lower(region)::string as state,
        ingest_date::date as start_date,
        row_number() over (partition by id order by ingest_date asc) as rn
    from pharma_db.bronze.suppliers_raw
)
select 
    supplier_id, 
    supplier_name, 
    contact_person,
    street_address, 
    city,          
    state,         
    start_date, 
    null::date as end_date,
    true::boolean as is_current
from unique_suppliers
where rn = 1;

-- verify
select * from dim_suppliers_history;