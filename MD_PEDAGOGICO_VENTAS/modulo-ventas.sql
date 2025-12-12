CREATE DATABASE modulo_ventas;
USE modulo_ventas;
CREATE TABLE usuarios (
    usuario_id INT AUTO_INCREMENT,
    usuario_nombre VARCHAR(100),
    usuario_correo VARCHAR(100),

    PRIMARY KEY (usuario_id)
);
CREATE TABLE productos_tienda (
    produc_id INT AUTO_INCREMENT,
    produc_nombre VARCHAR(100) NOT NULL,
    produc_codigo_barras VARCHAR(50),
    produc_precio_venta DECIMAL(10,2) NOT NULL,
    produc_stock INT NOT NULL,

    PRIMARY KEY (produc_id)
);
CREATE TABLE ventas_tienda (
    ventas_id INT AUTO_INCREMENT,
    ventas_fecha DATE NOT NULL,
    ventas_total DECIMAL(12,2),
    ventas_metodo_pago ENUM('efectivo', 'transferencia'),

    fk_usuario_ventastienda INT,

    PRIMARY KEY (ventas_id),

    FOREIGN KEY (fk_usuario_ventastienda)
        REFERENCES usuarios(usuario_id)
);
CREATE TABLE detalle_venta_tienda (
    detalle_tienda_id INT AUTO_INCREMENT,
    detalle_tienda_cantidad INT NOT NULL,
    detalle_venta_precio DECIMAL(10,2) NOT NULL,

    fk_ventastienda_detalleventatienda INT,
    fk_detalleventa_productotienda INT,

    PRIMARY KEY (detalle_tienda_id),

    FOREIGN KEY (fk_ventastienda_detalleventatienda)
        REFERENCES ventas_tienda(ventas_id),

    FOREIGN KEY (fk_detalleventa_productotienda)
        REFERENCES productos_tienda(produc_id)
);


