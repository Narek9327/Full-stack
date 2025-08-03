WITH RecursiveSub AS (
    SELECT 
        s.id,
        s.name ,
        s.parent_id,
        0 AS level
    FROM subdivisions s
    JOIN collaborators c ON s.id= c.subdivision_id
    WHERE c.id=710253
    
    UNION ALL
    SELECT 
        s.id,
        s.name,
        s.parent_id,
        rs.level+1 AS level
    FROM subdivisions s
    join RecursiveSub rs ON s.parent_id = rs.id
    WHERE s.id!=100055 and s.id!= 100059
),

SubCount AS (
    SELECT 
        s.id AS sub_id,
        count(c.id) AS colls_count
    FROM RecursiveSub s
    JOIN collaborators c ON s.id = c.subdivision_id
    GROUP BY s.id
)

SELECT 
    c.id,
    c.name,
    s.name AS sub_name,
    s.id AS sub_id,
    s.level AS sub_level,
    sec.colls_count
FROM collaborators c
JOIN RecursiveSub s ON c.subdivision_id = s.id
JOIN SubCount sec ON s.id = sec.sub_id
WHERE 
    c.age < 40 AND
    s.id!=100055 and s.id!= 100059 
ORDER BY s.level ASC;