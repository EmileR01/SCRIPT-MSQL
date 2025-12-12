CREATE DATABASE inventarioDB;

USE inventarioDB;

CREATE TABLE consumos_granja (
    consu_id INT NOT NULL AUTO_INCREMENT,
    consu_fecha DATE NOT NULL,
    consu_cantidad DECIMAL(10,2) NOT NULL,
    consu_costo_calculado DECIMAL(10,2) NOT NULL,
    
    fk_porcino_consumogranja INT NOT NULL,
    fk_consumogranja_insumo INT NOT NULL,
    
    PRIMARY KEY (consu_id)
);

CREATE TABLE insumos (
    insu_id INT NOT NULL AUTO_INCREMENT,
    insu_nombre VARCHAR(100) NOT NULL,
    insu_tipo ENUM('Alimento','Medicamento','Material','Otro') NOT NULL,
    insu_medida VARCHAR(30) NOT NULL,
    insu_stock_actual DECIMAL(10,2) NOT NULL CHECK (insu_stock_actual >= 0),
    insu_costo DECIMAL(10,2) NOT NULL CHECK (insu_costo >= 0),

    fk_insumo_detallepedido INT,

    PRIMARY KEY (insu_id)
);

CREATE TABLE detalle_pedido (
    detalle_id INT NOT NULL AUTO_INCREMENT,
    detalle_cantidad DECIMAL(10,2) NOT NULL CHECK(detalle_cantidad > 0),
    detalle_precio_unitario DECIMAL(10,2) NOT NULL CHECK(detalle_precio_unitario > 0),

    fk_pedido_detallepedido INT NOT NULL,

    PRIMARY KEY (detalle_id)
);

CREATE TABLE pedidos (
    ped_id INT NOT NULL AUTO_INCREMENT,
    ped_fecha DATE NOT NULL,
    ped_total DECIMAL(12,2) NOT NULL CHECK(ped_total >= 0),
    ped_estado ENUM('Pendiente','Completado','Cancelado') NOT NULL,

    fk_proveedores_pedidos INT NOT NULL,

    PRIMARY KEY (ped_id)
);

CREATE TABLE proveedores (
    prove_id INT NOT NULL AUTO_INCREMENT,
    prove_nit VARCHAR(30) NOT NULL UNIQUE,
    prove_nombre_empresa VARCHAR(100) NOT NULL,
    prove_telefono VARCHAR(30),
    prove_direccion VARCHAR(100),
    prove_correo VARCHAR(100),

    PRIMARY KEY (prove_id)
);

