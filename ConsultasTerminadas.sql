
INSERT INTO usuario (nombre, apellido, email, contrasenia, telefono, tipoUsuario, fechaRegistro) VALUES
('Carlos', 'Gómez', 'carlos@gmail.com', '1234', '111111111', 'cliente', NOW()),
('María', 'López', 'maria@gmail.com', 'abcd', '222222222', 'restaurante', NOW()),
('Lucía', 'Pérez', 'lucia@gmail.com', 'lucia123', '333333333', 'cliente', NOW()),
('Andrés', 'Ramos', 'andres@gmail.com', 'andrespass', '444444444', 'restaurante', NOW()),
('Admin', 'General', 'admin@poliya.com', 'admin', '555555555', 'admin', NOW());

INSERT INTO restaurante (idUsuario, nombre, descripcion, direccion, ciudad, telefono, horarioApertura, horarioCierre, estado, fechaRegistro) VALUES
(2, 'La Pizzería Italiana', 'Pizzas artesanales al estilo napolitano.', 'Av. San Martín 123', 'Buenos Aires', '114567890', '11:00:00', '23:00:00', 'activo', NOW()),
(4, 'BurgerLand', 'Hamburguesas caseras y papas fritas.', 'Calle 25 de Mayo 456', 'Córdoba', '115678901', '12:00:00', '00:00:00', 'activo', NOW());

INSERT INTO categoria (nombreCategoria) VALUES
('Pizzas'),
('Bebidas'),
('Hamburguesas'),
('Postres');

INSERT INTO producto (idRestaurante, idCategoria, nombre, descripcion, precio, imagen, disponible) VALUES
(1, 1, 'Pizza Margarita', 'Pizza con salsa de tomate, mozzarella y albahaca.', 2500, 'pizza_margarita.jpg', TRUE),
(1, 2, 'Gaseosa Cola 500ml', 'Bebida refrescante con gas.', 800, 'gaseosa_cola.jpg', TRUE),
(2, 3, 'Hamburguesa Clásica', 'Pan, carne, queso, lechuga y tomate.', 3000,'hamburguesa_clasica.jpg', TRUE),
(2, 4, 'Brownie con helado', 'Brownie de chocolate con una bocha de helado.', 1500, 'brownie_helado.jpg', TRUE);

INSERT INTO pedido 
(idUsuario, idRestaurante, fechaPedido, fechaEntrega, estado, total, metodoPago, direccionEntrega) VALUES
(1, 1, '2025-10-12 12:00:00', '2025-10-12 12:45:00', 'entregado', 3300, 'tarjeta', 'Calle Falsa 123'),
(2, 2, '2025-10-11 13:20:00', '2025-10-11 14:10:00', 'entregado', 4200, 'efectivo', 'Av. Central 456'),
(3, 2, '2025-10-12 19:30:00', '2025-10-12 20:05:00', 'entregado', 2800, 'tarjeta', 'Av. del Sol 789');

INSERT INTO detallepedido (idDetalle, idPedido, idProducto, cantidad, subtotal) VALUES
(1, 1, 1, 3, 2500),
(2, 2, 2, 4, 800),
(3, 3, 3, 1, 3000),
(4, 4, 4, 2, 1500);

INSERT INTO ingredientes (nombre, stock, stockMinimo, precio)
VALUES
('Pan de hamburguesa', 50, 20, 100.00),
('Carne vacuna', 25, 10, 350.00),
('Queso cheddar', 30, 15, 120.00),
('Lechuga', 40, 10, 50.00),
('Tomate', 35, 10, 80.00),
('Papas fritas', 100, 30, 150.00),
('Pollo grillado', 20, 10, 300.00),
('Pan de sándwich', 45, 15, 90.00),
('Cebolla caramelizada', 15, 5, 60.00),
('Manteca', 20, 25, 200.00);

INSERT INTO alerta_stock (idIngrediente, mensaje, fechaAlerta)
VALUES
(2, 'Stock bajo: Carne vacuna (25 unidades restantes, mínimo 30)', NOW()),
(3, 'Stock bajo: Queso cheddar (10 unidades restantes, mínimo 15)', NOW()),
(7, 'Stock bajo: Pollo grillado (8 unidades restantes, mínimo 10)', NOW());

DELIMITER //

