SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;
SELECT 
    table_name,
    column_name,
    data_type
FROM information_schema.columns
WHERE table_schema = 'public'
ORDER BY table_name, ordinal_position;
--Data Validation
--aggregated_merchant
select count(*) as total_records
from agg_merch;
--check for missing values
select * 
from agg_merch
where state is null or year is null or quarter is null or registeredCount is null;
--check for duplicate records
select state,year,quarter,registeredCount,count(*) as duplicate_records
from agg_merch
group by state,year,quarter,registeredCount
having count(*)>1;
--aggregated_transaction
select count(*) as total_records
from agg_trans;
--missing values
select * 
from agg_trans
where state is null or year is null or quarter is null or transaction_name is null or transaction_count is null;
--duplicate records
select state,year,quarter,transaction_name,transaction_count,count(*) as duplicate_records
from agg_trans
group by state,year,quarter,transaction_name,transaction_count
having count(*)>1;
--aggregated_user
select count(*) as total_records 
from agg_user;
--missing values
select * 
from agg_user
where state is null or year is null or quarter is null or registered_users is null;
--duplicate records
select state,year,quarter,registered_users,count(*) as duplicate_records
from agg_user
group by state,year,quarter,registered_users
having count(*)>1;
--Map_merchant
select count(*) as total_records 
from map_merch; 
--missing values
select * 
from map_merch
where state is null or year is null or quarter is null or district is null or registered_users is null;
--duplicate records
select state,year,quarter,district,registered_users,count(*) as duplicate_records
from map_merch
group by state,year,quarter,district,registered_users
having count(*)>1;
--map_transaction
select count(*) as total_records
from map_trans;
--missing values
select * 
from map_trans
where state is null or year is null or quarter is null or district is null or transaction_count is null;
--duplicate records
select state,year,quarter,district,transaction_count,count(*) as duplicate_records
from map_trans
group by state,year,quarter,district,transaction_count
having count(*)>1;
--map_user
select count(*) as total_records
from map_user;
--missing values
select * 
from map_user
where state is null or year is null or quarter is null or district is null or registered_users is null;
--duplicate records
select state,year,quarter,district,registered_users,count(*) as duplicate_records
from map_user
group by state,year,quarter,district,registered_users
having count(*)>1;
--top_merchant
select count(*) astotal_records
from top_merch;
--missing values
select * 
from top_merch
where state is null or year is null or quarter is null or district is null or registered_users is null;
--duplicate values
select state,year,quarter,district,registered_users,count(*) as duplicate_records
from top_merch
group by state,year,quarter,district,registered_users
having count(*)>1;
--Top_transaction
select count(*) as total_records
from top_trans;
--missing values
select *
from top_trans
where state is  null or year is  null or quarter is null or district is null or transaction_count is null; 
--duplicate records
select *,count(*) as duplicate_records
from top_trans
group by state,year,quarter,district,transaction_count
having count(*)>1;
--Top_user
select count(*) as total_records
from top_users;
--missing values
select *
from top_users
where state is null or year is null or quarter is null or district is null or registered_users is null;
--duplicate records
select *,count(*) as duplicate_records
from top_users
group by state,year,quarter,district,registered_users
having count(*) > 1;
--AGGREGATED_MERCHANT ANALYSIS
--which state have highest num of registered merchants
select * from(
select distinct on (state) state,year,quarter,registeredcount from agg_merch order by state,year desc,quarter desc
)
order by registeredcount desc;--the data is in cumilative form so, we had to get latest data only
--how have merchant registrations changed year by year
with yearly_data as(select year,quarter,sum(registeredcount) as total_merchants from agg_merch group by year, quarter)
select year,quarter,total_merchants,lag(total_merchants) over (order by year) as previous_year_merchants,
total_merchants-lag(total_merchants) over (order by year) as growth,
round((total_merchants - lag(total_merchants)over (order by year))*100/nullif(lag(total_merchants)over(order by year),0),2) as growth_percentage
from yearly_data
where quarter =4 or (year =2026 and quarter=2)
order by year; --2026 has partial data
--which quarter has the highest new merchant registration count?
with quarterly_data as(
select state,year,quarter,registeredcount,lag(registeredcount)over(partition by state order by year,quarter)as previous_quarter_count
from agg_merch),new_registrations as(select *,(registeredcount-previous_quarter_count)as new_registrations
from quarterly_data where previous_quarter_count is not null)
select quarter,sum(new_registrations) as total_new_merchants from new_registrations
group by quarter
order by total_new_merchants desc; --quarter 4 has highest_newly_registered_merchants
--which states are growing the fastest in merchant registration?
with yearly_data as(select distinct on(state,year) state,year,quarter,registeredcount
from agg_merch
where year in (2025,2026)
order by state,year,quarter desc
),
growth_data as (select state,year,registeredcount,lag(registeredcount) over(partition by state order by year)as previous_year_count from yearly_data)
select state,year,registeredcount,previous_year_count,registeredcount-previous_year_count as growth,round((registeredcount-previous_year_count)::numeric/nullif(previous_year_count,0)*100,2)as growth_percentage
from growth_data
where year=2026 and previous_year_count is not null
order by growth_percentage desc;


