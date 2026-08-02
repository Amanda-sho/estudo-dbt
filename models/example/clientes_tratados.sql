
select 
id,
initcap(trim(nome)) as nome,
lower (trim(email)) as email,
initcap(trim(cidade)) as cidade
from {{ ref('clientes_base')}}