CREATE TRIGGER verificarStock BEFORE INSERT ON detallepedido FOR EACH ROW
BEGIN
    DECLARE stock_actual INT;
	SELECT stock INTO stock_actual FROM producto WHERE idProducto = NEW.idProducto;
	IF stock_actual < NEW.cantidad THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = "Stock insuficiente";
    END IF;
END;
//
DELIMITER ;

DELIMITER //

CREATE TRIGGER restaurarStock AFTER UPDATE ON pedido FOR EACH ROW
BEGIN
    IF NEW.estado = "cancelado" AND OLD.estado != "cancelado" THEN
        UPDATE producto JOIN detallepedido d ON producto.idProducto = detallepedido.idProducto 
        SET producto.stock = producto.stock + detallepedido.cantidad WHERE d.idPedido = NEW.idPedido;
    END IF;
END;
//

DELIMITER ;

DELIMITER //
CREATE PROCEDURE MasVendidos(IN p_idRestaurante INT, IN p_fechaInicio DATETIME, IN p_fechaFin DATETIME)
BEGIN
    SELECT producto.nombre AS Producto, SUM(detallepedido.cantidad) AS cantidad_vendida,
        SUM(detallepedido.subtotal) AS ganancia_generada FROM detallepedido JOIN producto ON detallepedido.idProducto
        = producto.idProducto JOIN pedido ON detallepedido.idPedido = pedido.idPedido WHERE pedido.idRestaurante =
        p_idRestaurante AND pedido.fechaPedido BETWEEN p_fechaInicio AND p_fechaFin AND pedido.estado != "cancelado" 
        GROUP BY producto.idProducto ORDER BY cantidad_vendida DESC LIMIT 10;
END;
//
DELIMITER ;
CALL MasVendidos(2, '2025-10-20 12:00:00', '2025-10-21 12:00:00');
drop procedure MasVendidos;


DELIMITER //
CREATE PROCEDURE TiempoPromedioEspera(IN p_idRestaurante INT, IN p_mes CHAR(7)/*formato YYYY-MM*/ ,OUT p_promedio DOUBLE)
BEGIN
    SELECT ROUND(AVG(TIMESTAMPDIFF(MINUTE, pedido.fechaPedido, pedido.fechaEntrega)), 2) 
    INTO p_promedio FROM pedido WHERE pedido.idRestaurante = p_idRestaurante
	AND pedido.estado = 'entregado' AND pedido.fechaEntrega IS NOT NULL
    AND DATE_FORMAT(pedido.fechaPedido, '%Y-%m') = p_mes;
END;
//
DELIMITER ;
drop procedure TiempoPromedioEspera;
call TiempoPromedioEspera(1,"2025-10",promedio/*ME FALTO DECLARAR LA VARIABLE ESTA PARA Q FUNCIONE ACA*/);


DELIMITER //

CREATE EVENT IF NOT EXISTS EventoAlertaStock ON SCHEDULE EVERY 1 DAY STARTS TIMESTAMP(CURRENT_DATE, '06:00:00') DO
BEGIN
    INSERT INTO alerta_stock (idIngrediente, mensaje)
    SELECT idIngrediente, CONCAT('Stock bajo: ', nombre, ' (', stock, ' disponibles)') FROM ingredientes WHERE stock < stockMinimo
      AND idIngrediente NOT IN (SELECT idIngrediente FROM alerta_stock);
END;
//

DELIMITER ;

DELIMITER //

CREATE EVENT IF NOT EXISTS LimpiezaAlertas ON SCHEDULE EVERY 3 DAY
STARTS TIMESTAMP(CURRENT_DATE, '06:00:00')DO
BEGIN
    DELETE FROM alerta_stock WHERE idIngrediente IN (SELECT idIngrediente FROM ingredientes WHERE stock >= stockMinimo);
END;
//

DELIMITER ;

/*procedure para  reporte semanal punto f) de java*/
DELIMITER //
CREATE PROCEDURE GananciasSemanales(IN p_idRestaurante INT, IN p_fechaDesde DATE, IN p_fechaHasta DATE)
BEGIN
    SELECT CONCAT(YEAR(p.fechaPedido), '-', WEEK(p.fechaPedido, 1)) AS periodo_semana,
	SUM(p.total) AS monto_total FROM pedido p WHERE p.idRestaurante = p_idRestaurante
	AND p.fechaPedido BETWEEN p_fechaDesde AND p_fechaHasta AND p.estado = 'entregado'
    GROUP BY periodo_semana ORDER BY periodo_semana;
END;
//
DELIMITER ;