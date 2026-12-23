with source as (
    select * from {{ source('raw', 'raw_transactions') }}
),

renamed as (
    select
        try_to_date(cast(date as varchar)) as transaction_date,
        trim(cast(transaction_description as varchar)) as transaction_description,
        trim(cast(category as varchar)) as raw_category,
        cast(amount as number(12, 2)) as amount,
        upper(trim(cast(type as varchar))) as transaction_type
    from source
)

select * from renamed