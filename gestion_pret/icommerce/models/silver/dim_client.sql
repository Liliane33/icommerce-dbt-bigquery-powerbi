SELECT
  ROW_NUMBER() OVER(ORDER BY c.ID_CLIENT ) AS ID_DIM_CLIENT,
  c.*, LB_TYPE_CLIENT
FROM {{source('bronze', 'TB_CLIENT')}} c
LEFT JOIN {{source('bronze', 'TB_TYPE_CLIENT')}} t
  using(CD_TYPE_CLIENT)  