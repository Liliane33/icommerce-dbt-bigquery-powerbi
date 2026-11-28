WITH CA_marge AS (
  SELECT
    COUNT(DISTINCT ID_VENTE)                   AS nb_vendu,
    SUM(QTE_VENTE * PRIX_VENTE)                AS CA,
    SUM(QTE_VENTE * (PRIX_VENTE - PRIX_ACHAT)) AS marge,
    EXTRACT(YEAR FROM DT_VENTE)                AS annee,
    EXTRACT(MONTH FROM DT_VENTE)               AS mois
  FROM {{ref('dim_vente')}}
  GROUP BY annee, mois
)
SELECT *
FROM CA_marge
ORDER BY annee, mois