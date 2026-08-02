select 
id,
cliente_id,
imovel_id,
data_inicio,
data_fim,

case 
    when lower(trim(status)) = 'confirmado' then 'confirmada'
    else lower(trim(status))
end as status,

case 
    when data_fim < data_inicio then 'data_invalida'
    else 'data_valida'
end status_data,

case 
    when data_fim >= data_inicio
    then data_fim - data_inicio
    else null
end as quantidade_dias

from {{ref('reservas_base')}}