--AGGREGATED_TRANSACTION ANALYSIS
--which state has the highest transaction count
select state,sum(transaction_count) as total_transactions
from agg_trans
group by state
order by total_transactions desc;
--how are transactions growing year by year
with yearly_data as (select year,sum(transaction_count) as total_transactions from agg_trans group by year),
growth_data as (select *,lag(total_transactions)over(order by year) as previous_year_count from yearly_data)
select *,(total_transactions-previous_year_count)as growth,round((total_transactions-previous_year_count)::numeric*100/nullif(previous_year_count,0),2) as growth_percentage
from growth_data
where previous_year_count is not null
order by year asc;
--which transaction categories are most popular
select transaction_name,sum(transaction_count) as total_transactions
from agg_trans
group by transaction_name
order by total_transactions desc;
--which states have experienced the highest transaction growth
with yearly_data as(select state,year,sum(transaction_count) as total_transactions from agg_trans where quarter=2 and year in(2025,2026) group by state,year),
growth_data as (select *,lag(total_transactions)over(partition by state order by year)as previous_year_count from yearly_data)
select *,(total_transactions-previous_year_count)as growth,round((total_transactions-previous_year_count)::numeric*100/nullif(previous_year_count,0),2) as growth_percentage
from growth_data
where previous_year_count is not null
order by growth_percentage desc;
--which transaction category is most famous within each state
with total_trans as(select state,transaction_name,sum(transaction_count)as total_transactions from agg_trans group by state,transaction_name),
rank_category as(select state,transaction_name,total_transactions,row_number()over(partition by state order by total_transactions desc)as cat_rank
from total_trans)
select state,transaction_name,total_transactions from rank_category
where cat_rank=1
order by state;
--which quarter records the highest transaction volume
select quarter,sum(transaction_count) as total_transaction_count
from agg_trans
group by quarter
order by total_transaction_count desc;

--AGGREGATED_USER ANALYSIS
--which state has the most registered users
with latest_year as(select distinct on(state)state,year,quarter,registered_users
from agg_user
order by state,year desc,quarter desc)
select * from latest_year
order by registered_users desc;
--how are user registrations growing year over year?
with yearly_data as(select year,quarter,sum(registered_users) as total_registered_users from agg_user group by year, quarter),
selected_data as(select * from yearly_data)
select year,total_registered_users,lag(total_registered_users) over (order by year) as previous_year_users,
total_registered_users-lag(total_registered_users) over (order by year) as growth,
round((total_registered_users - lag(total_registered_users)over (order by year))*100/nullif(lag(total_registered_users)over(order by year),0),2) as growth_percentage
from yearly_data
where quarter = 4 or (year = 2026 and quarter=2)
order by year;
--which states are growing fastest in registered users
with yearly_data as(select distinct on(state,year)state,year,quarter,registered_users as total_registered_users from agg_user order by state,year, quarter desc),
growth_data as(select state,year,total_registered_users,lag(total_registered_users) over (partition by state order by year) as previous_year_users from yearly_data),
state_growth as(select state ,first_value(total_registered_users) over(partition by state order by year)as initial_users,first_value(total_registered_users)over(partition by state order by year desc)as latest_users from growth_data)
select distinct state,initial_users,latest_users, 
round((latest_users - initial_users)::numeric*100/nullif(initial_users,0),2) as growth_percentage
from state_growth
order by growth_percentage desc;

