use schema pharma_db.gold;

create or replace table fact_shipments as
select
    shipment_id,
    supplier_id,
    medicine_name,
    quantity,
    price as unit_price,
    (quantity * price) as total_shipment_cost,
    shipment_date,
    shipment_status
from pharma_db.silver.shipments_clean;