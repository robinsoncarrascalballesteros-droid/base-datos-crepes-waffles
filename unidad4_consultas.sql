USE crepes_waffles_u4;

-- 1. Vista detallada de las operaciones
SELECT p.id_pedido,p.fecha,p.canal,s.nombre AS sucursal,
       c.nombre AS cliente,pr.nombre AS producto,
       d.cantidad,d.precio_unitario,d.subtotal
FROM pedidos p
JOIN clientes c ON p.id_cliente=c.id_cliente
JOIN sucursales s ON p.id_sucursal=s.id_sucursal
JOIN detalle_pedido d ON p.id_pedido=d.id_pedido
JOIN productos pr ON d.id_producto=pr.id_producto
ORDER BY p.id_pedido,d.id_detalle;

-- 2. Ventas y pedidos por canal
SELECT p.canal,COUNT(DISTINCT p.id_pedido) AS pedidos,
       SUM(d.cantidad) AS unidades,SUM(d.subtotal) AS ventas
FROM pedidos p
JOIN detalle_pedido d ON p.id_pedido=d.id_pedido
GROUP BY p.canal
ORDER BY ventas DESC;

-- 3. Diez productos con mayor cantidad vendida
SELECT pr.id_producto,pr.nombre,SUM(d.cantidad) AS unidades,
       SUM(d.subtotal) AS ventas
FROM productos pr
JOIN detalle_pedido d ON pr.id_producto=d.id_producto
GROUP BY pr.id_producto,pr.nombre
ORDER BY unidades DESC,ventas DESC
LIMIT 10;

-- 4. Ventas por categoría
SELECT ca.nombre AS categoria,SUM(d.cantidad) AS unidades,
       SUM(d.subtotal) AS ventas
FROM categorias ca
JOIN productos pr ON ca.id_categoria=pr.id_categoria
JOIN detalle_pedido d ON pr.id_producto=d.id_producto
GROUP BY ca.id_categoria,ca.nombre
ORDER BY ventas DESC;

-- 5. Diez clientes con mayores compras
SELECT c.id_cliente,c.nombre,COUNT(DISTINCT p.id_pedido) AS pedidos,
       SUM(d.subtotal) AS compras
FROM clientes c
JOIN pedidos p ON c.id_cliente=p.id_cliente
JOIN detalle_pedido d ON p.id_pedido=d.id_pedido
GROUP BY c.id_cliente,c.nombre
ORDER BY compras DESC
LIMIT 10;

-- 6. Ventas por sucursal
SELECT s.nombre,s.ciudad,COUNT(DISTINCT p.id_pedido) AS pedidos,
       SUM(d.subtotal) AS ventas
FROM sucursales s
JOIN pedidos p ON s.id_sucursal=p.id_sucursal
JOIN detalle_pedido d ON p.id_pedido=d.id_pedido
GROUP BY s.id_sucursal,s.nombre,s.ciudad
ORDER BY ventas DESC;

-- 7. Pagos por método
SELECT metodo,COUNT(*) AS transacciones,SUM(valor) AS valor_total
FROM pagos
GROUP BY metodo
ORDER BY valor_total DESC;

-- 8. Ventas mensuales
SELECT DATE_FORMAT(p.fecha,'%Y-%m') AS mes,
       COUNT(DISTINCT p.id_pedido) AS pedidos,
       SUM(d.subtotal) AS ventas
FROM pedidos p
JOIN detalle_pedido d ON p.id_pedido=d.id_pedido
GROUP BY DATE_FORMAT(p.fecha,'%Y-%m')
ORDER BY mes;

