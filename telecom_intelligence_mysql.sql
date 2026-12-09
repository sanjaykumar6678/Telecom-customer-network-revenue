-- Telecom customer, network & revenue intelligence
-- Database Setup

create database Telecom_Intelligence;

use Telecom_Intelligence;

create table recharge_transactions (
    recharge_id varchar(50),
    customer_id varchar(50),
    recharge_date varchar(50),
    recharge_amount varchar(50),
    recharge_type varchar(50),
    payment_mode varchar(50),
    recharge_status varchar(50),
    transaction_reference varchar(50)
);

create table voice_call_records (
    call_id varchar(50),
    customer_id varchar(50),
    call_date varchar(50),
    call_type varchar(50),
    call_duration_seconds varchar(50),
    call_cost varchar(50),
    network_type varchar(50),
    tower_id varchar(50),
    call_status varchar(50)
);

create table data_usage_records (
    usage_id varchar(50),
    customer_id varchar(50),
    usage_date varchar(50),
    data_used_mb varchar(50),
    download_speed_mbps varchar(50),
    upload_speed_mbps varchar(50),
    network_type varchar(50),
    tower_id varchar(50),
    session_duration varchar(50),
    usage_status varchar(50)
);

create table sms_transactions (
    sms_id varchar(50),
    customer_id varchar(50),
    sms_date varchar(50),
    sms_type varchar(50),
    sms_cost varchar(50),
    sms_status varchar(50)
);

create table billing_transactions (
    bill_id varchar(50),
    customer_id varchar(50),
    billing_date varchar(50),
    due_date varchar(50),
    bill_amount varchar(50),
    tax_amount varchar(50),
    discount_amount varchar(50),
    total_bill_amount varchar(50),
    outstanding_amount varchar(50),
    billing_status varchar(50)
);

create table payment_transactions (
    payment_id varchar(50),
    customer_id varchar(50),
    bill_id varchar(50),
    payment_date varchar(50),
    payment_amount varchar(50),
    payment_mode varchar(50),
    payment_status varchar(50),
    transaction_reference varchar(50)
);

create table network_performance_logs (
    performance_id varchar(50),
    tower_id varchar(50),
    log_date varchar(50),
    network_type varchar(50),
    download_speed varchar(50),
    upload_speed varchar(50),
    latency varchar(50),
    packet_loss varchar(50),
    network_availability varchar(50),
    congestion_level varchar(50)
);

create table customer_complaints (
    complaint_id varchar(50),
    customer_id varchar(50),
    complaint_date varchar(50),
    complaint_category varchar(50),
    complaint_description varchar(100),
    priority varchar(50),
    complaint_status varchar(50),
    resolution_date varchar(50),
    resolution_team varchar(50)
);

create table service_requests (
    request_id varchar(50),
    customer_id varchar(50),
    request_date varchar(50),
    request_category varchar(50),
    request_status varchar(50),
    assigned_team varchar(50),
    completion_date varchar(50)
);

create table customer_master (
    customer_id varchar(50),
    customer_name varchar(50),
    customer_type varchar(50),
    gender varchar(50),
    acquisition_date varchar(50),
    region_id varchar(50),
    state varchar(50),
    city varchar(50),
    customer_segment varchar(50),
    acquisition_channel varchar(50),
    customer_status varchar(50),
    preferred_service_type varchar(50)
);

create table subscription_details (
    subscription_id varchar(50),
    customer_id varchar(50),
    plan_id varchar(50),
    activation_date varchar(50),
    expiry_date varchar(50),
    subscription_status varchar(50),
    subscription_type varchar(50),
    plan_monthly_price varchar(50),
    activation_channel varchar(50),
    renewal_type varchar(50)
);

create table network_tower_master (
    tower_id varchar(50),
    tower_name varchar(50),
    region_id varchar(50),
    state varchar(50),
    city varchar(50),
    supported_network_type varchar(50),
    tower_category varchar(50),
    latitude varchar(50),
    longitude varchar(50),
    tower_status varchar(50)
);

create table telecom_plans (
    plan_id varchar(50),
    plan_name varchar(50),
    plan_type varchar(50),
    monthly_price varchar(50),
    validity_days varchar(50),
    data_benefit_gb varchar(50),
    voice_benefit_minutes varchar(50),
    sms_benefit varchar(50),
    roaming_included varchar(50),
    plan_status varchar(50)
);

create table geographic_region_master (
    region_id varchar(50),
    region_name varchar(50),
    telecom_circle varchar(50),
    state varchar(50),
    city varchar(50),
    zone varchar(50),
    region_manager varchar(50),
    region_status varchar(50)
);

create table date_dimension (
    date varchar(50),
    date_key varchar(50),
    year varchar(50),
    quarter_number varchar(50),
    quarter varchar(50),
    month_number varchar(50),
    month_name varchar(50),
    month_short varchar(50),
    week_number varchar(50),
    day_of_month varchar(50),
    day_name varchar(50),
    day_short varchar(50),
    day_type varchar(50),
    `year_month` varchar(50),
    year_quarter varchar(50)
);


