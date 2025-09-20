{{
    config(
        tags=['tax_roll']
    )
}}


select
    coalesce(
        nullif(trim(data_json->>'Parcel'), ''), 
        nullif(trim(data_json->>'PROP ID'), '')
    )::varchar(32) as parcel_id,
    
    coalesce(
        nullif(trim(data_json->>'Tax Year'), ''), 
        nullif(trim(data_json->>'TAX YEAR'), '')
    )::int as tax_year,
    
    coalesce(
        nullif(trim(data_json->>'Prop Location'), ''), 
        nullif(trim(data_json->>'PROP LOCATION'), '')
    )::varchar(64) as parcel_address,
    
    coalesce(
        nullif(trim(data_json->>'Assessed Value Land'), ''), 
        nullif(trim(data_json->>'LAND ASSESSMENT'), '')
    )::numeric(18,2) as assessed_value_land,
    
    coalesce(
        nullif(trim(data_json->>'Assessed Value Improvement'), ''), 
        nullif(trim(data_json->>'IMPR ASSESSMENT'), '')
    )::numeric(18,2) as assessed_value_improvement,
    
    coalesce(
        nullif(trim(data_json->>'Total Assessed Value'), ''), 
        nullif(trim(data_json->>'TOTAL ASSESSMENT'), '')
    )::numeric(18,2) as total_assessed_value,
    
    coalesce(
        nullif(trim(data_json->>'Est. Fair Mkt. Land'), ''), 
        nullif(trim(data_json->>'EST FMV LAND'), '')
    )::numeric(18,2) as est_fair_mkt_land,
    
    coalesce(
        nullif(trim(data_json->>'Est. Fair Mkt. Improvement'), ''), 
        nullif(trim(data_json->>'EST FMV IMPR'), '')
    )::numeric(18,2) as est_fair_mkt_improvement,
    
    coalesce(
        nullif(trim(data_json->>'Total Estimated Fair Market'), ''), 
        nullif(trim(data_json->>'EST FMV TOTAL'), '')
    )::numeric(18,2) as total_estimated_fair_market,
    
    coalesce(
        nullif(trim(data_json->>'Current County Net Tax'), ''), 
        nullif(trim(data_json->>'COUNTY TAX'), '')
    )::numeric(18,2) as current_county_net_tax,
    
    coalesce(
        nullif(trim(data_json->>'Current City Net Tax'), ''), 
        nullif(trim(data_json->>'CITY TAX'), '')
    )::numeric(18,2) as current_city_net_tax,
    
    coalesce(
        nullif(trim(data_json->>'Current School Net Tax'), ''), 
        nullif(trim(data_json->>'SCHOOL TAX'), '')
    )::numeric(18,2) as current_school_net_tax,
    
    coalesce(
        nullif(trim(data_json->>'Current MATC Net Tax'), ''), 
        nullif(trim(data_json->>'MATC TAX'), '')
    )::numeric(18,2) as current_matc_net_tax,
    
    coalesce(
        nullif(trim(data_json->>'Total Current  Net Tax'), ''), 
        nullif(trim(data_json->>'NET TAX'), '')
    )::numeric(18,2) as total_current_net_tax,
    
    coalesce(
        nullif(trim(data_json->>'Total Current Tax'), ''), 
        nullif(trim(data_json->>'GROSS TAX'), '')
    )::numeric(18,2) as total_current_tax

FROM {{ source('city_of_madison','tax_roll_xlsx') }}