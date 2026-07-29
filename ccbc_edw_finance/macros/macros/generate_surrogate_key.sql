{% macro generate_surrogate_key(cols) %}

CONVERT(
    VARCHAR(64),
    HASHBYTES(
        'SHA2_256',
        CONCAT(
            {% for col in cols %}
                COALESCE(CAST({{ col }} AS VARCHAR(MAX)), '')
                {% if not loop.last %}, '|', {% endif %}
            {% endfor %}
        )
    ),
    2
)

{% endmacro %}