-- Criterio 3: Crear la vista para el reporte simulado
CREATE OR REPLACE VIEW V_BONIFICACIONES_SIMULADAS AS
SELECT
    t.numrut,
    t.dvrut,
    t.appaterno,
    t.apmaterno,
    t.nombre,
    t.direccion,
    t.sueldo_base,
    i.nombre_isapre AS sistema_salud,
    tc.nro_ticket,
    tc.monto_ticket AS monto,
    -- Antigüedad en años (uso paramétrico de fechas)
    TRUNC(MONTHS_BETWEEN(SYSDATE, t.fecing) / 12) AS annos_antiguedad,
    
    -- Simulación de Bonificación por Ticket (lógica CASE y redondeo)
    ROUND(
        CASE
            WHEN tc.monto_ticket IS NULL THEN 0
            WHEN tc.monto_ticket <= 50000 THEN 0
            WHEN tc.monto_ticket > 50000 AND tc.monto_ticket <= 100000 THEN tc.monto_ticket * 0.05
            WHEN tc.monto_ticket > 100000 THEN tc.monto_ticket * 0.07
            ELSE 0
        END
    ) AS bonif_x_ticket,
    
    -- Simulación total por Ticket (Formato requerido en la Figura 3)
    CASE
        WHEN tc.monto_ticket IS NULL THEN TO_CHAR(t.sueldo_base, 'FM999G999G999')
        WHEN tc.monto_ticket <= 50000 THEN TO_CHAR(t.sueldo_base, 'FM999G999G999')
        WHEN tc.monto_ticket > 50000 AND tc.monto_ticket <= 100000 THEN TO_CHAR(t.sueldo_base + ROUND(tc.monto_ticket * 0.05), 'FM999G999G999')
        WHEN tc.monto_ticket > 100000 THEN TO_CHAR(t.sueldo_base + ROUND(tc.monto_ticket * 0.07), 'FM999G999G999')
        ELSE TO_CHAR(t.sueldo_base, 'FM999G999G999')
    END AS simulacion_x_ticket,
    
    -- Simulación de Antigüedad (NonEquiJoin)
    TO_CHAR(ROUND(t.sueldo_base * (1 + NVL(ba.porcentaje, 0))), 'FM999G999G999') AS simulacion_antiguedad
FROM
    trabajador t
JOIN
    isapre i ON t.cod_isapre = i.cod_isapre
LEFT JOIN
    tickets_concierto tc ON t.numrut = tc.numrut_t
LEFT JOIN
    -- Aplicación del NonEquiJoin para obtener el porcentaje de bono por años
    bono_antiguedad ba ON TRUNC(MONTHS_BETWEEN(SYSDATE, t.fecing) / 12) 
                          BETWEEN ba.limite_inferior AND ba.limite_superior
WHERE
    -- Filtro 1: Descuento de salud superior al 4%
    i.porc_descto_isapre > 4
    -- Filtro 2: Menos de 50 años (uso paramétrico de fechas)
    AND TRUNC(MONTHS_BETWEEN(SYSDATE, t.fecnac) / 12) < 50
ORDER BY t.numrut;

-- Consulta para visualizar los datos de la vista
SELECT * FROM V_BONIFICACIONES_SIMULADAS;