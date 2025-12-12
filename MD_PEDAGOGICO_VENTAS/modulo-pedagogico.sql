create database modulo_pedagogico;
use modulo_pedagogico;
CREATE TABLE usuarios (
	usuario_id INT,
    usuario_nombre VARCHAR(100)
);
CREATE TABLE tareas_aprendizaje (
    aprendi_id INT,
    aprendi_titulo VARCHAR(100),
    aprendi_descripcion VARCHAR(200),
    aprendi_fecha_asignacion DATE,
    aprendi_fecha_limite DATE,
    fk_usuario_tareaaprendizaje INT
);
CREATE TABLE asignacion_tareas (
    tareas_id INT,
    tareas_estado VARCHAR(20),
    tareas_fecha_entrega DATE,
    tareas_calificacion DECIMAL(3,1),
    fk_usuario_asignaciontarea INT,
    fk_asignaciontarea_tareaaprendizaje INT
);
    