-- CSV import queries

use telecom_intelligence;

-- 1. recharge transactions
load data infile 'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/02_Telecom_Usage_Transactions(Recharge_Transactions).csv'
into table recharge_transactions
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from recharge_transactions;


-- 2. voice call records
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/02_Telecom_Usage_Transactions(Voice_Call_Records).csv'
into table voice_call_records
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from voice_call_records;


-- 3. data usage records
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/02_Telecom_Usage_Transactions(Data_Usage_Records).csv'
into table data_usage_records
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from data_usage_records;


-- 4. sms transactions
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/02_Telecom_Usage_Transactions(SMS_Transactions).csv'
into table sms_transactions
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from sms_transactions;


-- 5. billing transactions
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/03_Telecom_Revenue_Billing(Billing_Transactions).csv'
into table billing_transactions
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from billing_transactions;


-- 6. payment transactions
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/03_Telecom_Revenue_Billing(Payment_Transactions).csv'
into table payment_transactions
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from payment_transactions;


-- 7. network performance logs
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/04_Telecom_Network_Customer_Operations(Network_Performance_Logs).csv'
into table network_performance_logs
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from network_performance_logs;


-- 8. customer complaints
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/04_Telecom_Network_Customer_Operations(Customer_Complaints).csv'
into table customer_complaints
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from customer_complaints;


-- 9. service requests
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/04_Telecom_Network_Customer_Operations(Service_Requests).csv'
into table service_requests
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from service_requests;


-- 10. customer master
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/01_Telecom_Master_Data(Customer_Master).csv'
into table customer_master
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from customer_master;


-- 11. subscription details
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/01_Telecom_Master_Data(Subscription_Details).csv'
into table subscription_details
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from subscription_details;


-- 12. network tower master
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/01_Telecom_Master_Data(Network_Tower_Master).csv'
into table network_tower_master
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from network_tower_master;


-- 13. telecom plans
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/01_Telecom_Master_Data(Telecom_Plans).csv'
into table telecom_plans
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from telecom_plans;


-- 14. geographic region master
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/01_Telecom_Master_Data(Geographic_Region_Master).csv'
into table geographic_region_master
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from geographic_region_master;


-- 15. date dimension
load data infile
'C:/ProgramData/MySQL/MySQL Server 9.7/Uploads/01_Telecom_Master_Data(Date_Dimension).csv'
into table date_dimension
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows;

select count(*) from date_dimension;

show tables;


-- tables count check

select 'recharge_transactions' as table_name, count(*) as total_records from recharge_transactions
union all
select 'voice_call_records', count(*) from voice_call_records
union all
select 'data_usage_records', count(*) from data_usage_records
union all
select 'sms_transactions', count(*) from sms_transactions
union all
select 'billing_transactions', count(*) from billing_transactions
union all
select 'payment_transactions', count(*) from payment_transactions
union all
select 'network_performance_logs', count(*) from network_performance_logs
union all
select 'customer_complaints', count(*) from customer_complaints
union all
select 'service_requests', count(*) from service_requests
union all
select 'customer_master', count(*) from customer_master
union all
select 'subscription_details', count(*) from subscription_details
union all
select 'network_tower_master', count(*) from network_tower_master
union all
select 'telecom_plans', count(*) from telecom_plans
union all
select 'geographic_region_master', count(*) from geographic_region_master
union all
select 'date_dimension', count(*) from date_dimension;

-- checking for duplicate values
-- customer
select customer_id, count(*) as duplicate_count
from customer_master group by customer_id having count(*) > 1;

-- subscription_details

select subscription_id, count(*) as duplicate_count
from subscription_details group by subscription_id having count(*) > 1;

-- recharge_transactions

select recharge_id, count(*) as duplicate_count
from recharge_transactions group by recharge_id having count(*) > 1;

-- voice_call_records

select call_id, count(*) as duplicate_count
from voice_call_records group by call_id having count(*) > 1;

-- data_usage_records

select usage_id, count(*) as duplicate_count
from data_usage_records group by usage_id having count(*) > 1;

-- sms_transactions

select sms_id, count(*) as duplicate_count
from sms_transactions group by sms_id having count(*) > 1;

-- billing_transactions

select bill_id, count(*) as duplicate_count
from billing_transactions group by bill_id having count(*) > 1;

-- payment_transactions

select payment_id, count(*) as duplicate_count
from payment_transactions group by payment_id having count(*) > 1;

-- network_tower_master

select tower_id, count(*) as duplicate_count
from network_tower_master group by tower_id having count(*) > 1;

-- network_performance_logs

select performance_id, count(*) as duplicate_count
from network_performance_logs group by performance_id having count(*) > 1;

-- service_requests

select request_id, count(*) as duplicate_count
from service_requests group by request_id having count(*) > 1;

-- telecom_plans

