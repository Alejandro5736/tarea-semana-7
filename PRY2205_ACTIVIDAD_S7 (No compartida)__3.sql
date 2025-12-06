-- Criterio 2: Crear sinónimos privados
CREATE SYNONYM t
FOR trabajador;

CREATE SYNONYM ba
FOR bono_antiguedad;

CREATE SYNONYM tc
FOR tickets_concierto;

-- Verificar los sinónimos creados:
SELECT synonym_name, table_name FROM user_synonyms;