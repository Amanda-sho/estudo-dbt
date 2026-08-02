select 
id,
initcap(trim(nome)) as nome,
initcap(trim(cidade)) as cidade,
initcap(trim(tipo)) as tipo,
valor_diaria,
lower(trim(status)) as status
from {{ref('imoveis_base')}}