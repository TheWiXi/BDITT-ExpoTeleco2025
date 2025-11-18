-- ============================================
-- BASE DE DATOS INSTITUCIONAL DE TUTORÍAS
-- ============================================

USE sistema_tutorias;

-- ============================================
-- CONSULTAS DE INFORMACIÓN GENERAL
-- ============================================

-- 1. Listar todas las tutorías disponibles (con cupos)
SELECT * FROM v_tutorias_disponibles
ORDER BY fecha, hora_inicio;

-- 2. Listar tutorías de una materia específica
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
    t.estado,
    t.tema
FROM tutorias t
INNER JOIN profesores p ON t.id_profesor = p.id_profesor
INNER JOIN materias m ON t.id_materia = m.id_materia
INNER JOIN espacios_fisicos e ON t.id_espacio = e.id_espacio
INNER JOIN franjas_horarias f ON t.id_franja = f.id_franja
WHERE m.codigo = 'TEL-102' -- Ejemplo: Circuitos Eléctricos I
AND t.estado = 'Programada'
AND (t.cupo_maximo - t.cupo_actual) > 0
AND t.fecha >= CURDATE()
ORDER BY t.fecha, f.hora_inicio;

-- 3. Tutorías disponibles para un estudiante según su programa y materias
SELECT DISTINCT
    t.id_tutoria,
    t.fecha,
    CONCAT(p.nombres, ' ', p.apellidos) AS profesor,
    m.nombre AS materia,
    m.codigo AS codigo_materia,
    e.nombre AS espacio,
    f.dia_semana,
    f.hora_inicio,
    f.hora_fin,
    (t.cupo_maximo - t.cupo_actual) AS cupos_disponibles,
    t.tema
FROM tutorias t
INNER JOIN profesores p ON t.id_profesor = p.id_profesor
INNER JOIN materias m ON t.id_materia = m.id_materia
INNER JOIN espacios_fisicos e ON t.id_espacio = e.id_espacio
INNER JOIN franjas_horarias f ON t.id_franja = f.id_franja
INNER JOIN programa_materia pm ON m.id_materia = pm.id_materia
INNER JOIN estudiantes est ON pm.id_programa = est.id_programa
WHERE est.id_estudiante = 1 -- ID del estudiante
AND t.estado = 'Programada'
AND (t.cupo_maximo - t.cupo_actual) > 0
AND t.fecha >= CURDATE()
ORDER BY t.fecha, f.hora_inicio;

-- ============================================
-- CONSULTAS DE ESTUDIANTES
-- ============================================

-- 4. Tutorías inscritas por un estudiante
SELECT 
    t.id_tutoria,
    t.fecha,
    CONCAT(p.nombres, ' ', p.apellidos) AS profesor,
    m.nombre AS materia,
    e.nombre AS espacio,
    f.dia_semana,
    f.hora_inicio,
    f.hora_fin,
    it.estado AS estado_inscripcion,
    it.fecha_inscripcion,
    t.estado AS estado_tutoria
FROM inscripciones_tutoria it
INNER JOIN tutorias t ON it.id_tutoria = t.id_tutoria
INNER JOIN profesores p ON t.id_profesor = p.id_profesor
INNER JOIN materias m ON t.id_materia = m.id_materia
INNER JOIN espacios_fisicos e ON t.id_espacio = e.id_espacio
INNER JOIN franjas_horarias f ON t.id_franja = f.id_franja
WHERE it.id_estudiante = 1 -- ID del estudiante
AND it.estado != 'Cancelado'
ORDER BY t.fecha DESC, f.hora_inicio;

-- 5. Historial de asistencia de un estudiante
SELECT 
    t.id_tutoria,
    t.fecha,
    m.nombre AS materia,
    a.asistio,
    a.fecha_registro,
    a.observaciones,
    CONCAT(pr.nombres, ' ', pr.apellidos) AS registrado_por
FROM asistencias a
INNER JOIN tutorias t ON a.id_tutoria = t.id_tutoria
INNER JOIN materias m ON t.id_materia = m.id_materia
INNER JOIN profesores pr ON a.registrado_por = pr.id_profesor
WHERE a.id_estudiante = 1 -- ID del estudiante
ORDER BY t.fecha DESC;