select plan_id, count(*) as duplicate_count
from telecom_plans group by plan_id having count(*) > 1;

-- geographic_region_master

select region_id, count(*) as duplicate_count
from geographic_region_master group by region_id having count(*) > 1;

-- date_dimension

select `date`, count(*) as duplicate_count
from date_dimension group by `date` having count(*) > 1;

-- Invalid Recharge Amounts

select recharge_id, customer_id, recharge_amount from recharge_transactions
where recharge_amount is null
   or trim(recharge_amount) = ''
   or trim(recharge_amount) not regexp '^[0-9]+(\\.[0-9]+)?$'
   or cast(recharge_amount as decimal(12,2)) <= 0;
   
-- Count of Invalid Recharge Amounts

select count(*) as invalid_recharge_count from recharge_transactions
where recharge_amount is null
   or trim(recharge_amount) = ''
   or trim(recharge_amount) not regexp '^[0-9]+(\\.[0-9]+)?$'
   or cast(recharge_amount as decimal(12,2)) <= 0;
   
-- Valid vs Invalid Recharge Amounts

select case
  when recharge_amount is null
	or trim(recharge_amount) = ''
	or trim(recharge_amount) not regexp '^[0-9]+(\\.[0-9]+)?$'
	or cast(recharge_amount as decimal(12,2)) <= 0 then 'invalid'
else 'valid'
    end as amount_status, count(*) as total_records from recharge_transactions
group by amount_status;

-- Recharge records dated in the future

select recharge_id, customer_id, recharge_date,
recharge_amount, recharge_status from recharge_transactions
where str_to_date(recharge_date, '%Y-%m-%d') > curdate();

-- Count Future Recharge Records

select count(*) as future_recharge_count from recharge_transactions
where str_to_date(recharge_date, '%Y-%m-%d') > curdate();

-- Future Recharge Records by Date

select recharge_date, count(*) as total_records
from recharge_transactions
where str_to_date(recharge_date, '%Y-%m-%d') > curdate()
group by recharge_date order by recharge_date;

-- Invalid Subscription Records

select subscription_id, customer_id, plan_id,
activation_date, expiry_date, subscription_status from subscription_details
where str_to_date(activation_date, '%Y-%m-%d') is not null
  and str_to_date(expiry_date, '%Y-%m-%d') is not null
  and str_to_date(expiry_date, '%Y-%m-%d')
      < str_to_date(activation_date, '%Y-%m-%d');
      
-- Count Invalid Subscription Records

select count(*) as invalid_expiry_count from subscription_details
where str_to_date(activation_date, '%Y-%m-%d') is not null
  and str_to_date(expiry_date, '%Y-%m-%d') is not null
  and str_to_date(expiry_date, '%Y-%m-%d')
      < str_to_date(activation_date, '%Y-%m-%d');      
      
-- Invalid Records by Subscription Status

select subscription_status, count(*) as invalid_records from subscription_details
where str_to_date(activation_date, '%Y-%m-%d') is not null
  and str_to_date(expiry_date, '%Y-%m-%d') is not null
  and str_to_date(expiry_date, '%Y-%m-%d')
      < str_to_date(activation_date, '%Y-%m-%d')
group by subscription_status;

-- subscriptions referencing unknown customers

select
    s.*
from subscription_details as s
left join customer_master as c
    on trim(s.customer_id) = trim(c.customer_id)
where c.customer_id is null;

-- subscriptions referencing unknown plans

select
    s.*
from subscription_details as s
left join telecom_plans as p
    on trim(s.plan_id) = trim(p.plan_id)
where p.plan_id is null;

-- customers referencing unknown regions

select
    c.*
from customer_master as c
left join geographic_region_master as g
    on trim(c.region_id) = trim(g.region_id)
where g.region_id is null;


-- network towers referencing unknown regions

select
    t.*
from network_tower_master as t
left join geographic_region_master as g
    on trim(t.region_id) = trim(g.region_id)
where g.region_id is null;

-- network logs referencing unknown towers

select
    n.*
from network_performance_logs as n
left join network_tower_master as t
    on trim(n.tower_id) = trim(t.tower_id)
where t.tower_id is null;

-- payments referencing unknown bills

select
    p.*
from payment_transactions as p
left join billing_transactions as b
    on trim(p.bill_id) = trim(b.bill_id)
where p.bill_id is not null
  and trim(p.bill_id) <> ''
  and b.bill_id is null;
  
  -- Primary Key and Index Validation
  -- add primary keys
  
alter table customer_master add primary key (customer_id);

alter table subscription_details add primary key (subscription_id);

alter table telecom_plans add primary key (plan_id);

alter table geographic_region_master add primary key (region_id);

alter table network_tower_master add primary key (tower_id);

alter table recharge_transactions add primary key (recharge_id);

alter table voice_call_records add primary key (call_id);

alter table data_usage_records add primary key (usage_id);

alter table sms_transactions add primary key (sms_id);

