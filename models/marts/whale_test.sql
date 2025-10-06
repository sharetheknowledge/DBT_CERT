{{config(materialized='view')}}
select
*
from {{ref('whale_top_10')}}