-- 6. Estadísticas de asistencia por estudiante
SELECT 
    e.numero_documento,
    CONCAT(e.nombres, ' ', e.apellidos) AS nombre_completo,
    COUNT(a.id_asistencia) AS total_tutorias,
    SUM(CASE WHEN a.asistio = TRUE THEN 1 ELSE 0 END) AS asistio,
    SUM(CASE WHEN a.asistio = FALSE THEN 1 ELSE 0 END) AS no_asistio,
    ROUND(SUM(CASE WHEN a.asistio = TRUE THEN 1 ELSE 0 END) * 100.0 / COUNT(a.id_asistencia), 2) AS porcentaje_asistencia
FROM estudiantes e
LEFT JOIN asistencias a ON e.id_estudiante = a.id_estudiante
WHERE e.activo = TRUE
GROUP BY e.id_estudiante, e.numero_documento, e.nombres, e.apellidos
ORDER BY porcentaje_asistencia DESC;

-- ============================================
-- CONSULTAS DE PROFESORES
-- ============================================

-- 7. Tutorías programadas por un profesor
SELECT 
    t.id_tutoria,
    t.fecha,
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
INNER JOIN materias m ON t.id_materia = m.id_materia
INNER JOIN espacios_fisicos e ON t.id_espacio = e.id_espacio
INNER JOIN franjas_horarias f ON t.id_franja = f.id_franja
WHERE t.id_profesor = 3 -- ID del profesor
ORDER BY t.fecha DESC, f.hora_inicio;

-- 8. Estudiantes inscritos en una tutoría específica
SELECT 
    e.numero_documento,
    CONCAT(e.nombres, ' ', e.apellidos) AS nombre_completo,
    e.email,
    e.telefono,
    pr.nombre AS programa,
    it.estado AS estado_inscripcion,
    it.fecha_inscripcion,
    a.asistio,
    a.observaciones
FROM inscripciones_tutoria it
INNER JOIN estudiantes e ON it.id_estudiante = e.id_estudiante
INNER JOIN programas pr ON e.id_programa = pr.id_programa
LEFT JOIN asistencias a ON it.id_tutoria = a.id_tutoria AND it.id_estudiante = a.id_estudiante
WHERE it.id_tutoria = 1 -- ID de la tutoría
AND it.estado != 'Cancelado'
ORDER BY it.fecha_inscripcion;

-- 9. Estadísticas de tutorías por profesor
SELECT 
    p.numero_documento,
    CONCAT(p.nombres, ' ', p.apellidos) AS nombre_completo,
    COUNT(t.id_tutoria) AS total_tutorias,
    SUM(CASE WHEN t.estado = 'Programada' THEN 1 ELSE 0 END) AS programadas,
    SUM(CASE WHEN t.estado = 'Finalizada' THEN 1 ELSE 0 END) AS finalizadas,
    SUM(CASE WHEN t.estado = 'Cancelada' THEN 1 ELSE 0 END) AS canceladas,
    SUM(t.cupo_actual) AS total_estudiantes_atendidos
FROM profesores p
LEFT JOIN tutorias t ON p.id_profesor = t.id_profesor
WHERE p.activo = TRUE
GROUP BY p.id_profesor, p.numero_documento, p.nombres, p.apellidos
ORDER BY total_tutorias DESC;

-- 10. Asistencia de tutores a sus tutorías
SELECT 
    t.id_tutoria,
    t.fecha,
    m.nombre AS materia,
    CONCAT(p.nombres, ' ', p.apellidos) AS profesor,
    at.asistio AS tutor_asistio,
    at.fecha_registro,
    at.observaciones,
    COUNT(DISTINCT a.id_estudiante) AS estudiantes_inscritos,
    SUM(CASE WHEN a.asistio = TRUE THEN 1 ELSE 0 END) AS estudiantes_asistieron
FROM tutorias t
INNER JOIN profesores p ON t.id_profesor = p.id_profesor
INNER JOIN materias m ON t.id_materia = m.id_materia
LEFT JOIN asistencia_tutor at ON t.id_tutoria = at.id_tutoria
LEFT JOIN inscripciones_tutoria it ON t.id_tutoria = it.id_tutoria AND it.estado != 'Cancelado'
LEFT JOIN asistencias a ON t.id_tutoria = a.id_tutoria AND it.id_estudiante = a.id_estudiante
WHERE t.estado = 'Finalizada'
GROUP BY t.id_tutoria, t.fecha, m.nombre, p.nombres, p.apellidos, at.asistio, at.fecha_registro, at.observaciones
ORDER BY t.fecha DESC;

