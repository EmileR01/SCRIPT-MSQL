-- Tabla: lotes_corrales (Ubicación de los porcinos)
CREATE TABLE IF NOT EXISTS `lotes_corrales` (
  `id_lote` INT NOT NULL AUTO_INCREMENT,
  `nombre_lote` VARCHAR(50) NOT NULL,
  `capacidad_maxima` INT NOT NULL,
  `zona` ENUM('Maternidad', 'Precebo', 'Levante', 'Ceba', 'Cuarentena') NOT NULL,
  PRIMARY KEY (`id_lote`)
) ENGINE = InnoDB;

-- Tabla: porcinos (Entidad principal: El animal)
CREATE TABLE IF NOT EXISTS `porcinos` (
  `id_porcino` INT NOT NULL AUTO_INCREMENT,
  `codigo_arete` VARCHAR(20) NOT NULL UNIQUE, -- Identificador único físico del animal
  `id_lote` INT NOT NULL, -- FK de lotes_corrales
  `fecha_nacimiento` DATE NOT NULL,
  `peso_inicial_nacer` DECIMAL(4,2) NULL,
  `sexo` ENUM('Macho', 'Hembra') NOT NULL,
  `raza` VARCHAR(50) NULL,
  `etapa_productiva` ENUM('Lactancia', 'Precebo', 'Levante', 'Ceba', 'Reemplazo', 'Gestacion', 'Reproductor') NOT NULL,
  `estado_salud` ENUM('Sano', 'Enfermo', 'En Tratamiento', 'Observacion') NOT NULL DEFAULT 'Sano',
  `estado_general` ENUM('Activo', 'Vendido', 'Muerto', 'Descarte') NOT NULL DEFAULT 'Activo',
  
  PRIMARY KEY (`id_porcino`),
  
  -- RELACIÓN 1:N con lotes_corrales (Un lote tiene muchos porcinos)
  FOREIGN KEY (`id_lote`) REFERENCES `lotes_corrales`(`id_lote`)
) ENGINE = InnoDB;


-- Tabla: registros_peso (Control de crecimiento)
CREATE TABLE IF NOT EXISTS `registros_peso` (
  `id_peso` INT NOT NULL AUTO_INCREMENT,
  `id_porcino` INT NOT NULL, -- FK de porcinos
  `id_usuario` INT NOT NULL, -- FK de usuarios (Quién pesó: Cuidador/Aprendiz)
  `fecha_registro` DATETIME NOT NULL,
  `peso_kg` DECIMAL(6,2) NOT NULL,
  `observaciones` TEXT NULL,
  
  PRIMARY KEY (`id_peso`),
  
  -- RELACIÓN 1:N con porcinos (Un porcino tiene muchos registros)
  FOREIGN KEY (`id_porcino`) REFERENCES `porcinos`(`id_porcino`),
  
  -- RELACIÓN 1:N con usuarios (Un usuario registra muchos pesos)
  FOREIGN KEY (`id_usuario`) REFERENCES `usuarios`(`id_usuario`)
) ENGINE = InnoDB;

-- Tabla: eventos_sanitarios (Diagnósticos, síntomas y tratamientos)
CREATE TABLE IF NOT EXISTS `eventos_sanitarios` (
  `id_sanitario` INT NOT NULL AUTO_INCREMENT,
  `id_porcino` INT NOT NULL, -- FK de porcinos
  `id_veterinario` INT NOT NULL, -- FK de usuarios (Rol Veterinario)
  `fecha_evento` DATETIME NOT NULL,
  `tipo_evento` ENUM('Diagnostico', 'Tratamiento', 'Sintoma', 'Reporte_Cuidador') NOT NULL,
  `descripcion_diagnostico` TEXT NULL,
  `descripcion_tratamiento` TEXT NULL,
  `observaciones_clinicas` TEXT NULL,
  
  PRIMARY KEY (`id_sanitario`),
  
  -- RELACIÓN 1:N con porcinos
  FOREIGN KEY (`id_porcino`) REFERENCES `porcinos`(`id_porcino`),
  
  -- RELACIÓN 1:N con usuarios (El veterinario a cargo)
  FOREIGN KEY (`id_veterinario`) REFERENCES `usuarios`(`id_usuario`)
) ENGINE = InnoDB;

