{% macro v_datediff(unit, start_expr, end_expr) -%}
  {%- if target.type == 'bigquery' -%}
    date_diff(cast({{ end_expr }} as date), cast({{ start_expr }} as date), {{ unit }})
  {%- else -%}
    datediff('{{ unit }}', {{ start_expr }}, {{ end_expr }})
  {%- endif -%}
{%- endmacro %}

{% macro v_date_trunc(unit, expr) -%}
  {%- if target.type == 'bigquery' -%}
    date_trunc(cast({{ expr }} as date), {{ unit }})
  {%- else -%}
    date_trunc('{{ unit }}', {{ expr }})
  {%- endif -%}
{%- endmacro %}