-- 11. Casos donde estudiantes asistieron pero el tutor no
SELECT 
    t.id_tutoria,
    t.fecha,
    m.nombre AS materia,
    CONCAT(p.nombres, ' ', p.apellidos) AS profesor,
    at.asistio AS tutor_asistio,
    e.numero_documento,
    CONCAT(e.nombres, ' ', e.apellidos) AS estudiante,
    a.asistio AS estudiante_asistio,
    a.fecha_registro
FROM tutorias t
INNER JOIN profesores p ON t.id_profesor = p.id_profesor
INNER JOIN materias m ON t.id_materia = m.id_materia
LEFT JOIN asistencia_tutor at ON t.id_tutoria = at.id_tutoria
INNER JOIN asistencias a ON t.id_tutoria = a.id_tutoria
INNER JOIN estudiantes e ON a.id_estudiante = e.id_estudiante
WHERE (at.asistio = FALSE OR at.asistio IS NULL)
AND a.asistio = TRUE
AND t.estado = 'Finalizada'
ORDER BY t.fecha DESC;

-- ============================================
-- CONSULTAS DE REPORTES Y ESTADÍSTICAS
-- ============================================

-- 12. Tutorías más demandadas (por número de inscripciones)
SELECT 
    m.codigo,
    m.nombre AS materia,
    COUNT(it.id_inscripcion) AS total_inscripciones,
    COUNT(DISTINCT t.id_tutoria) AS total_tutorias,
    ROUND(COUNT(it.id_inscripcion) / COUNT(DISTINCT t.id_tutoria), 2) AS promedio_inscripciones_por_tutoria
FROM materias m
INNER JOIN tutorias t ON m.id_materia = t.id_materia
LEFT JOIN inscripciones_tutoria it ON t.id_tutoria = it.id_tutoria AND it.estado != 'Cancelado'
WHERE m.activa = TRUE
GROUP BY m.id_materia, m.codigo, m.nombre
ORDER BY total_inscripciones DESC
LIMIT 10;

-- 13. Ocupación de espacios físicos
SELECT 
    e.codigo,
    e.nombre,
    e.tipo,
    COUNT(t.id_tutoria) AS total_tutorias,
    SUM(t.cupo_actual) AS total_estudiantes_atendidos,
    AVG(t.cupo_actual) AS promedio_estudiantes_por_tutoria
FROM espacios_fisicos e
LEFT JOIN tutorias t ON e.id_espacio = t.id_espacio
WHERE e.activo = TRUE
GROUP BY e.id_espacio, e.codigo, e.nombre, e.tipo
ORDER BY total_tutorias DESC;

-- 14. Tutorías por día de la semana
SELECT 
    f.dia_semana,
    COUNT(t.id_tutoria) AS total_tutorias,
    SUM(t.cupo_actual) AS total_estudiantes,
    AVG(t.cupo_actual) AS promedio_estudiantes_por_tutoria
FROM franjas_horarias f
LEFT JOIN tutorias t ON f.id_franja = t.id_franja
GROUP BY f.dia_semana
ORDER BY 
    CASE f.dia_semana
        WHEN 'Lunes' THEN 1
        WHEN 'Martes' THEN 2
        WHEN 'Miercoles' THEN 3
        WHEN 'Jueves' THEN 4
        WHEN 'Viernes' THEN 5
        WHEN 'Sabado' THEN 6
        WHEN 'Domingo' THEN 7
    END;

-- 15. Comentarios de tutorías
SELECT 
    ct.id_comentario,
    t.fecha AS fecha_tutoria,
    m.nombre AS materia,
    CONCAT(pr.nombres, ' ', pr.apellidos) AS profesor,
    CASE 
        WHEN ct.id_estudiante IS NOT NULL THEN CONCAT(e.nombres, ' ', e.apellidos)
        ELSE 'General'
    END AS estudiante,
    ct.comentario,
    ct.tipo,
    ct.fecha_creacion
FROM comentarios_tutoria ct
INNER JOIN tutorias t ON ct.id_tutoria = t.id_tutoria
INNER JOIN materias m ON t.id_materia = m.id_materia
INNER JOIN profesores pr ON ct.id_profesor = pr.id_profesor
LEFT JOIN estudiantes e ON ct.id_estudiante = e.id_estudiante
ORDER BY ct.fecha_creacion DESC;

