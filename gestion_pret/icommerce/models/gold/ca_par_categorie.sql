WITH CA_m as( 
select 
p.LB_CATEGORIE,
SUM(QTE_VENTE * PRIX_VENTE)                AS CA,
SUM(QTE_VENTE * (PRIX_VENTE - PRIX_ACHAT)) AS marge
from {{ref('dim_vente')}} as v 
left join {{ref('dim_produit')}} as p
ON v.CD_PRODUIT=p.CD_PRODUIT
GROUP BY p.LB_CATEGORIE
)
select LB_CATEGORIE,
CA, marge,
ROUND(safe_divide(marge, CA)*100, 2) AS TX_marge
from CA_m




