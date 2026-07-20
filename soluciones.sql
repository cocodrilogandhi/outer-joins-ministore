-- ══════════════════════════════════════════
-- MiniStore — Soluciones con Outer JOINs
-- Autor: Juan Manuel Márquez
-- Fecha: 20/07/2026
-- ══════════════════════════════════════════

-- ── CONSULTA 1: LEFT JOIN ─────────────────
-- Muestra todos los productos y sus ventas asociadas.
-- Los productos nunca vendidos tienen NULL en las columnas de ventas.
SELECT p.producto_id,
       p.nombre,
       p.categoria,
       p.precio,
       v.venta_id,
       v.cliente_id,
       v.cantidad,
       v.fecha_venta
FROM productos p
LEFT JOIN ventas v ON p.producto_id = v.producto_id
ORDER BY p.producto_id, v.venta_id;

-- Filtro de auditoría: únicamente los productos nunca vendidos.
SELECT p.producto_id,
       p.nombre,
       p.categoria,
       p.precio
FROM productos p
LEFT JOIN ventas v ON p.producto_id = v.producto_id
WHERE v.venta_id IS NULL
ORDER BY p.producto_id;

-- ── CONSULTA 2: RIGHT JOIN ────────────────
-- Conserva todas las ventas porque ventas es la tabla de la derecha.
-- El filtro aísla las ventas cuyo producto no existe en el catálogo.
SELECT v.venta_id,
       v.producto_id AS producto_id_venta,
       v.cliente_id,
       v.cantidad,
       v.fecha_venta,
       p.producto_id AS producto_id_catalogo,
       p.nombre
FROM productos p
RIGHT JOIN ventas v ON p.producto_id = v.producto_id
WHERE p.producto_id IS NULL
ORDER BY v.venta_id;

-- ── CONSULTA 3: FULL OUTER JOIN ───────────
-- Vista completa: conserva todos los productos y todas las ventas.
SELECT p.producto_id AS producto_id_catalogo,
       p.nombre,
       p.categoria,
       p.precio,
       v.venta_id,
       v.producto_id AS producto_id_venta,
       v.cliente_id,
       v.cantidad,
       v.fecha_venta,
       CASE
           WHEN v.venta_id IS NULL THEN 'Producto sin ventas'
           WHEN p.producto_id IS NULL THEN 'Venta sin producto'
           ELSE 'Coincidencia correcta'
       END AS estado_auditoria
FROM productos p
FULL OUTER JOIN ventas v ON p.producto_id = v.producto_id
ORDER BY COALESCE(p.producto_id, v.producto_id), v.venta_id;

-- Para aislar solamente las anomalías en la Consulta 3, se puede agregar:
-- WHERE v.venta_id IS NULL OR p.producto_id IS NULL
