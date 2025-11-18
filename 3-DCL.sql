-- ============================================
-- BASE DE DATOS INSTITUCIONAL DE TUTORÍAS
-- Gestión de usuarios y permisos
-- ============================================

USE sistema_tutorias;

-- ============================================
-- CREACIÓN DE USUARIOS
-- ============================================

-- Usuario Administrador (acceso completo)
CREATE USER IF NOT EXISTS 'admin_tutorias'@'localhost' IDENTIFIED BY 'AdminTutorias2025!';
CREATE USER IF NOT EXISTS 'admin_tutorias'@'%' IDENTIFIED BY 'AdminTutorias2025!';

-- Usuario para aplicación web (lectura y escritura)
CREATE USER IF NOT EXISTS 'app_tutorias'@'localhost' IDENTIFIED BY 'AppTutorias2025!';
CREATE USER IF NOT EXISTS 'app_tutorias'@'%' IDENTIFIED BY 'AppTutorias2025!';

-- Usuario para estudiantes (solo lectura y operaciones específicas)
CREATE USER IF NOT EXISTS 'estudiante_tutorias'@'localhost' IDENTIFIED BY 'EstudianteTutorias2025!';
CREATE USER IF NOT EXISTS 'estudiante_tutorias'@'%' IDENTIFIED BY 'EstudianteTutorias2025!';

-- Usuario para profesores (lectura y escritura limitada)
CREATE USER IF NOT EXISTS 'profesor_tutorias'@'localhost' IDENTIFIED BY 'ProfesorTutorias2025!';
CREATE USER IF NOT EXISTS 'profesor_tutorias'@'%' IDENTIFIED BY 'ProfesorTutorias2025!';

-- Usuario para reportes (solo lectura)
CREATE USER IF NOT EXISTS 'reportes_tutorias'@'localhost' IDENTIFIED BY 'ReportesTutorias2025!';
CREATE USER IF NOT EXISTS 'reportes_tutorias'@'%' IDENTIFIED BY 'ReportesTutorias2025!';

-- ============================================
-- PERMISOS PARA ADMINISTRADOR
-- ============================================

-- Permisos completos para el administrador
GRANT ALL PRIVILEGES ON sistema_tutorias.* TO 'admin_tutorias'@'localhost';
GRANT ALL PRIVILEGES ON sistema_tutorias.* TO 'admin_tutorias'@'%';

-- ============================================
-- PERMISOS PARA APLICACIÓN WEB
-- ============================================

-- Permisos de lectura y escritura para la aplicación
GRANT SELECT, INSERT, UPDATE, DELETE ON sistema_tutorias.* TO 'app_tutorias'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON sistema_tutorias.* TO 'app_tutorias'@'%';

-- Permisos para ejecutar procedimientos almacenados (si se crean)
GRANT EXECUTE ON sistema_tutorias.* TO 'app_tutorias'@'localhost';
GRANT EXECUTE ON sistema_tutorias.* TO 'app_tutorias'@'%';

-- ============================================
-- PERMISOS PARA ESTUDIANTES
-- ============================================

-- Lectura de información general
GRANT SELECT ON sistema_tutorias.facultades TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.facultades TO 'estudiante_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.departamentos TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.departamentos TO 'estudiante_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.programas TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.programas TO 'estudiante_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.materias TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.materias TO 'estudiante_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.programa_materia TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.programa_materia TO 'estudiante_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.espacios_fisicos TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.espacios_fisicos TO 'estudiante_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.franjas_horarias TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.franjas_horarias TO 'estudiante_tutorias'@'%';

-- Lectura de tutorías disponibles
GRANT SELECT ON sistema_tutorias.tutorias TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.tutorias TO 'estudiante_tutorias'@'%';

-- Lectura y escritura de sus propias inscripciones
GRANT SELECT, INSERT, UPDATE ON sistema_tutorias.inscripciones_tutoria TO 'estudiante_tutorias'@'localhost';
GRANT SELECT, INSERT, UPDATE ON sistema_tutorias.inscripciones_tutoria TO 'estudiante_tutorias'@'%';

-- Lectura de sus propias asistencias
GRANT SELECT ON sistema_tutorias.asistencias TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.asistencias TO 'estudiante_tutorias'@'%';

-- Lectura de comentarios de tutorías
GRANT SELECT ON sistema_tutorias.comentarios_tutoria TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.comentarios_tutoria TO 'estudiante_tutorias'@'%';