alter table billing_transactions add primary key (bill_id);

alter table payment_transactions add primary key (payment_id);

alter table customer_complaints add primary key (complaint_id);

alter table service_requests add primary key (request_id);

alter table network_performance_logs add primary key (performance_id);

alter table date_dimension add primary key (date_key);

-- add foreign key constraints

alter table subscription_details add constraint fk_subscription_customer
foreign key (customer_id) references customer_master (customer_id);

alter table subscription_details add constraint fk_subscription_plan
foreign key (plan_id) references telecom_plans (plan_id);

alter table customer_master add constraint fk_customer_region
foreign key (region_id) references geographic_region_master (region_id);

alter table network_tower_master add constraint fk_tower_region
foreign key (region_id) references geographic_region_master (region_id);

alter table network_performance_logs add constraint fk_performance_tower 
foreign key (tower_id) references network_tower_master (tower_id);

alter table payment_transactions add constraint fk_payment_bill
foreign key (bill_id) references billing_transactions (bill_id);


-- Telecom Business Analysis Queries

select count(*) as customer_rows, count(distinct customer_id) as unique_customers
from customer_master;

-- active vs inactive customers

select customer_status, count(distinct customer_id) as customer_count
from customer_master group by customer_status;

-- new customers by month

select
    date_format(str_to_date(acquisition_date, '%Y-%m-%d'), '%Y-%m') as acquisition_month,
    count(distinct customer_id) as new_customers from customer_master
where str_to_date(acquisition_date, '%Y-%m-%d') is not null
group by acquisition_month
order by acquisition_month;

-- new customers by region

select g.region_name, count(distinct c.customer_id) as new_customers
from customer_master as c
left join geographic_region_master as g
    on c.region_id = g.region_id
group by g.region_name
order by new_customers desc;

-- prepaid vs postpaid customers

select subscription_type, count(distinct customer_id) as customer_count
from subscription_details group by subscription_type;

-- customers by plan

select
    p.plan_name,
    p.plan_type,
    count(distinct s.customer_id) as customer_count
from subscription_details as s
join telecom_plans as p
    on s.plan_id = p.plan_id
group by p.plan_id, p.plan_name, p.plan_type
order by customer_count desc;

-- monthly successful recharge revenue

select
    date_format(str_to_date(recharge_date, '%Y-%m-%d'), '%Y-%m') as revenue_month,
    sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2))) as total_revenue
from recharge_transactions
where recharge_status = 'successful'
  and str_to_date(recharge_date, '%Y-%m-%d') is not null
group by revenue_month
order by revenue_month;

-- top 10 customers by successful recharge revenue

select
    customer_id,
    sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2))) as total_recharge_revenue
from recharge_transactions
where recharge_status = 'successful'
group by customer_id
order by total_recharge_revenue desc
limit 10;

-- recharge revenue by region

select
    g.region_name,
    sum(cast(nullif(trim(r.recharge_amount), '') as decimal(18,2))) as total_recharge_revenue
from recharge_transactions as r
join customer_master as c
    on r.customer_id = c.customer_id
left join geographic_region_master as g
    on c.region_id = g.region_id
where r.recharge_status = 'successful'
group by g.region_name
order by total_recharge_revenue desc;

-- average revenue per active customer

select
    sum(cast(nullif(trim(r.recharge_amount), '') as decimal(18,2)))
    / nullif(count(distinct c.customer_id), 0) as arpu
from recharge_transactions as r
join customer_master as c
    on r.customer_id = c.customer_id
where r.recharge_status = 'successful'
  and c.customer_status = 'active';
  
-- monthly data usage

select
    date_format(str_to_date(usage_date, '%Y-%m-%d'), '%Y-%m') as usage_month,
    sum(cast(nullif(trim(data_used_mb), '') as decimal(18,2))) as total_data_used_mb
from data_usage_records
where str_to_date(usage_date, '%Y-%m-%d') is not null
group by usage_month
order by usage_month;

-- average data usage per customer

select
    sum(cast(nullif(trim(data_used_mb), '') as decimal(18,2)))
    / nullif(count(distinct customer_id), 0) as average_data_used_mb_per_customer
from data_usage_records;

-- total voice minutes

select
    sum(cast(nullif(trim(call_duration_seconds), '') as decimal(18,2))) / 60
    as total_voice_minutes
from voice_call_records;

-- average call duration

select
    avg(cast(nullif(trim(call_duration_seconds), '') as decimal(18,2)))
    as average_call_duration_seconds
from voice_call_records;

-- sms transactions by status

select
    sms_status,
    count(*) as transaction_count,
    sum(cast(nullif(trim(sms_cost), '') as decimal(18,2))) as total_sms_cost
from sms_transactions
group by sms_status
order by transaction_count desc;

-- failed and reversed recharge transactions

select
    recharge_status,
    count(*) as transaction_count,
    sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2))) as total_amount
from recharge_transactions
where lower(trim(recharge_status)) in ('failed', 'reversed')
group by recharge_status;

