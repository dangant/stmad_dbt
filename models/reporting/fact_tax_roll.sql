{{
    config(
        tags=['tax_roll']
    )
}}

select *
from {{ref('tax_roll_address_fill')}}