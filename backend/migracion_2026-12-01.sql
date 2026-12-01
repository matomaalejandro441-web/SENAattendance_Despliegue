-- Migración para la base de datos ya desplegada (TiDB / MySQL)
-- Ejecutar UNA sola vez sobre la base existente.

-- 1. Estado de la ficha (activar / desactivar)
ALTER TABLE Fichas
    ADD COLUMN Es_Fic TINYINT(1) NOT NULL DEFAULT 1;

-- 2. Nuevos tipos de notificación (riesgo antes de la deserción)
ALTER TABLE Notificacion
    MODIFY COLUMN Tip_Not ENUM(
        'ADVERTENCIA_ACUMULADO',
        'DESERCION_RACHA',
        'LISTA_NO_LLAMADA',
        'RIESGO_ACUMULADO',
        'RIESGO_RACHA'
    ) NOT NULL;
