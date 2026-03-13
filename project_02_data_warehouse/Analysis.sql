-- This script i am using for sample analysis to find out the suppliers with the highest number of cancelled orders and the associated lost revenue.

use schema pharma_db.gold;

select 
    s.supplier_name,
    s.city,
    count(f.shipment_id) as total_cancelled_orders,
    sum(f.total_shipment_cost) as lost_revenue
from fact_shipments f
join dim_suppliers s 
    on f.supplier_id = s.supplier_id
where f.shipment_status = 'cancelled'
group by s.supplier_name, s.city
order by lost_revenue desc;