-- outstanding bills by status

select
    billing_status,
    count(*) as bill_count,
    sum(cast(nullif(trim(outstanding_amount), '') as decimal(18,2))) as total_outstanding_amount
from billing_transactions
group by billing_status
order by total_outstanding_amount desc;

-- overdue bills 

select
    bill_id,
    customer_id,
    due_date,
    billing_status,
    cast(nullif(trim(outstanding_amount), '') as decimal(18,2)) as outstanding_amount
from billing_transactions
where str_to_date(due_date, '%Y-%m-%d') < curdate()
  and cast(nullif(trim(outstanding_amount), '') as decimal(18,2)) > 0;
  
  
-- payments by status

select
    payment_status,
    count(*) as payment_count,
    sum(cast(nullif(trim(payment_amount), '') as decimal(18,2))) as total_payment_amount
from payment_transactions
group by payment_status;

-- compare bill amount with recorded payments

select
    b.bill_id,
    b.customer_id,
    cast(nullif(trim(b.total_bill_amount), '') as decimal(18,2)) as total_bill_amount,
    coalesce(p.total_paid, 0) as total_recorded_payments,
    cast(nullif(trim(b.total_bill_amount), '') as decimal(18,2))
        - coalesce(p.total_paid, 0) as difference
from billing_transactions as b
left join (
    select
        bill_id,
        sum(cast(nullif(trim(payment_amount), '') as decimal(18,2))) as total_paid
    from payment_transactions
    where payment_status = 'successful'
    group by bill_id
) as p
    on b.bill_id = p.bill_id;
    
-- customers with declining monthly recharge frequency

with monthly_customer_recharges as (
    select
        customer_id,
        date_format(str_to_date(recharge_date, '%Y-%m-%d'), '%Y-%m') as recharge_month,
        count(*) as recharge_count
    from recharge_transactions
    where recharge_status = 'successful'
      and str_to_date(recharge_date, '%Y-%m-%d') is not null
    group by customer_id, recharge_month
),
recharge_comparison as (
    select
        customer_id,
        recharge_month,
        recharge_count,
        lag(recharge_count) over (
            partition by customer_id
            order by recharge_month
        ) as previous_month_count
    from monthly_customer_recharges
)
select *
from recharge_comparison
where previous_month_count is not null
  and recharge_count < previous_month_count
order by customer_id, recharge_month;

-- customers inactive for 30, 60 or 90 days

with last_recharge as (
    select
        customer_id,
        max(str_to_date(recharge_date, '%Y-%m-%d')) as last_recharge_date
    from recharge_transactions
    where recharge_status = 'successful'
      and str_to_date(recharge_date, '%Y-%m-%d') is not null
    group by customer_id
)
select
    c.customer_id,
    c.customer_status,
    l.last_recharge_date,
    datediff(curdate(), l.last_recharge_date) as days_since_recharge,
    case
        when datediff(curdate(), l.last_recharge_date) >= 90 then '90+ days'
        when datediff(curdate(), l.last_recharge_date) >= 60 then '60-89 days'
        when datediff(curdate(), l.last_recharge_date) >= 30 then '30-59 days'
        else 'recently active'
    end as recharge_inactivity_band
from customer_master as c
left join last_recharge as l
    on c.customer_id = l.customer_id
order by days_since_recharge desc;

-- plan prices and benefits

select plan_id, plan_name, plan_type,
    cast(nullif(trim(monthly_price), '') as decimal(18,2)) as monthly_price,
    cast(nullif(trim(data_benefit_gb), '') as decimal(18,2)) as data_benefit_gb,
    cast(nullif(trim(voice_benefit_minutes), '') as decimal(18,2)) as voice_benefit_minutes,
    plan_status
from telecom_plans
order by monthly_price desc;

-- network performance by tower

select tower_id, network_type,
    avg(cast(nullif(trim(download_speed), '') as decimal(18,2))) as average_download_speed,
    avg(cast(nullif(trim(upload_speed), '') as decimal(18,2))) as average_upload_speed,
    avg(cast(nullif(trim(latency), '') as decimal(18,2))) as average_latency
from network_performance_logs
group by tower_id, network_type
order by average_download_speed asc;

-- towers with the highest congestion

select tower_id, congestion_level, count(*) as log_count
from network_performance_logs
group by tower_id, congestion_level
order by log_count desc;

-- regional network availability

select
    g.region_name,
    avg(cast(nullif(trim(n.network_availability), '') as decimal(18,2))) as average_availability
from network_performance_logs as n
join network_tower_master as t
    on n.tower_id = t.tower_id
left join geographic_region_master as g
    on t.region_id = g.region_id
group by g.region_name
order by average_availability desc;

-- complaint volume by category and priority

select
    complaint_category,
    priority,
    count(*) as complaint_count
from customer_complaints
group by complaint_category, priority
order by complaint_count desc;

-- average complaint resolution time

