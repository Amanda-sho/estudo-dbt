select
id,
nome,
lower(email) as email 
from {{ ref('clientes_base') }}