-- Borrar índices si existen (opcional, si los estás recreando)
DROP INDEX idx_trabajador_apmaterno;
DROP INDEX idx_trabajador_apmaterno_upper;

-- Criterio 4: Crear índice estándar en apmaterno
CREATE INDEX idx_trabajador_apmaterno 
ON trabajador(apmaterno);

-- Criterio 4: Crear índice basado en función para búsquedas con UPPER()
CREATE INDEX idx_trabajador_apmaterno_upper 
ON trabajador(UPPER(apmaterno));

-- Verificar los índices creados:
SELECT index_name, index_type, table_name FROM user_indexes WHERE table_name = 'TRABAJADOR';