--MAP_MERCHANT ANALYSIS
--which districts have the highest merchant registrations
with latest_data as (
select distinct on (state, district) state, district,year,quarter,registered_users
from map_merch order by state, district, year desc, quarter desc
)
select state,district,registered_users
from latest_data
order by registered_users desc;
--which states have the highest number of registered merchants across their districts
with latest_data as (
select distinct on (state, district) state,district,registered_users from map_merch
order by state, district, year desc, quarter desc
)
select state,sum(registered_users) as total_registered_merchants
from latest_data
group by state
order by total_registered_merchants desc;
--which districts are growing fastest in merchant registrations
with yearly_data as (select distinct on (state, district, year)state, district, year, quarter,registered_users as total_registered_merchants
from map_merch
order by state, district, year, quarter desc
),
district_growth as (select state,district,first_value(total_registered_merchants) over (partition by state, district order by year) as initial_merchants,
first_value(total_registered_merchants) over (partition by state, district order by year desc) as latest_merchants from yearly_data
)
select distinct state,district,initial_merchants,latest_merchants,round((latest_merchants - initial_merchants)::numeric * 100 /nullif(initial_merchants, 0), 2) as growth_percentage
from district_growth
order by growth_percentage desc;
--how are district-level merchant registrations changing year over year
with yearly_data as (
select distinct on (state, district, year) state, district, year,registered_users as total_registered_merchants
from map_merch
order by state, district, year, quarter desc
),
growth_data as (
select state,district,year,total_registered_merchants,
lag(total_registered_merchants) over (partition by state, district order by year) as previous_year_merchants
from yearly_data
)
select state,district,year,total_registered_merchants,previous_year_merchants,
round((total_registered_merchants - previous_year_merchants)::numeric * 100 /nullif(previous_year_merchants, 0), 2) as growth_percentage
from growth_data
where previous_year_merchants is not null
order by growth_percentage desc;
--which states have the highest number of districts with merchant registrations
select state,count(distinct district) as total_districts,sum(registered_users) as total_merchants
from map_merch
group by state
order by total_merchants desc;

--MAP_TRANSACTION ANALYSIS
--Which districts have the highest transaction counts
select state,district,sum(transaction_count) as total_transactions
from map_trans
group by state,district
order by total_transactions desc;
--Which states have the highest transaction counts across their districts
select state,sum(transaction_count) as total_transactions
from map_trans
group by state
order by total_transactions desc;
--Which states have the highest transaction value across their districts
select state,sum(transaction_amount) as total_transaction_value
from map_trans
group by state
order by total_transaction_value desc;
--Which districts have the highest transaction amounts
select state,sum(transaction_amount) as total_transaction_amount
from map_trans
group by state
order by total_transaction_amount desc;
--How are district-level transaction counts growing year over year
with yearly_data as(
select state,district,year,sum(transaction_count)as total_transactions
from map_trans
group by state,district,year),
growth_data as(
select *,lag(total_transactions) over (partition by state order by year) as previous_year_transactions
from yearly_data)
select state,district,year,total_transactions,previous_year_transactions,total_transactions - previous_year_transactions as growth,
round((total_transactions - previous_year_transactions)::numeric * 100 /nullif(previous_year_transactions, 0)) as growth_percentage
from growth_data
where previous_year_transactions is not null
order by growth_percentage desc;
--which states have the highest transaction amount growth year over year
with yearly_data as(
select state,year,sum(transaction_amount)as total_transaction_amount
from map_trans
group by state,year),
growth_data as(
select *,lag(total_transaction_amount) over (partition by state order by year) as previous_year_transaction_amount
from yearly_data)
select state,year,total_transaction_amount,previous_year_transaction_amount,total_transaction_amount - previous_year_transaction_amount as growth,
round((total_transaction_amount - previous_year_transaction_amount)::numeric * 100 /nullif(previous_year_transaction_amount, 0)) as growth_percentage
from growth_data
where previous_year_transaction_amount is not null and year=2025
order by growth_percentage desc;
-- year-over-year transaction growth by state
with yearly_data as (
select state,year,sum(transaction_count) as total_transactions
from map_trans
where year < 2026
group by state, year
),
growth_data as (
select state,year,total_transactions,lag(total_transactions) over ( partition by state order by year) as previous_year_transactions
from yearly_data
)select state,year,total_transactions,previous_year_transactions,total_transactions - previous_year_transactions as transaction_growth,
round((total_transactions - previous_year_transactions)::numeric* 100 / nullif(previous_year_transactions, 0),2) as yoy_growth_percentage
from growth_data
where previous_year_transactions is not null
order by state,year; 

