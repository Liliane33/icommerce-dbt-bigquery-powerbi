with top_client as (
  select c.NOM_CLIENT,
c.PREN_CLIENT,
c.LB_TYPE_CLIENT,
c.REGION_CLIENT,
count(DISTINCT v.ID_VENTE) as nb_achat,
ROUND(SUM(QTE_VENTE * PRIX_VENTE), 2) AS CA
from {{ref('dim_vente')}} as v
left join {{ref('dim_client')}} as c
using(ID_CLIENT)
group by c.NOM_CLIENT, c.PREN_CLIENT,
c.LB_TYPE_CLIENT, c.REGION_CLIENT
)
select 
NOM_CLIENT,
PREN_CLIENT,
LB_TYPE_CLIENT,
REGION_CLIENT,
CA,
nb_achat,
RANK() OVER(ORDER BY CA DESC) AS classement
from top_client
ORDER BY classement
LIMIT 10
