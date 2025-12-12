use porci;

CREATE TABLE roles (
    -- Clave Primaria (PK)
    rol_id INT PRIMARY KEY AUTO_INCREMENT, 
    rol_nombre VARCHAR(50) NOT NULL UNIQUE, 
    rol_descripcion VARCHAR(255)
);

CREATE TABLE usuarios (
    usua_id INT PRIMARY KEY AUTO_INCREMENT, 
    usua_num_doc VARCHAR(20) NOT NULL UNIQUE,
    usua_nombres VARCHAR(50) NOT NULL,
    usua_apellidos VARCHAR(50) NOT NULL,
    usua_correo VARCHAR(100) NOT NULL UNIQUE,
    usua_telefono VARCHAR(20),
    usua_estado ENUM('activo', 'inactivo') NOT NULL,

    fk_rol_usuario INT NOT NULL,

    CONSTRAINT fk_usuarios_roles  
    FOREIGN KEY (fk_rol_usuario) 
    REFERENCES roles (rol_id)    
    ON DELETE RESTRICT           
    ON UPDATE CASCADE            
);

INSERT INTO roles (rol_nombre, rol_descripcion) VALUES 
('Administrador', 'Control total del sistema'),
('Empleado', 'Permisos de gestión'),
('Cliente', 'Permisos de solo lectura');

-- Luego se insertan los usuarios, usando los IDs de rol (1, 2, 3) en fk_rol_usuario
INSERT INTO usuarios (usua_num_doc, usua_nombres, usua_apellidos, usua_correo, usua_telefono, usua_estado, fk_rol_usuario) VALUES 
('1001', 'Ana', 'Gómez', 'ana@mail.com', '3001234567', 'activo', 1), -- Rol: Administrador
('1002', 'Juan', 'Pérez', 'juan@mail.com', '3007654321', 'activo', 2), -- Rol: Empleado
('1003', 'Sofía', 'Rodríguez', 'sofia@mail.com', '3015555555', 'activo', 3); -- Rol: Cliente

-- CONSULTA DE PRUEBA (Para ver que la conexión funciona)
SELECT
    u.usua_nombres,
    u.usua_apellidos,
    u.usua_correo,
    r.rol_nombre AS Nombre_del_Rol
FROM
    usuarios u
INNER JOIN
    roles r ON u.fk_rol_usuario = r.rol_id;
