-- ============================================
-- BASE DE DATOS INSTITUCIONAL DE TUTORÍAS
-- Sistema de gestión de tutorías académicas para la UTS
-- ============================================

-- Crear base de datos
DROP DATABASE IF EXISTS sistema_tutorias;
CREATE DATABASE sistema_tutorias CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sistema_tutorias;

-- ============================================
-- TABLAS DE JERARQUÍA ACADÉMICA
-- ============================================

-- Tabla: Facultades
CREATE TABLE facultades (
    id_facultad INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activa BOOLEAN DEFAULT TRUE,
    INDEX idx_activa (activa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: Departamentos
CREATE TABLE departamentos (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT,
    tipo ENUM('Ciencias_Basicas', 'Humanidades', 'Especializado') NOT NULL,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    INDEX idx_tipo (tipo),
    INDEX idx_activo (activo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: Programas
CREATE TABLE programas (
    id_programa INT AUTO_INCREMENT PRIMARY KEY,
    id_facultad INT NOT NULL,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(150) NOT NULL,
    nivel ENUM('Tecnologico', 'Ingenieria') NOT NULL,
    duracion_semestres INT NOT NULL,
    descripcion TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_facultad) REFERENCES facultades(id_facultad) ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_facultad (id_facultad),
    INDEX idx_nivel (nivel),
    INDEX idx_activo (activo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: Materias
CREATE TABLE materias (
    id_materia INT AUTO_INCREMENT PRIMARY KEY,
    id_departamento INT NOT NULL,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(150) NOT NULL,
    creditos INT NOT NULL,
    tipo ENUM('Unica', 'Transversal') NOT NULL,
    descripcion TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activa BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_departamento) REFERENCES departamentos(id_departamento) ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_departamento (id_departamento),
    INDEX idx_tipo (tipo),
    INDEX idx_activa (activa)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: Programa_Materia (Relación muchos a muchos)
CREATE TABLE programa_materia (
    id_programa_materia INT AUTO_INCREMENT PRIMARY KEY,
    id_programa INT NOT NULL,
    id_materia INT NOT NULL,
    semestre INT NOT NULL,
    prerequisitos TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_programa) REFERENCES programas(id_programa) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_materia) REFERENCES materias(id_materia) ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE KEY uk_programa_materia (id_programa, id_materia),
    INDEX idx_semestre (semestre)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABLAS DE USUARIOS
-- ============================================

-- Tabla: Estudiantes
CREATE TABLE estudiantes (
    id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
    numero_documento VARCHAR(20) NOT NULL UNIQUE,
    tipo_documento ENUM('CC', 'CE', 'PA') NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    id_programa INT NOT NULL,
    semestre_actual INT,
    fecha_ingreso DATE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_programa) REFERENCES programas(id_programa) ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_programa (id_programa),
    INDEX idx_activo (activo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: Profesores
CREATE TABLE profesores (
    id_profesor INT AUTO_INCREMENT PRIMARY KEY,
    numero_documento VARCHAR(20) NOT NULL UNIQUE,
    tipo_documento ENUM('CC', 'CE', 'PA') NOT NULL,
    nombres VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    id_departamento INT NOT NULL,
    fecha_ingreso DATE,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_departamento) REFERENCES departamentos(id_departamento) ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX idx_departamento (id_departamento),
    INDEX idx_activo (activo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: Profesor_Materia (Relación muchos a muchos)
CREATE TABLE profesor_materia (
    id_profesor_materia INT AUTO_INCREMENT PRIMARY KEY,
    id_profesor INT NOT NULL,
    id_materia INT NOT NULL,
    fecha_asignacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_profesor) REFERENCES profesores(id_profesor) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_materia) REFERENCES materias(id_materia) ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE KEY uk_profesor_materia (id_profesor, id_materia),
    INDEX idx_activo (activo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABLAS DE ESPACIOS Y HORARIOS
-- ============================================

-- Tabla: Espacios Físicos
CREATE TABLE espacios_fisicos (
    id_espacio INT AUTO_INCREMENT PRIMARY KEY,
    codigo VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    tipo ENUM('Aula', 'Laboratorio', 'Sala_Estudio', 'Auditorio', 'Otro') NOT NULL,
    capacidad INT NOT NULL,
    ubicacion VARCHAR(200),
    descripcion TEXT,
    equipamiento TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    INDEX idx_tipo (tipo),
    INDEX idx_activo (activo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: Franjas Horarias
CREATE TABLE franjas_horarias (
    id_franja INT AUTO_INCREMENT PRIMARY KEY,
    dia_semana ENUM('Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo') NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uk_franja (dia_semana, hora_inicio, hora_fin),
    INDEX idx_dia (dia_semana)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABLAS DE TUTORÍAS
-- ============================================

-- Tabla: Tutorías
CREATE TABLE tutorias (
    id_tutoria INT AUTO_INCREMENT PRIMARY KEY,
    id_profesor INT NOT NULL,
    id_materia INT NOT NULL,
    id_espacio INT NOT NULL,
    id_franja INT NOT NULL,
    fecha DATE NOT NULL,
    cupo_maximo INT NOT NULL DEFAULT 10,
    cupo_actual INT DEFAULT 0,
    estado ENUM('Programada', 'En_Curso', 'Finalizada', 'Cancelada') DEFAULT 'Programada',
    tema TEXT,
    descripcion TEXT,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (id_profesor) REFERENCES profesores(id_profesor) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_materia) REFERENCES materias(id_materia) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_espacio) REFERENCES espacios_fisicos(id_espacio) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (id_franja) REFERENCES franjas_horarias(id_franja) ON DELETE RESTRICT ON UPDATE CASCADE,
    UNIQUE KEY uk_profesor_fecha_franja (id_profesor, fecha, id_franja),
    INDEX idx_profesor (id_profesor),
    INDEX idx_materia (id_materia),
    INDEX idx_fecha (fecha),
    INDEX idx_estado (estado),
    CHECK (cupo_actual <= cupo_maximo)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: Inscripciones de Tutoría
CREATE TABLE inscripciones_tutoria (
    id_inscripcion INT AUTO_INCREMENT PRIMARY KEY,
    id_tutoria INT NOT NULL,
    id_estudiante INT NOT NULL,
    fecha_inscripcion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado ENUM('Inscrito', 'Cancelado', 'Asistio', 'No_Asistio') DEFAULT 'Inscrito',
    motivo_cancelacion TEXT,
    fecha_cancelacion TIMESTAMP NULL,
    FOREIGN KEY (id_tutoria) REFERENCES tutorias(id_tutoria) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante) ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE KEY uk_tutoria_estudiante (id_tutoria, id_estudiante),
    INDEX idx_estado (estado),
    INDEX idx_fecha_inscripcion (fecha_inscripcion)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: Asistencias de Estudiantes
CREATE TABLE asistencias (
    id_asistencia INT AUTO_INCREMENT PRIMARY KEY,
    id_tutoria INT NOT NULL,
    id_estudiante INT NOT NULL,
    asistio BOOLEAN NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    registrado_por INT NOT NULL,
    observaciones TEXT,
    FOREIGN KEY (id_tutoria) REFERENCES tutorias(id_tutoria) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (registrado_por) REFERENCES profesores(id_profesor) ON DELETE RESTRICT ON UPDATE CASCADE,
    UNIQUE KEY uk_tutoria_estudiante_asistencia (id_tutoria, id_estudiante),
    INDEX idx_asistio (asistio),
    INDEX idx_fecha_registro (fecha_registro)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: Asistencias de Tutores
CREATE TABLE asistencia_tutor (
    id_asistencia_tutor INT AUTO_INCREMENT PRIMARY KEY,
    id_tutoria INT NOT NULL,
    id_profesor INT NOT NULL,
    asistio BOOLEAN NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    registrado_por INT NOT NULL,
    observaciones TEXT,
    FOREIGN KEY (id_tutoria) REFERENCES tutorias(id_tutoria) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_profesor) REFERENCES profesores(id_profesor) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (registrado_por) REFERENCES profesores(id_profesor) ON DELETE RESTRICT ON UPDATE CASCADE,
    UNIQUE KEY uk_tutoria_profesor_asistencia (id_tutoria, id_profesor),
    INDEX idx_asistio (asistio),
    INDEX idx_fecha_registro (fecha_registro)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Tabla: Comentarios de Tutoría
CREATE TABLE comentarios_tutoria (
    id_comentario INT AUTO_INCREMENT PRIMARY KEY,
    id_tutoria INT NOT NULL,
    id_profesor INT NOT NULL,
    id_estudiante INT NULL,
    comentario TEXT NOT NULL,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tipo ENUM('General', 'Estudiante_Especifico') DEFAULT 'General',
    FOREIGN KEY (id_tutoria) REFERENCES tutorias(id_tutoria) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_profesor) REFERENCES profesores(id_profesor) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante) ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX idx_tipo (tipo),
    INDEX idx_fecha_creacion (fecha_creacion)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABLAS DE AUDITORÍA
-- ============================================

-- Tabla: Historial de Cambios
CREATE TABLE historial_cambios (
    id_historial INT AUTO_INCREMENT PRIMARY KEY,
    tabla_afectada VARCHAR(50) NOT NULL,
    id_registro INT NOT NULL,
    accion ENUM('INSERT', 'UPDATE', 'DELETE') NOT NULL,
    datos_anteriores JSON,
    datos_nuevos JSON,
    usuario VARCHAR(100),
    fecha_cambio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_tabla (tabla_afectada),
    INDEX idx_fecha (fecha_cambio),
    INDEX idx_accion (accion)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TRIGGERS
-- ============================================

-- Trigger: Actualizar cupo_actual al insertar inscripción
DELIMITER //
CREATE TRIGGER tr_inscripcion_insert
AFTER INSERT ON inscripciones_tutoria
FOR EACH ROW
BEGIN
    UPDATE tutorias 
    SET cupo_actual = cupo_actual + 1 
    WHERE id_tutoria = NEW.id_tutoria;
END//
DELIMITER ;

-- Trigger: Actualizar cupo_actual al cancelar inscripción
DELIMITER //
CREATE TRIGGER tr_inscripcion_cancelar
AFTER UPDATE ON inscripciones_tutoria
FOR EACH ROW
BEGIN
    IF NEW.estado = 'Cancelado' AND OLD.estado != 'Cancelado' THEN
        UPDATE tutorias 
        SET cupo_actual = cupo_actual - 1 
        WHERE id_tutoria = NEW.id_tutoria;
    END IF;
END//
DELIMITER ;

-- Trigger: Actualizar estado de inscripción cuando se registra asistencia
DELIMITER //
CREATE TRIGGER tr_asistencia_registrada
AFTER INSERT ON asistencias
FOR EACH ROW
BEGIN
    UPDATE inscripciones_tutoria
    SET estado = IF(NEW.asistio = TRUE, 'Asistio', 'No_Asistio')
    WHERE id_tutoria = NEW.id_tutoria 
    AND id_estudiante = NEW.id_estudiante;
END//
DELIMITER ;

-- ============================================
-- VISTAS 
-- ============================================

-- Vista: Tutorías con información completa
CREATE VIEW v_tutorias_completas AS
SELECT 
    t.id_tutoria,
    t.fecha,
    CONCAT(p.nombres, ' ', p.apellidos) AS profesor,
    m.nombre AS materia,
    e.nombre AS espacio,
    f.dia_semana,
    f.hora_inicio,
    f.hora_fin,
    t.cupo_maximo,
    t.cupo_actual,
    (t.cupo_maximo - t.cupo_actual) AS cupos_disponibles,
    t.estado,
    t.tema
FROM tutorias t
INNER JOIN profesores p ON t.id_profesor = p.id_profesor
INNER JOIN materias m ON t.id_materia = m.id_materia
INNER JOIN espacios_fisicos e ON t.id_espacio = e.id_espacio
INNER JOIN franjas_horarias f ON t.id_franja = f.id_franja;

-- Vista: Estudiantes con sus programas
CREATE VIEW v_estudiantes_programas AS
SELECT 
    e.id_estudiante,
    e.numero_documento,
    CONCAT(e.nombres, ' ', e.apellidos) AS nombre_completo,
    e.email,
    pr.nombre AS programa,
    pr.nivel,
    e.semestre_actual,
    e.activo
FROM estudiantes e
INNER JOIN programas pr ON e.id_programa = pr.id_programa;

-- Vista: Tutorías disponibles (con cupos)
CREATE VIEW v_tutorias_disponibles AS
SELECT 
    t.id_tutoria,
    t.fecha,
    CONCAT(p.nombres, ' ', p.apellidos) AS profesor,
    m.nombre AS materia,
    e.nombre AS espacio,
    f.dia_semana,
    f.hora_inicio,
    f.hora_fin,
    (t.cupo_maximo - t.cupo_actual) AS cupos_disponibles,
    t.estado
FROM tutorias t
INNER JOIN profesores p ON t.id_profesor = p.id_profesor
INNER JOIN materias m ON t.id_materia = m.id_materia
INNER JOIN espacios_fisicos e ON t.id_espacio = e.id_espacio
INNER JOIN franjas_horarias f ON t.id_franja = f.id_franja
WHERE t.estado = 'Programada' 
AND (t.cupo_maximo - t.cupo_actual) > 0
AND t.fecha >= CURDATE();

