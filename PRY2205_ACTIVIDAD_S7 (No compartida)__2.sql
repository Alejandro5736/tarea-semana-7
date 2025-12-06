-- Consulta para demostrar el uso de subconsultas, agrupamiento y filtrado avanzado (Criterio 1)
SELECT 
    UPPER(i.nombre_isapre) AS NOMBRE_ISAPRE,                 
    COUNT(t.numrut) AS CANTIDAD_TRABAJADORES,                 
    TO_CHAR(ROUND(AVG(t.sueldo_base), 0), 'FM999G999G999') AS SUELDO_PROMEDIO, 
    NVL(TO_CHAR(MAX(t.fecing), 'DD/MM/YYYY'), 'Sin Fecha') AS ULTIMO_CONTRATO 
FROM 
    trabajador t
JOIN 
    isapre i ON t.cod_isapre = i.cod_isapre                   
WHERE 
    t.sueldo_base > 0                                       
GROUP BY 
    UPPER(i.nombre_isapre)                                   
HAVING 
    -- Subconsulta de filtro: solo Isapres con sueldo promedio mayor al promedio general
    AVG(t.sueldo_base) > (SELECT AVG(sueldo_base) FROM trabajador) 
ORDER BY 
    CANTIDAD_TRABAJADORES DESC;