-- Lectura de profesores (solo información pública)
GRANT SELECT (id_profesor, numero_documento, nombres, apellidos, email) ON sistema_tutorias.profesores TO 'estudiante_tutorias'@'localhost';
GRANT SELECT (id_profesor, numero_documento, nombres, apellidos, email) ON sistema_tutorias.profesores TO 'estudiante_tutorias'@'%';

-- Lectura de estudiantes (solo información pública)
GRANT SELECT (id_estudiante, numero_documento, nombres, apellidos, email) ON sistema_tutorias.estudiantes TO 'estudiante_tutorias'@'localhost';
GRANT SELECT (id_estudiante, numero_documento, nombres, apellidos, email) ON sistema_tutorias.estudiantes TO 'estudiante_tutorias'@'%';

-- Permisos para vistas
GRANT SELECT ON sistema_tutorias.v_tutorias_completas TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.v_tutorias_completas TO 'estudiante_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.v_tutorias_disponibles TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.v_tutorias_disponibles TO 'estudiante_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.v_estudiantes_programas TO 'estudiante_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.v_estudiantes_programas TO 'estudiante_tutorias'@'%';

-- ============================================
-- PERMISOS PARA PROFESORES
-- ============================================

-- Lectura de información general
GRANT SELECT ON sistema_tutorias.facultades TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.facultades TO 'profesor_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.departamentos TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.departamentos TO 'profesor_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.programas TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.programas TO 'profesor_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.materias TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.materias TO 'profesor_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.programa_materia TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.programa_materia TO 'profesor_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.espacios_fisicos TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.espacios_fisicos TO 'profesor_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.franjas_horarias TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.franjas_horarias TO 'profesor_tutorias'@'%';

-- Gestión completa de tutorías (crear, modificar, cancelar)
GRANT SELECT, INSERT, UPDATE ON sistema_tutorias.tutorias TO 'profesor_tutorias'@'localhost';
GRANT SELECT, INSERT, UPDATE ON sistema_tutorias.tutorias TO 'profesor_tutorias'@'%';

-- Lectura de inscripciones
GRANT SELECT ON sistema_tutorias.inscripciones_tutoria TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.inscripciones_tutoria TO 'profesor_tutorias'@'%';

-- Gestión de asistencias de estudiantes
GRANT SELECT, INSERT, UPDATE ON sistema_tutorias.asistencias TO 'profesor_tutorias'@'localhost';
GRANT SELECT, INSERT, UPDATE ON sistema_tutorias.asistencias TO 'profesor_tutorias'@'%';

-- Gestión de asistencias de tutores
GRANT SELECT, INSERT, UPDATE ON sistema_tutorias.asistencia_tutor TO 'profesor_tutorias'@'localhost';
GRANT SELECT, INSERT, UPDATE ON sistema_tutorias.asistencia_tutor TO 'profesor_tutorias'@'%';

-- Gestión de comentarios
GRANT SELECT, INSERT, UPDATE ON sistema_tutorias.comentarios_tutoria TO 'profesor_tutorias'@'localhost';
GRANT SELECT, INSERT, UPDATE ON sistema_tutorias.comentarios_tutoria TO 'profesor_tutorias'@'%';

-- Lectura de estudiantes
GRANT SELECT ON sistema_tutorias.estudiantes TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.estudiantes TO 'profesor_tutorias'@'%';

-- Lectura de profesores
GRANT SELECT ON sistema_tutorias.profesores TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.profesores TO 'profesor_tutorias'@'%';

-- Permisos para vistas
GRANT SELECT ON sistema_tutorias.v_tutorias_completas TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.v_tutorias_completas TO 'profesor_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.v_tutorias_disponibles TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.v_tutorias_disponibles TO 'profesor_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.v_estudiantes_programas TO 'profesor_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.v_estudiantes_programas TO 'profesor_tutorias'@'%';

-- ============================================
-- PERMISOS PARA REPORTES
-- ============================================

-- Solo lectura para reportes
GRANT SELECT ON sistema_tutorias.* TO 'reportes_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.* TO 'reportes_tutorias'@'%';

-- Permisos para vistas
GRANT SELECT ON sistema_tutorias.v_tutorias_completas TO 'reportes_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.v_tutorias_completas TO 'reportes_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.v_tutorias_disponibles TO 'reportes_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.v_tutorias_disponibles TO 'reportes_tutorias'@'%';

GRANT SELECT ON sistema_tutorias.v_estudiantes_programas TO 'reportes_tutorias'@'localhost';
GRANT SELECT ON sistema_tutorias.v_estudiantes_programas TO 'reportes_tutorias'@'%';

FLUSH PRIVILEGES;
