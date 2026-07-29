{% macro drop_all_views(schema_name='dbo_Intermediate') %}

{% set query %}
DECLARE @sql NVARCHAR(MAX) = '';

SELECT @sql = @sql + 
    'DROP VIEW [' + SCHEMA_NAME(schema_id) + '].[' + name + '];' + CHAR(13)
FROM sys.views
WHERE SCHEMA_NAME(schema_id) = '{{ schema_name }}';

IF (@sql IS NOT NULL AND LEN(@sql) > 0)
BEGIN
    PRINT 'Dropping views...';
    EXEC sp_executesql @sql;
END
ELSE
BEGIN
    PRINT 'No views found in schema {{ schema_name }}';
END
{% endset %}

{{ run_query(query) }}

{% endmacro %}