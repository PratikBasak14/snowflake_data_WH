use role pharma_role;
use schema pharma_db.silver;


merge into dim_suppliers_history target
using (
    -- step 1: find the 'new' versions from bronze that are not in history table yet
    select 
        id as supplier_id,
        lower(name) as supplier_name,
        lower(contact) as contact_person,
        lower(address) as street_address,
        lower(city) as city,
        lower(region) as state,
        ingest_date::date as start_date
    from pharma_db.bronze.suppliers_raw
) source

on target.supplier_id = source.supplier_id
and target.is_current = true -- comparing against the live record

-- step 2: if the id matches but the address is different, 'close' the old record
when matched and target.street_address <> source.street_address then
    update set 
        target.end_date = source.start_date,
        target.is_current = false

-- step 3: if the id doesn't exist at all, just insert it as a new current record
when not matched then
    insert (supplier_id, supplier_name, contact_person, street_address, city, state, start_date, end_date, is_current)
    values (source.supplier_id, source.supplier_name, source.contact_person, source.street_address, source.city, source.state, source.start_date, null, true);
-- step 4: we need a second 'insert' for the changed records. 
-- in a basic snowflake merge, we can't update AND insert the same row in one go. so, we run a insert for any missing 'current' versions.
insert into dim_suppliers_history
select 
    s.id, lower(s.name), lower(s.contact), lower(s.address), lower(s.city), lower(s.region), s.ingest_date, null, true
from pharma_db.bronze.suppliers_raw s
where not exists (
    select 1 from dim_suppliers_history h 
    where h.supplier_id = s.id 
    and h.is_current = true
    and h.street_address = lower(s.address)
);



select supplier_id, street_address, start_date, end_date, is_current
from dim_suppliers_history
where supplier_id = 101
order by start_date asc;

-- uding the below delete statement to clean up the 'bad' record that was inserted in the previous step.
delete from pharma_db.silver.dim_suppliers_history
where supplier_id = 101 
and street_address = '123 pill lane' 
and is_current = true;


select * from dim_suppliers_history where supplier_id = 101;