select
    resolution_team,
    avg(timestampdiff(
        hour,
        str_to_date(complaint_date, '%Y-%m-%d'),
        str_to_date(resolution_date, '%Y-%m-%d')
    )) as average_resolution_hours
from customer_complaints
where str_to_date(complaint_date, '%Y-%m-%d') is not null
  and str_to_date(resolution_date, '%Y-%m-%d') is not null
  and str_to_date(resolution_date, '%Y-%m-%d')
      >= str_to_date(complaint_date, '%Y-%m-%d')
group by resolution_team
order by average_resolution_hours desc;

-- service request status summary

select
    request_category,
    request_status,
    count(*) as request_count
from service_requests
group by request_category, request_status
order by request_count desc;

-- Advanced SQL Queries
-- top customers by data usage using dense_rank

with customer_usage as (
    select
        customer_id,
        sum(cast(nullif(trim(data_used_mb), '') as decimal(18,2))) as total_data_mb
    from data_usage_records
    group by customer_id
)
select
    customer_id,
    total_data_mb,
    dense_rank() over (order by total_data_mb desc) as usage_rank
from customer_usage
order by usage_rank
limit 20;

-- monthly recharge revenue with previous month comparison

with monthly_revenue as (
    select
        date_format(str_to_date(recharge_date, '%Y-%m-%d'), '%Y-%m-01') as revenue_month,
        sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2))) as revenue
    from recharge_transactions
    where recharge_status = 'successful'
    group by date_format(str_to_date(recharge_date, '%Y-%m-%d'), '%Y-%m-01')
)
select
    revenue_month,
    revenue,
    lag(revenue) over (order by revenue_month) as previous_month_revenue,
    revenue - lag(revenue) over (order by revenue_month) as revenue_change
from monthly_revenue
order by revenue_month;

-- running total of successful recharge revenue

with monthly_revenue as (
    select
        date_format(str_to_date(recharge_date, '%Y-%m-%d'), '%Y-%m-01') as revenue_month,
        sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2))) as revenue
    from recharge_transactions
    where recharge_status = 'successful'
    group by date_format(str_to_date(recharge_date, '%Y-%m-%d'), '%Y-%m-01')
)
select
    revenue_month,
    revenue,
    sum(revenue) over (
        order by revenue_month
        rows between unbounded preceding and current row
    ) as running_revenue
from monthly_revenue
order by revenue_month;

-- rank regions by recharge revenue

with region_revenue as (
    select
        g.region_name,
        sum(cast(nullif(trim(r.recharge_amount), '') as decimal(18,2))) as revenue
    from recharge_transactions as r
    join customer_master as c
        on r.customer_id = c.customer_id
    left join geographic_region_master as g
        on c.region_id = g.region_id
    where r.recharge_status = 'successful'
    group by g.region_name
)
select
    region_name,
    revenue,
    rank() over (order by revenue desc) as revenue_rank
from region_revenue;

-- categorize customers by monthly plan price using ntile

with customer_price as (
    select
        customer_id,
        max(cast(nullif(trim(plan_monthly_price), '') as decimal(18,2))) as monthly_plan_price
    from subscription_details
    group by customer_id
)
select
    customer_id,
    monthly_plan_price,
    ntile(4) over (order by monthly_plan_price) as price_quartile
from customer_price;

-- conditional aggregation of recharge statuses

select
    customer_id,
    count(*) as total_recharges,
    sum(case when recharge_status = 'successful' then 1 else 0 end) as successful_recharges,
    sum(case when recharge_status = 'failed' then 1 else 0 end) as failed_recharges,
    sum(case when recharge_status = 'reversed' then 1 else 0 end) as reversed_recharges
from recharge_transactions
group by customer_id;

-- customers with repeated complaints

select
    customer_id,
    count(*) as complaint_count
from customer_complaints
group by customer_id
having count(*) > 1
order by complaint_count desc;

-- self join – customers in the same region

select
    c1.customer_id as customer1,
    c2.customer_id as customer2,
    c1.region_id
from customer_master as c1
join customer_master as c2
    on c1.region_id = c2.region_id
   and c1.customer_id < c2.customer_id
limit 100;

-- multi-table customer, subscription and plan analysis

select
    c.customer_id,
    c.customer_type,
    c.customer_segment,
    s.subscription_type,
    p.plan_name,
    s.subscription_status
from customer_master as c
left join subscription_details as s
    on c.customer_id = s.customer_id
left join telecom_plans as p
    on s.plan_id = p.plan_id
limit 100;

-- correlated subquery – customers spending above average

select
    r.customer_id,
    sum(cast(nullif(trim(r.recharge_amount), '') as decimal(18,2))) as total_recharge_revenue
from recharge_transactions as r
where r.recharge_status = 'successful'
group by r.customer_id
having sum(cast(nullif(trim(r.recharge_amount), '') as decimal(18,2))) > (
    select avg(customer_revenue)
    from (
        select
            sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2))) as customer_revenue
        from recharge_transactions
        where recharge_status = 'successful'
        group by customer_id
    ) as revenue_per_customer
)
order by total_recharge_revenue desc;

