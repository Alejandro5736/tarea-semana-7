-- Inserción de los datos simulados en la tabla de detalle (Criterio 5)
INSERT INTO detalle_bonificaciones_trabajador (
    num,
    rut,
    nombre_trabajador,
    sueldo_base,
    num_ticket,
    direccion,
    sistema_salud,
    monto,
    bonif_x_ticket,
    simulacion_x_ticket,
    simulacion_antiguedad
)
SELECT
    seq_det_bonif.NEXTVAL, -- Uso de la secuencia con el incremento correcto
    v.numrut || '-' || v.dvrut AS rut,
    v.nombre || ' ' || v.appaterno || ' ' || v.apmaterno AS nombre_trabajador,
    TO_CHAR(v.sueldo_base, 'FM999G999G999') AS sueldo_base_formateado,
    NVL(TO_CHAR(v.nro_ticket), 'No hay info') AS num_ticket, -- Muestra 'No hay info' si no hay ticket
    v.direccion,
    v.sistema_salud,
    NVL(TO_CHAR(v.monto, 'FM999G999G999'), 'No hay info') AS monto_formateado, -- Muestra 'No hay info' si no hay monto
    TO_CHAR(v.bonif_x_ticket, 'FM999G999G999') AS bonif_x_ticket_formateado,
    v.simulacion_x_ticket,
    v.simulacion_antiguedad
FROM
    V_BONIFICACIONES_SIMULADAS v;

COMMIT;

-- Verificación de la inserción final
SELECT * FROM detalle_bonificaciones_trabajador;