-- Tabla: registros_vacunacion (Control de vacunas y medicamentos)
CREATE TABLE IF NOT EXISTS `registros_vacunacion` (
  `id_vacunacion` INT NOT NULL AUTO_INCREMENT,
  `id_porcino` INT NOT NULL, -- FK de porcinos
  `id_usuario_aplicador` INT NOT NULL, -- FK de usuarios (Quién aplicó: Veterinario/Cuidador)
  `id_insumo_vacuna` INT NOT NULL, -- FK de insumos (Si creas la tabla insumos, si no usa VARCHAR)
  `fecha_hora_aplicacion` DATETIME NOT NULL,
  `nombre_medicamento_vacuna` VARCHAR(100) NOT NULL, -- Usado como FALLBACK si no hay tabla 'insumos'
  `dosis_administrada` DECIMAL(6,2) NOT NULL,
  `via_administracion` VARCHAR(50) NULL,
  
  PRIMARY KEY (`id_vacunacion`),
  
  -- RELACIÓN 1:N con porcinos
  FOREIGN KEY (`id_porcino`) REFERENCES `porcinos`(`id_porcino`),
  
  -- RELACIÓN 1:N con usuarios
  FOREIGN KEY (`id_usuario_aplicador`) REFERENCES `usuarios`(`id_usuario`)
  
  -- FALTARÍA la FK a la tabla INSUMOS, que se crea en el módulo de Inventario.
) ENGINE = InnoDB;


-- Tabla: eventos_reproductivos (Ciclo de la cerda)
CREATE TABLE IF NOT EXISTS `eventos_reproductivos` (
  `id_reproductivo` INT NOT NULL AUTO_INCREMENT,
  `id_cerda` INT NOT NULL, -- FK de porcinos (Hembra)
  `id_verraco` INT NULL, -- FK de porcinos (Macho, NULL si es IA)
  `id_tecnico_responsable` INT NOT NULL, -- FK de usuarios
  `tipo_evento` ENUM('Celo', 'Monta', 'Inseminacion', 'Confirmacion_Prenez', 'Parto', 'Destete') NOT NULL,
  `fecha_evento` DATE NOT NULL,
  `fecha_probable_parto` DATE NULL,
  `cantidad_crias_vivas` INT NULL, -- Solo en eventos tipo 'Parto'
  `cantidad_crias_muertas` INT NULL, -- Solo en eventos tipo 'Parto'
  
  PRIMARY KEY (`id_reproductivo`),
  
  -- RELACIÓN 1:N con porcinos (La madre)
  FOREIGN KEY (`id_cerda`) REFERENCES `porcinos`(`id_porcino`),
  
  -- RELACIÓN 1:N con porcinos (El padre)
  FOREIGN KEY (`id_verraco`) REFERENCES `porcinos`(`id_porcino`),
  
  -- RELACIÓN 1:N con usuarios
  FOREIGN KEY (`id_tecnico_responsable`) REFERENCES `usuarios`(`id_usuario`)
) ENGINE = InnoDB;


-- Tabla: eventos_muerte
CREATE TABLE IF NOT EXISTS `eventos_muerte` (
  `id_muerte` INT NOT NULL AUTO_INCREMENT,
  `id_porcino` INT NOT NULL UNIQUE, -- FK de porcinos (UNIQUE para garantizar que solo muera una vez)
  `id_usuario_reporta` INT NOT NULL, -- FK de usuarios
  `fecha_muerte` DATETIME NOT NULL,
  `causa_confirmada` VARCHAR(255) NULL,
  `causa_observada` VARCHAR(255) NULL,
  
  PRIMARY KEY (`id_muerte`),
  
  -- RELACIÓN 1:1 con porcinos (Con restricción UNIQUE)
  FOREIGN KEY (`id_porcino`) REFERENCES `porcinos`(`id_porcino`),
  
  -- RELACIÓN 1:N con usuarios
  FOREIGN KEY (`id_usuario_reporta`) REFERENCES `usuarios`(`id_usuario`)
) ENGINE = InnoDB;

-- Tabla: ventas_porcinos
CREATE TABLE IF NOT EXISTS `ventas_porcinos` (
  `id_venta_porcino` INT NOT NULL AUTO_INCREMENT,
  `id_porcino` INT NOT NULL UNIQUE, -- FK de porcinos (UNIQUE para garantizar que solo se venda una vez)
  `id_vendedor` INT NOT NULL, -- FK de usuarios
  `fecha_venta` DATETIME NOT NULL,
  `peso_final_kg` DECIMAL(6,2) NOT NULL,
  `precio_total` DECIMAL(12,2) NOT NULL,
  `datos_comprador` VARCHAR(255) NULL,
  
  PRIMARY KEY (`id_venta_porcino`),
  
  -- RELACIÓN 1:1 con porcinos (Con restricción UNIQUE)
  FOREIGN KEY (`id_porcino`) REFERENCES `porcinos`(`id_porcino`),
  
  -- RELACIÓN 1:N con usuarios
  FOREIGN KEY (`id_vendedor`) REFERENCES `usuarios`(`id_usuario`)
) ENGINE = InnoDB;
