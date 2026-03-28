-- =========================================
-- PRUEBAS DE CALIDAD DE DATOS
-- =========================================
USE jardineria_staging;
-- 1. Verificar registros nulos
SELECT * 
FROM stg_cliente
WHERE nombreCliente IS NULL;

SELECT * 
FROM stg_producto
WHERE nombre IS NULL;

-- 2. Verificar duplicados (IMPORTANTE: ya tienes duplicados en stg_ventas)
SELECT codigoPedido, codigoProducto, COUNT(*) 
FROM stg_ventas
GROUP BY codigoPedido, codigoProducto
HAVING COUNT(*) > 1;

-- 3. Verificar consistencia de totales
SELECT *,
       (cantidad * precioUnidad) AS total_calculado
FROM stg_ventas
WHERE total <> (cantidad * precioUnidad);

-- 4. Verificar integridad referencial
SELECT v.codigoCliente
FROM stg_ventas v
LEFT JOIN stg_cliente c 
ON v.codigoCliente = c.codigoCliente
WHERE c.codigoCliente IS NULL;

-- 5. Verificar valores negativos o inválidos
SELECT *
FROM stg_ventas
WHERE cantidad <= 0 OR precioUnidad <= 0;

-- 6. Conteo de registros (comparación origen vs staging)
SELECT COUNT(*) AS total_stg_ventas FROM stg_ventas;