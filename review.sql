-- Start with grants so an unknown owner remains visible.
SELECT g.staff_id, COALESCE(s.name, 'Unknown') AS owner, g.resource,
       CASE WHEN s.id IS NULL THEN 'Missing staff record'
            WHEN s.active = 0 THEN 'Inactive owner'
            ELSE 'Outside team policy' END AS reason
FROM grants AS g
LEFT JOIN staff AS s ON s.id = g.staff_id
LEFT JOIN allowed AS a ON a.team = s.team AND a.resource = g.resource
WHERE s.id IS NULL OR s.active = 0 OR a.resource IS NULL
ORDER BY g.staff_id, g.resource;
