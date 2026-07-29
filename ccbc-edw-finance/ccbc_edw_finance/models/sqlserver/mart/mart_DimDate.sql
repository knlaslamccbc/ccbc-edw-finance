{{ config(
    materialized='table'
) }}

with n as (

    select top (55000)
        row_number() over (order by (select null)) - 1 as num
    from sys.objects a
    cross join sys.objects b

)

select

    cast(
        format(
            dateadd(day, num, '1950-07-01'),
            'yyyyMMdd'
        ) as int
    ) as DATE_KEY,

    cast(
        dateadd(day, num, '1950-07-01')
        as date
    ) as CALENDAR_DATE,

    year(
        dateadd(day, num, '1950-07-01')
    ) as CALENDAR_YEAR,

    month(
        dateadd(day, num, '1950-07-01')
    ) as CALENDAR_MONTH,

    datename(
        month,
        dateadd(day, num, '1950-07-01')
    ) as MONTH_NAME,

    datepart(
        quarter,
        dateadd(day, num, '1950-07-01')
    ) as CALENDAR_QUARTER,

    day(
        dateadd(day, num, '1950-07-01')
    ) as DAY_OF_MONTH,

    datepart(
        week,
        dateadd(day, num, '1950-07-01')
    ) as WEEK_OF_YEAR,

    datename(
        weekday,
        dateadd(day, num, '1950-07-01')
    ) as DAY_NAME,

    case
        when month(dateadd(day, num, '1950-07-01')) >= 7
            then year(dateadd(day, num, '1950-07-01')) + 1
        else year(dateadd(day, num, '1950-07-01'))
    end as FISCAL_YEAR,

    case
        when month(dateadd(day, num, '1950-07-01')) >= 7
            then month(dateadd(day, num, '1950-07-01')) - 6
        else month(dateadd(day, num, '1950-07-01')) + 6
    end as FISCAL_PERIOD,

    case
        when month(dateadd(day, num, '1950-07-01')) between 7 and 9
            then 1
        when month(dateadd(day, num, '1950-07-01')) between 10 and 12
            then 2
        when month(dateadd(day, num, '1950-07-01')) between 1 and 3
            then 3
        else 4
    end as FISCAL_QUARTER,

    datename(
        weekday,
        dateadd(day, num, '1950-07-01')
    ) as WEEKDAY_NAME,

    case
        when cast(
            dateadd(day, num, '1950-07-01')
            as date
        ) = cast(getdate() as date)
            then 'Y'
        else 'N'
    end as CURRENT_DATE_IND,

    getdate() as DW_CREATED_DATE

from n

where dateadd(day, num, '1950-07-01') <= '2099-12-31'