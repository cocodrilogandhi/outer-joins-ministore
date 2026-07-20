# MiniStore — Práctica de Outer JOINs

Este repositorio contiene el esquema, los datos de prueba y las consultas para auditar la relación entre el catálogo de productos y el historial de ventas de MiniStore.

## Archivos

- `schema.sql`: crea las tablas `productos` y `ventas` y carga los datos de prueba.
- `soluciones.sql`: contiene las consultas con `LEFT JOIN`, `RIGHT JOIN` y `FULL OUTER JOIN`.

## 1. ¿Por qué se usó LEFT JOIN en la Consulta 1?

Se usó `LEFT JOIN` porque `productos` está a la izquierda y necesitamos conservar todos los productos, aunque no tengan ventas relacionadas. Un `INNER JOIN` mostraría solamente las coincidencias y eliminaría del resultado los productos 108, **Hub USB-C 7p**, y 109, **Parlante Bluetooth**, precisamente los casos que se quieren detectar.

La consulta completa devuelve 11 filas de asociación: los nueve productos están representados, pero los productos 101 y 102 aparecen dos veces porque cada uno tiene dos ventas. La consulta adicional con `WHERE v.venta_id IS NULL` aísla los dos productos nunca vendidos.

## 2. ¿Por qué se usó RIGHT JOIN en la Consulta 2?

En la consulta, `productos` es la tabla izquierda y `ventas` es la tabla derecha. `RIGHT JOIN` conserva todas las filas de `ventas`, incluso cuando no existe un producto coincidente. De esta manera aparece la venta 10, cuyo `producto_id` es 999 y no está registrado en el catálogo. El filtro `WHERE p.producto_id IS NULL` permite mostrar únicamente ese registro huérfano.

## 3. ¿Qué representan los valores NULL?

Los `NULL` indican que no se encontró una fila relacionada en la otra tabla.

- En la Consulta 1, que `venta_id` sea `NULL` para el producto 108 significa que ese producto existe en el catálogo, pero no tiene ninguna venta registrada.
- En la Consulta 2, que `p.producto_id` sea `NULL` para la venta 10 significa que la venta existe, pero su identificador 999 no coincide con ningún producto del catálogo. Esto puede señalar un error de carga o un catálogo incompleto.

## 4. ¿Cuándo se usaría FULL OUTER JOIN?

Usaría `FULL OUTER JOIN` para comparar dos fuentes sin perder registros de ninguna. Por ejemplo, al conciliar el catálogo del sistema de inventario con las ventas de una caja, permitiría detectar simultáneamente productos sin ventas, ventas de productos inexistentes y registros que coinciden correctamente. En este ejercicio, la columna `estado_auditoria` clasifica cada fila en una de esas tres situaciones.

## Ejecución

Ejemplo con PostgreSQL:

```bash
psql -d nombre_base -f schema.sql
psql -d nombre_base -f soluciones.sql
```

> Nota: MySQL no admite `FULL OUTER JOIN` directamente. En ese motor debe simularse combinando un `LEFT JOIN` y un `RIGHT JOIN` mediante `UNION`.