--MAP_USER ANALYSIS
--which district have the highest registered users
with latest_data as(
select distinct on(state,district) state,district,year,quarter,registered_users
from map_user
order by state,district,year desc,quarter desc
)
select state,district,registered_users
from latest_data
order by registered_users desc;
--which states have the highest number of registered users across their districts
with latest_data as(
select distinct on(state,district) state,district,year,quarter,registered_users
from map_user
order by state,district,year desc,quarter desc
)
select state,year,quarter,sum(registered_users) as total_registered_users
from latest_data
group by state,year,quarter
order by total_registered_users desc;
--How are district-level user registrations changing year over year
with latest_data as(
select distinct on(state,district,year) state,district,year,quarter,registered_users as total_registered_users
from map_user
order by state,district,year desc,quarter desc
),
growth_data as(select state,district,year,total_registered_users,lag(total_registered_users) over ( partition by state, district order by year) as previous_year_users
from latest_data
)
select state,district,year,total_registered_users,previous_year_users,total_registered_users - previous_year_users as growth,
round((total_registered_users - previous_year_users)::numeric * 100 / nullif(previous_year_users, 0), 2) as growth_percentage
from growth_data
where previous_year_users is not null
order by growth_percentage desc;
--Which states have the highest number of districts with registered users
with latest_data as (
select distinct on(state,district) state,district,registered_users
from map_user
order by state,district,year desc,quarter desc
)
select state,count(distinct district) as total_districts,sum(registered_users) as total_registered_users
from latest_data
group by state
order by total_registered_users desc;
--TOP_MERCHANT ANALYSIS
--Which districts have the highest registered merchant counts
with latest_data as(
select distinct on(state,district) state,district,year,quarter,registered_users as registered_merchants
from top_merch
order by state,district,year desc,quarter desc
)
select state,district,registered_merchants
from latest_data
order by registered_merchants desc;
--Which states have the highest registered merchant counts across their top districts
with latest_data as (
select distinct on(state,district) state, district, registered_users as registered_merchants
from top_merch
order by state,district,year desc,quarter desc
)
select state,sum(registered_merchants) as total_registered_merchants
from latest_data
group by state
order by total_registered_merchants desc;
--How are merchant registrations changing year over year in the top districts
with yearly_data as (
select distinct on(state,district,year) state,district,year,registered_users as total_registered_merchants
from top_merch
order by state,district,year,quarter desc
),
growth_data as (
select state,district,year,total_registered_merchants,
lag(total_registered_merchants) over (partition by state,district order by year) as previous_year_merchants
from yearly_data
)
select state,district,year,total_registered_merchants,previous_year_merchants,total_registered_merchants - previous_year_merchants as growth,
round((total_registered_merchants - previous_year_merchants)::numeric * 100 /nullif(previous_year_merchants,0), 2) as growth_percentage
from growth_data
where previous_year_merchants is not null
order by growth_percentage desc;
--Which districts show the highest merchant registration growth percentage
with yearly_data as (
select distinct on(state,district,year) state, district,year,registered_users as total_registered_merchants
from top_merch
order by state,district,year,quarter desc
),
district_growth as (
select state,district,first_value(total_registered_merchants) over ( partition by state,district order by year ) as initial_merchants,
first_value(total_registered_merchants) over (partition by state,district order by year desc) as latest_merchants
from yearly_data
)
select distinct state,district,initial_merchants,latest_merchants,round((latest_merchants - initial_merchants)::numeric * 100 /nullif(initial_merchants,0), 2) as growth_percentage
from district_growth
order by growth_percentage desc;
--Which states have the most districts appearing in the top_merchant data along with their registered merchants
with latest_data as (
select distinct on(state,district) state, district, registered_users as registered_merchants
from top_merch
order by state,district,year desc,quarter desc
)
select state,count(distinct district) as total_districts,sum(registered_merchants) as total_registered_merchants
from latest_data
group by state
order by total_registered_merchants desc;

