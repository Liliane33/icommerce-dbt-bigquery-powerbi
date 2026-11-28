WITH bornes AS (
  SELECT
    DATE_TRUNC(MIN(DATE(DT_VENTE)), YEAR) AS date_debut,
    LAST_DAY(MAX(DATE(DT_VENTE)), YEAR)   AS date_fin
  FROM {{ source('bronze', 'TB_VENTE') }}
),

calendrier AS (
  SELECT jour AS DT_JOUR
  FROM bornes,
  UNNEST(GENERATE_DATE_ARRAY(date_debut, date_fin)) AS jour
)

SELECT
  CAST(FORMAT_DATE('%Y%m%d', DT_JOUR) AS INT64) AS ID_DIM_TEMPS,
  DT_JOUR,
  EXTRACT(DAY FROM DT_JOUR)                     AS NUM_JOUR,
  EXTRACT(MONTH FROM DT_JOUR)                   AS NUM_MOIS,
  CASE EXTRACT(MONTH FROM DT_JOUR)
    WHEN 1 THEN 'Janvier'  WHEN 2 THEN 'Février'  WHEN 3 THEN 'Mars'
    WHEN 4 THEN 'Avril'    WHEN 5 THEN 'Mai'      WHEN 6 THEN 'Juin'
    WHEN 7 THEN 'Juillet'  WHEN 8 THEN 'Août'     WHEN 9 THEN 'Septembre'
    WHEN 10 THEN 'Octobre' WHEN 11 THEN 'Novembre' ELSE 'Décembre'
  END                                           AS NOM_MOIS,
  EXTRACT(QUARTER FROM DT_JOUR)                 AS NUM_TRIMESTRE,
  CONCAT('T', CAST(EXTRACT(QUARTER FROM DT_JOUR) AS STRING)) AS LB_TRIMESTRE,
  EXTRACT(YEAR FROM DT_JOUR)                    AS ANNEE,
  CASE EXTRACT(DAYOFWEEK FROM DT_JOUR)
    WHEN 1 THEN 'Dimanche' WHEN 2 THEN 'Lundi'    WHEN 3 THEN 'Mardi'
    WHEN 4 THEN 'Mercredi' WHEN 5 THEN 'Jeudi'    WHEN 6 THEN 'Vendredi'
    ELSE 'Samedi'
  END                                           AS NOM_JOUR
FROM calendrier