-- rolling three-month recharge revenue average

with monthly_revenue as (
    select
        date_format(str_to_date(recharge_date, '%Y-%m-%d'), '%Y-%m-01') as revenue_month,
        sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2))) as revenue
    from recharge_transactions
    where recharge_status = 'successful'
    group by date_format(str_to_date(recharge_date, '%Y-%m-%d'), '%Y-%m-01')
)
select
    revenue_month,
    revenue,
    avg(revenue) over (
        order by revenue_month
        rows between 2 preceding and current row
    ) as rolling_3_month_average
from monthly_revenue
order by revenue_month;

-- Create Views
-- view 1 – customer and regional details

create view vw_customer_region as
select
    c.customer_id,
    c.customer_type,
    c.customer_segment,
    c.customer_status,
    c.region_id,
    g.region_name,
    g.telecom_circle,
    g.state
from customer_master as c
left join geographic_region_master as g
    on c.region_id = g.region_id;
    
-- view 2 – monthly recharge revenue

create view vw_monthly_recharge_revenue as
select
    date_format(str_to_date(recharge_date, '%Y-%m-%d'), '%Y-%m') as revenue_month,
    sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2))) as total_revenue,
    count(*) as successful_recharge_count
from recharge_transactions
where recharge_status = 'successful'
group by date_format(str_to_date(recharge_date, '%Y-%m-%d'), '%Y-%m');

-- view 3 – billing and outstanding amount

create view vw_billing_summary as
select
    billing_status,
    count(*) as bill_count,
    sum(cast(nullif(trim(total_bill_amount), '') as decimal(18,2))) as total_billed_amount,
    sum(cast(nullif(trim(outstanding_amount), '') as decimal(18,2))) as total_outstanding_amount
from billing_transactions
group by billing_status;


-- view 4 – network performance by tower

create or replace view vw_network_tower_performance as
select
    t.tower_id,
    t.tower_name,
    t.region_id,
    t.city,
    n.network_type,
    avg(cast(nullif(trim(n.download_speed), '') as decimal(18,2))) as average_download_speed,
    avg(cast(nullif(trim(n.upload_speed), '') as decimal(18,2))) as average_upload_speed,
    avg(cast(nullif(trim(n.latency), '') as decimal(18,2))) as average_latency
from network_tower_master as t
left join network_performance_logs as n
    on t.tower_id = n.tower_id
group by t.tower_id, t.tower_name, t.region_id, t.city, n.network_type;

-- view 5 – complaint resolution summary

create or replace view vw_complaint_summary as
select
    complaint_category,
    complaint_status,
    resolution_team,
    count(*) as complaint_count,
    avg(
        case
            when str_to_date(complaint_date, '%Y-%m-%d') is not null
             and str_to_date(resolution_date, '%Y-%m-%d') is not null
             and str_to_date(resolution_date, '%Y-%m-%d')
                 >= str_to_date(complaint_date, '%Y-%m-%d')
            then timestampdiff(
                hour,
                str_to_date(complaint_date, '%Y-%m-%d'),
                str_to_date(resolution_date, '%Y-%m-%d')
            )
        end
    ) as average_resolution_hours
from customer_complaints
group by complaint_category, complaint_status, resolution_team;


select * from vw_customer_region limit 10;
select * from vw_monthly_recharge_revenue;
select * from vw_billing_summary;
select * from vw_network_tower_performance limit 10;
select * from vw_complaint_summary;


-- Stored Procedures
-- procedure 1 – customer summary

delimiter //

create procedure sp_customer_summary()
begin
    select
        customer_status,
        count(distinct customer_id) as customer_count
    from customer_master
    group by customer_status;
end //

delimiter ;


-- procedure 2 – monthly recharge

delimiter //

create procedure sp_monthly_recharge(
    in p_start_date date,
    in p_end_date date
)
begin
    select
        date_format(str_to_date(recharge_date, '%Y-%m-%d'), '%Y-%m') as revenue_month,
        sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2))) as total_revenue
    from recharge_transactions
    where recharge_status = 'successful'
      and str_to_date(recharge_date, '%Y-%m-%d') >= p_start_date
      and str_to_date(recharge_date, '%Y-%m-%d') < date_add(p_end_date, interval 1 day)
    group by revenue_month
    order by revenue_month;
end //

delimiter ;


-- procedure 3 – overdue bills

delimiter //

create procedure sp_overdue_bills()
begin
    select
        bill_id,
        customer_id,
        due_date,
        billing_status,
        outstanding_amount
    from billing_transactions
    where str_to_date(due_date, '%Y-%m-%d') < curdate()
      and cast(nullif(trim(outstanding_amount), '') as decimal(18,2)) > 0;
end //

delimiter ;


-- procedure 4 – regional network performance

delimiter //