--VIEWS
CREATE OR REPLACE VIEW vw_agg_trans AS
SELECT clean_state(state) AS state, year::int AS year, quarter::int AS quarter,
       make_date(year::int,(quarter::int-1)*3+1,1) AS quarter_start,
       transaction_name AS category, transaction_count
FROM agg_trans;

CREATE OR REPLACE VIEW vw_agg_user AS
SELECT clean_state(state) AS state, year::int AS year, quarter::int AS quarter,
       make_date(year::int,(quarter::int-1)*3+1,1) AS quarter_start,
       registered_users
FROM agg_user;

CREATE OR REPLACE VIEW vw_agg_merch AS
SELECT clean_state(state) AS state, year::int AS year, quarter::int AS quarter,
       make_date(year::int,(quarter::int-1)*3+1,1) AS quarter_start,
       registeredcount AS registered_merchants
FROM agg_merch;

CREATE OR REPLACE VIEW vw_map_trans AS
SELECT clean_state(state) AS state, clean_district(district) AS district,
       clean_state(state) || '|' || clean_district(district) AS district_key,
       year::int AS year, quarter::int AS quarter,
       make_date(year::int,(quarter::int-1)*3+1,1) AS quarter_start,
       transaction_count, transaction_amount
FROM map_trans;

CREATE OR REPLACE VIEW vw_map_user AS
SELECT clean_state(state) AS state, clean_district(district) AS district,
       clean_state(state) || '|' || clean_district(district) AS district_key,
       year::int AS year, quarter::int AS quarter,
       make_date(year::int,(quarter::int-1)*3+1,1) AS quarter_start,
       registered_users
FROM map_user;

CREATE OR REPLACE VIEW vw_map_merch AS
SELECT clean_state(state) AS state, clean_district(district) AS district,
       clean_state(state) || '|' || clean_district(district) AS district_key,
       year::int AS year, quarter::int AS quarter,
       make_date(year::int,(quarter::int-1)*3+1,1) AS quarter_start,
       registered_users AS registered_merchants
FROM map_merch;

CREATE OR REPLACE VIEW vw_top_trans AS
SELECT clean_state(state) AS state, clean_district(district) AS district,
       clean_state(state) || '|' || clean_district(district) AS district_key,
       year::int AS year, quarter::int AS quarter,
       make_date(year::int,(quarter::int-1)*3+1,1) AS quarter_start,
       transaction_count
FROM top_trans;

CREATE OR REPLACE VIEW vw_top_users AS
SELECT clean_state(state) AS state, clean_district(district) AS district,
       clean_state(state) || '|' || clean_district(district) AS district_key,
       year::int AS year, quarter::int AS quarter,
       make_date(year::int,(quarter::int-1)*3+1,1) AS quarter_start,
       registered_users
FROM top_users;

CREATE OR REPLACE VIEW vw_top_merch AS
SELECT clean_state(state) AS state, clean_district(district) AS district,
       clean_state(state) || '|' || clean_district(district) AS district_key,
       year::int AS year, quarter::int AS quarter,
       make_date(year::int,(quarter::int-1)*3+1,1) AS quarter_start,
       registered_users AS registered_merchants
FROM top_merch;