use schema pharma_db.gold;

-- Using a view cause the data in silver stage is updated frequently and we want to always have the latest data in gold stage without needing to refresh the table.
create or replace view dim_suppliers as
select
    supplier_id,
    supplier_name,
    contact_person,
    street_address,
    city,
    state
from pharma_db.silver.dim_suppliers_history
where is_current = true;

--Test the view
--  select * from pharma_db.gold.dim_suppliers;