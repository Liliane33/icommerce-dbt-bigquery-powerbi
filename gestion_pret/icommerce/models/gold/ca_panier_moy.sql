with typ_client as (
  select c.LB_TYPE_CLIENT,
  count(DISTINCT v.ID_VENTE) as nb_commande,
  count(DISTINCT v.ID_CLIENT) as nb_client,
  SUM(QTE_VENTE * PRIX_VENTE) AS CA
  from {{ref('dim_vente')}} as v
left join {{ref('dim_client')}} as c
using(ID_CLIENT)
group by c.LB_TYPE_CLIENT

)
select 
LB_TYPE_CLIENT,
nb_commande,
nb_client,
CA,
ROUND(SAFE_DIVIDE(CA, nb_commande), 2) AS panier_moy
from typ_client
ORDER BY panier_moy DESC