-- ============================================
-- CONSULTAS DE VALIDACIÓN Y CONTROL
-- ============================================

-- 16. Tutorías con conflictos de horario (mismo profesor, misma fecha y franja)
-- Esta consulta no debería retornar resultados si las restricciones funcionan correctamente
SELECT 
    t1.id_tutoria AS tutoria1,
    t2.id_tutoria AS tutoria2,
    t1.id_profesor,
    CONCAT(p.nombres, ' ', p.apellidos) AS profesor,
    t1.fecha,
    t1.id_franja,
    f.dia_semana,
    f.hora_inicio,
    f.hora_fin
FROM tutorias t1
INNER JOIN tutorias t2 ON t1.id_profesor = t2.id_profesor
    AND t1.fecha = t2.fecha
    AND t1.id_franja = t2.id_franja
    AND t1.id_tutoria < t2.id_tutoria
INNER JOIN profesores p ON t1.id_profesor = p.id_profesor
INNER JOIN franjas_horarias f ON t1.id_franja = f.id_franja;

-- 17. Tutorías con cupo excedido (no debería haber resultados)
SELECT 
    t.id_tutoria,
    t.fecha,
    m.nombre AS materia,
    t.cupo_maximo,
    t.cupo_actual,
    (t.cupo_actual - t.cupo_maximo) AS exceso
FROM tutorias t
INNER JOIN materias m ON t.id_materia = m.id_materia
WHERE t.cupo_actual > t.cupo_maximo;

-- 18. Estudiantes con múltiples inscripciones en la misma tutoría (no debería haber resultados)
SELECT 
    it.id_tutoria,
    it.id_estudiante,
    e.numero_documento,
    CONCAT(e.nombres, ' ', e.apellidos) AS nombre_completo,
    COUNT(*) AS cantidad_inscripciones
FROM inscripciones_tutoria it
INNER JOIN estudiantes e ON it.id_estudiante = e.id_estudiante
GROUP BY it.id_tutoria, it.id_estudiante, e.numero_documento, e.nombres, e.apellidos
HAVING COUNT(*) > 1;

-- ============================================
-- CONSULTAS DE FILTRADO POR PROGRAMA
-- ============================================

-- 19. Tutorías disponibles para estudiantes de un programa específico
SELECT DISTINCT
    t.id_tutoria,
    t.fecha,
    CONCAT(p.nombres, ' ', p.apellidos) AS profesor,
    m.nombre AS materia,
    m.codigo AS codigo_materia,
    e.nombre AS espacio,
    f.dia_semana,
    f.hora_inicio,
    f.hora_fin,
    (t.cupo_maximo - t.cupo_actual) AS cupos_disponibles,
    t.tema
FROM tutorias t
INNER JOIN profesores p ON t.id_profesor = p.id_profesor
INNER JOIN materias m ON t.id_materia = m.id_materia
INNER JOIN espacios_fisicos e ON t.id_espacio = e.id_espacio
INNER JOIN franjas_horarias f ON t.id_franja = f.id_franja
INNER JOIN programa_materia pm ON m.id_materia = pm.id_materia
WHERE pm.id_programa = 1 -- ID del programa (ej: Tecnología en Telecomunicaciones)
AND t.estado = 'Programada'
AND (t.cupo_maximo - t.cupo_actual) > 0
AND t.fecha >= CURDATE()
ORDER BY t.fecha, f.hora_inicio;

-- 20. Materias de un programa con tutorías disponibles
SELECT DISTINCT
    pr.nombre AS programa,
    m.codigo,
    m.nombre AS materia,
    pm.semestre,
    COUNT(DISTINCT t.id_tutoria) AS tutorias_disponibles
FROM programas pr
INNER JOIN programa_materia pm ON pr.id_programa = pm.id_programa
INNER JOIN materias m ON pm.id_materia = m.id_materia
LEFT JOIN tutorias t ON m.id_materia = t.id_materia 
    AND t.estado = 'Programada' 
    AND (t.cupo_maximo - t.cupo_actual) > 0
    AND t.fecha >= CURDATE()
WHERE pr.id_programa = 1 -- ID del programa
AND pr.activo = TRUE
AND m.activa = TRUE
GROUP BY pr.id_programa, pr.nombre, m.id_materia, m.codigo, m.nombre, pm.semestre
ORDER BY pm.semestre, m.nombre;

