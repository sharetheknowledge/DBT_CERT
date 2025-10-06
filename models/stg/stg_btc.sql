{{ config(materialized='incremental',incremental_strategy='merge', unique_key='HASH_KEY')}}

select
HASH_KEY,
BLOCK_HASH,
BLOCK_NUM AS BLOCK_NUMBER,
BLOCK_TIMESTAMP,
FEE,
INPUT_VALUE,
OUTPUT_VALUE,
FEE_PER_BYTE,
IS_COINBASE,
OUTPUTS

from {{ source('btc','btc')}}



{% if is_incremental() %}


where BLOCK_TIMESTAMP >= (select max(BLOCK_TIMESTAMP) from {{ this }} )

{% endif %}