create procedure sp_region_network_performance()
begin
    select
        g.region_name,
        avg(cast(nullif(trim(n.download_speed), '') as decimal(18,2))) as average_download_speed,
        avg(cast(nullif(trim(n.latency), '') as decimal(18,2))) as average_latency
    from network_performance_logs as n
    join network_tower_master as t
        on n.tower_id = t.tower_id
    left join geographic_region_master as g
        on t.region_id = g.region_id
    group by g.region_name
    order by average_download_speed desc;
end //

delimiter ;


-- procedure 5 – complaint status summary

delimiter //

create procedure sp_complaint_status_summary()
begin
    select
        complaint_status,
        count(*) as complaint_count
    from customer_complaints
    group by complaint_status;
end //

delimiter ;

-- execute stored procedures

call sp_customer_summary();

call sp_monthly_recharge('2025-01-01', '2025-12-31');

call sp_overdue_bills();

call sp_region_network_performance();

call sp_complaint_status_summary();


-- User-Defined Function

delimiter //

create function fn_successful_recharge_rate(
    p_customer_id varchar(50)
)
returns decimal(8,2)
reads sql data
begin
    declare total_count int default 0;
    declare success_count int default 0;

    select
        count(*),
        coalesce(
            sum(
                case
                    when recharge_status = 'successful' then 1
                    else 0
                end
            ),
            0
        )
    into total_count, success_count
    from recharge_transactions
    where customer_id = p_customer_id;

    return case
        when total_count = 0 then 0
        else round(success_count * 100.0 / total_count, 2)
    end;
end //

delimiter ;

select
    customer_id,
    fn_successful_recharge_rate(customer_id) as success_rate_percent
from customer_master
limit 20;


-- Temporary Table
-- create temporary customer revenue table

create temporary table tmp_customer_revenue as
select
    customer_id,
    sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2))) as total_revenue
from recharge_transactions
where recharge_status = 'successful'
group by customer_id;

select *
from tmp_customer_revenue
order by total_revenue desc
limit 20;

drop temporary table tmp_customer_revenue;


-- Transaction and Rollback
-- test transaction and rollback

start transaction;

create temporary table tmp_transaction_test (
    test_id int primary key,
    test_description varchar(100)
);

insert into tmp_transaction_test
values (1, 'day 1 rollback test');

select *
from tmp_transaction_test;

rollback;

-- test rollback with update

start transaction;

update customer_master
set customer_status = customer_status
where 1 = 0;

rollback;

-- Recursive CTE
-- generate date sequence using recursive cte

with recursive date_sequence as (
    select date('2025-01-01') as calendar_date

    union all

    select date_add(calendar_date, interval 1 day)
    from date_sequence
    where calendar_date < '2025-01-10'
)
select calendar_date
from date_sequence
order by calendar_date;

-- Conditional Aggregation Instead of Pivot
-- recharge status pivot-style summary

select
    customer_id,
    sum(case when recharge_status = 'successful' then 1 else 0 end) as successful_count,
    sum(case when recharge_status = 'failed' then 1 else 0 end) as failed_count,
    sum(case when recharge_status = 'reversed' then 1 else 0 end) as reversed_count
from recharge_transactions
group by customer_id;


-- Incremental Load (MySQL Equivalent to Merge)

create table if not exists recharge_transactions_test (
    recharge_id varchar(50) primary key,
    customer_id varchar(50),
    recharge_date varchar(50),
    recharge_amount varchar(50),
    recharge_type varchar(50),
    payment_mode varchar(50),
    recharge_status varchar(50),
    transaction_reference varchar(50)
);

-- insert and update records

insert into recharge_transactions_test (
    recharge_id,
    customer_id,
    recharge_date,
    recharge_amount,
    recharge_type,
    payment_mode,
    recharge_status,
    transaction_reference
)
select
    recharge_id,
    customer_id,
    recharge_date,
    recharge_amount,
    recharge_type,
    payment_mode,
    recharge_status,
    transaction_reference
from recharge_transactions
on duplicate key update
    customer_id = values(customer_id),
    recharge_date = values(recharge_date),
    recharge_amount = values(recharge_amount),
    recharge_status = values(recharge_status);
    
-- Final Data Validation
-- validate distinct customers

select
    count(*) as customer_rows,
    count(distinct customer_id) as unique_customers
from customer_master;

-- validate successful recharge revenue independently

select
    count(*) as successful_recharge_rows,
    sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2)))
        as successful_recharge_revenue
from recharge_transactions
where recharge_status = 'successful';

-- validate outstanding bills

select
    sum(cast(nullif(trim(outstanding_amount), '') as decimal(18,2)))
        as total_outstanding_amount
from billing_transactions;

-- Query Performance and Execution Plan
-- review execution plan

explain
select
    customer_id,
    sum(cast(nullif(trim(recharge_amount), '') as decimal(18,2))) as total_revenue
from recharge_transactions
where recharge_status = 'successful'
group by customer_id;
