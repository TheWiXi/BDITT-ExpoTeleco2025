-- ============================================
-- BASE DE DATOS INSTITUCIONAL DE TUTORÍAS
-- Datos de ejemplo para el sistema
-- ============================================

USE sistema_tutorias;

-- ============================================
-- DATOS DE JERARQUÍA ACADÉMICA
-- ============================================

-- Insertar Facultades
INSERT INTO facultades (nombre, descripcion) VALUES
('Facultad de Ciencias Naturales e Ingenierías', 'Facultad que agrupa programas de ingeniería y tecnología'),
('Facultad de Ciencias Socioeconómicas y Empresariales', 'Facultad que agrupa programas administrativos y empresariales');

-- Insertar Departamentos
INSERT INTO departamentos (nombre, descripcion, tipo) VALUES
('Departamento de Ciencias Básicas', 'Departamento que ofrece materias transversales de matemáticas, física y estadística', 'Ciencias_Basicas'),
('Departamento de Humanidades', 'Departamento que ofrece materias de ética, idiomas y deporte', 'Humanidades'),
('Departamento de Telecomunicaciones', 'Departamento especializado en telecomunicaciones', 'Especializado');

-- Insertar Programas (Telecomunicaciones)
INSERT INTO programas (id_facultad, codigo, nombre, nivel, duracion_semestres, descripcion) VALUES
(1, 'TEL-TEC', 'Tecnología en Gestión de Sistemas de Telecomunicaciones', 'Tecnologico', 6, 'Programa tecnológico de 6 semestres en gestión de sistemas de telecomunicaciones'),
(1, 'TEL-ING', 'Ingeniería de Telecomunicaciones', 'Ingenieria', 4, 'Programa de ingeniería de 4 semestres adicionales en telecomunicaciones');

-- Insertar Materias - Ciencias Básicas (Transversales)
INSERT INTO materias (id_departamento, codigo, nombre, creditos, tipo, descripcion) VALUES
(1, 'MAT-101', 'Matemáticas Básicas', 4, 'Transversal', 'Fundamentos de matemáticas básicas'),
(1, 'MAT-102', 'Matemáticas II', 4, 'Transversal', 'Continuación de matemáticas básicas'),
(1, 'MAT-103', 'Matemáticas III', 4, 'Transversal', 'Matemáticas avanzadas'),
(1, 'MAT-201', 'Álgebra Lineal', 3, 'Transversal', 'Álgebra lineal y matrices'),
(1, 'MAT-202', 'Ecuaciones Diferenciales', 3, 'Transversal', 'Ecuaciones diferenciales ordinarias y parciales'),
(1, 'MAT-203', 'Análisis Numérico', 3, 'Transversal', 'Métodos numéricos para resolución de problemas'),
(1, 'FIS-101', 'Física I', 4, 'Transversal', 'Fundamentos de física mecánica'),
(1, 'FIS-102', 'Física II', 4, 'Transversal', 'Física de ondas y electromagnetismo'),
(1, 'FIS-201', 'Ondas y Partículas', 4, 'Transversal', 'Física de ondas y partículas'),
(1, 'EST-101', 'Probabilidad y Estadística', 3, 'Transversal', 'Probabilidad y estadística descriptiva e inferencial'),
(1, 'EST-201', 'Estadística para Ingenieros', 3, 'Transversal', 'Estadística aplicada a la ingeniería');

-- Insertar Materias - Humanidades (Transversales)
INSERT INTO materias (id_departamento, codigo, nombre, creditos, tipo, descripcion) VALUES
(2, 'ETI-101', 'Ética Profesional', 2, 'Transversal', 'Formación en valores y ética profesional'),
(2, 'COM-101', 'Comunicación Oral y Escrita', 2, 'Transversal', 'Desarrollo de habilidades comunicativas'),
(2, 'IDI-101', 'Inglés I', 2, 'Transversal', 'Nivel básico de inglés'),
(2, 'IDI-102', 'Inglés II', 2, 'Transversal', 'Nivel intermedio de inglés'),
(2, 'IDI-103', 'Inglés III', 2, 'Transversal', 'Nivel intermedio-avanzado de inglés'),
(2, 'IDI-104', 'Inglés IV', 2, 'Transversal', 'Nivel avanzado de inglés'),
(2, 'EMP-101', 'Emprendimiento', 2, 'Transversal', 'Fundamentos de emprendimiento'),
(2, 'MET-201', 'Metodología de la Investigación II', 2, 'Transversal', 'Metodología avanzada de investigación');

-- Insertar Materias - Telecomunicaciones (Únicas)
-- Tecnología en Gestión de Sistemas de Telecomunicaciones
INSERT INTO materias (id_departamento, codigo, nombre, creditos, tipo, descripcion) VALUES
(3, 'TEL-101', 'Introducción a las Telecomunicaciones', 3, 'Unica', 'Introducción a los fundamentos de las telecomunicaciones'),
(3, 'TEL-102', 'Circuitos Eléctricos', 4, 'Unica', 'Análisis de circuitos eléctricos básicos'),
(3, 'TEL-201', 'Electrónica Analógica', 4, 'Unica', 'Fundamentos de electrónica analógica'),
(3, 'TEL-202', 'Electrónica Digital', 4, 'Unica', 'Fundamentos de electrónica digital'),
(3, 'TEL-203', 'Señales y Sistemas', 4, 'Unica', 'Análisis de señales y sistemas de tiempo continuo y discreto'),
(3, 'TEL-204', 'Análisis de Señales', 4, 'Unica', 'Análisis avanzado de señales'),
(3, 'TEL-301', 'Comunicaciones Analógicas', 4, 'Unica', 'Sistemas de comunicaciones analógicas'),
(3, 'TEL-302', 'Comunicaciones Digitales', 4, 'Unica', 'Sistemas de comunicaciones digitales'),
(3, 'TEL-303', 'Protocolos de Comunicación', 4, 'Unica', 'Protocolos y estándares de comunicación'),
(3, 'TEL-401', 'Redes de Computadores I', 4, 'Unica', 'Fundamentos de redes de computadores'),
(3, 'TEL-402', 'Redes de Computadores II', 4, 'Unica', 'Redes de computadores avanzadas'),
(3, 'TEL-403', 'Administración de Redes', 4, 'Unica', 'Administración y gestión de redes'),
(3, 'TEL-404', 'Servicios Telemáticos', 4, 'Unica', 'Servicios y aplicaciones telemáticas'),
(3, 'TEL-501', 'Seguridad Informática', 4, 'Unica', 'Fundamentos de seguridad en sistemas informáticos'),
(3, 'TEL-502', 'Gestión de Proyectos', 3, 'Unica', 'Gestión y administración de proyectos'),
(3, 'TEL-503', 'Gestión Empresarial', 3, 'Unica', 'Fundamentos de gestión empresarial'),
(3, 'TEL-504', 'Práctica Profesional', 4, 'Unica', 'Práctica profesional supervisada'),
(3, 'TEL-601', 'Proyecto de Grado', 4, 'Unica', 'Proyecto integrador del nivel tecnológico'),
-- Ingeniería de Telecomunicaciones
(3, 'TEL-701', 'Linux', 3, 'Unica', 'Sistemas operativos Linux y administración'),
(3, 'TEL-702', 'Bases de Datos', 4, 'Unica', 'Diseño y administración de bases de datos'),
(3, 'TEL-703', 'Servicios bajo Linux', 4, 'Unica', 'Configuración y administración de servicios en Linux'),
(3, 'TEL-801', 'Comunicaciones Inalámbricas', 4, 'Unica', 'Sistemas de comunicaciones inalámbricas'),
(3, 'TEL-802', 'Telefonía IP', 4, 'Unica', 'Telefonía sobre protocolo IP'),
(3, 'TEL-901', 'Laboratorio de Comunicaciones Inalámbricas', 3, 'Unica', 'Laboratorio práctico de comunicaciones inalámbricas'),
(3, 'TEL-902', 'Comunicaciones Avanzadas', 4, 'Unica', 'Temas avanzados en comunicaciones'),
(3, 'TEL-903', 'Programación de Dispositivos Móviles', 4, 'Unica', 'Desarrollo de aplicaciones para dispositivos móviles'),
(3, 'TEL-904', 'Redes de Banda Ancha', 4, 'Unica', 'Redes de banda ancha y tecnologías avanzadas'),
(3, 'TEL-905', 'Seguridad en Redes', 4, 'Unica', 'Seguridad avanzada en redes de telecomunicaciones'),
-- Materias transversales de sistemas
(3, 'SIS-101', 'Fundamentos de Programación', 4, 'Unica', 'Fundamentos de programación estructurada'),
(3, 'SIS-102', 'Programación Orientada a Objetos', 4, 'Unica', 'Programación orientada a objetos'),
(3, 'SIS-201', 'Bases de Datos', 4, 'Unica', 'Diseño y administración de bases de datos'),
(3, 'SIS-202', 'Sistemas Operativos', 4, 'Unica', 'Fundamentos de sistemas operativos'),
-- Electivas y optativas
(3, 'ELE-101', 'Electiva I', 3, 'Unica', 'Electiva de profundización I'),
(3, 'ELE-102', 'Electiva II', 3, 'Unica', 'Electiva de profundización II'),
(3, 'ELE-301', 'Electiva de Profundización III', 3, 'Unica', 'Electiva de profundización III'),
(3, 'ELE-401', 'Electiva de Profundización IV', 3, 'Unica', 'Electiva de profundización IV'),
(3, 'OPT-301', 'Optativa III', 2, 'Unica', 'Optativa III'),
(3, 'OPT-401', 'Optativa IV', 2, 'Unica', 'Optativa IV');

-- Insertar Programa_Materia (Plan de estudios real UTS)
-- Nota: Los IDs de materias se asignan en orden de inserción:
-- Ciencias Básicas: 1-11, Humanidades: 12-19, Telecomunicaciones: 20-55
-- Tecnología en Gestión de Sistemas de Telecomunicaciones (6 semestres)
INSERT INTO programa_materia (id_programa, id_materia, semestre, prerequisitos) VALUES
-- Semestre 1
(1, 20, 1, NULL), -- Introducción a las Telecomunicaciones (TEL-101)
(1, 1, 1, NULL), -- Matemáticas Básicas (MAT-101)
(1, 7, 1, NULL), -- Física I (FIS-101)
(1, 46, 1, NULL), -- Fundamentos de Programación (SIS-101)
(1, 12, 1, NULL), -- Comunicación Oral y Escrita (COM-101)
(1, 13, 1, NULL), -- Inglés I (IDI-101)
-- Semestre 2
(1, 21, 2, NULL), -- Circuitos Eléctricos (TEL-102)
(1, 2, 2, 'MAT-101'), -- Matemáticas II (MAT-102)
(1, 8, 2, 'FIS-101'), -- Física II (FIS-102)
(1, 47, 2, 'SIS-101'), -- Programación Orientada a Objetos (SIS-102)
(1, 11, 2, NULL), -- Ética Profesional (ETI-101)
(1, 14, 2, 'IDI-101'), -- Inglés II (IDI-102)
-- Semestre 3
(1, 22, 3, 'TEL-102'), -- Electrónica Analógica (TEL-201)
(1, 3, 3, 'MAT-102'), -- Matemáticas III (MAT-103)
(1, 24, 3, NULL), -- Señales y Sistemas (TEL-203)
(1, 48, 3, NULL), -- Bases de Datos (SIS-201)
(1, 29, 3, NULL), -- Redes de Computadores I (TEL-401)
(1, 15, 3, 'IDI-102'), -- Inglés III (IDI-103)
-- Semestre 4
(1, 23, 4, 'TEL-201'), -- Electrónica Digital (TEL-202)
(1, 10, 4, NULL), -- Probabilidad y Estadística (EST-101)
(1, 49, 4, NULL), -- Sistemas Operativos (SIS-202)
(1, 30, 4, 'TEL-401'), -- Redes de Computadores II (TEL-402)
(1, 35, 4, NULL), -- Gestión de Proyectos (TEL-502)
(1, 16, 4, 'IDI-103'), -- Inglés IV (IDI-104)
-- Semestre 5
(1, 26, 5, 'TEL-203'), -- Comunicaciones Analógicas (TEL-301)
(1, 25, 5, 'TEL-203'), -- Análisis de Señales (TEL-204)
(1, 33, 5, NULL), -- Seguridad Informática (TEL-501)
(1, 31, 5, 'TEL-402'), -- Administración de Redes (TEL-403)
(1, 50, 5, NULL), -- Electiva I (ELE-101)
(1, 36, 5, NULL), -- Práctica Profesional (TEL-504)
-- Semestre 6
(1, 27, 6, 'TEL-301'), -- Comunicaciones Digitales (TEL-302)
(1, 28, 6, NULL), -- Protocolos de Comunicación (TEL-303)
(1, 32, 6, NULL), -- Servicios Telemáticos (TEL-404)
(1, 34, 6, NULL), -- Gestión Empresarial (TEL-503)
(1, 51, 6, NULL), -- Electiva II (ELE-102)
(1, 37, 6, 'Aprobación de todas las materias anteriores'), -- Proyecto de Grado (TEL-601)
-- Ingeniería de Telecomunicaciones (4 semestres adicionales)
-- Semestre 7
(2, 15, 7, 'IDI-104'), -- Inglés III (IDI-103)
(2, 38, 7, NULL), -- Linux (TEL-701)
(2, 4, 7, NULL), -- Álgebra Lineal (MAT-201)
(2, 5, 7, NULL), -- Ecuaciones Diferenciales (MAT-202)
(2, 11, 7, NULL), -- Estadística para Ingenieros (EST-201)
(2, 9, 7, NULL), -- Ondas y Partículas (FIS-201)
-- Semestre 8
(2, 6, 8, NULL), -- Análisis Numérico (MAT-203)
(2, 24, 8, NULL), -- Señales y Sistemas (TEL-203)
(2, 48, 8, NULL), -- Bases de Datos (SIS-201)
(2, 31, 8, NULL), -- Administración de Redes (TEL-403)
(2, 40, 8, 'TEL-701'), -- Servicios bajo Linux (TEL-703)
(2, 16, 8, 'IDI-103'), -- Inglés IV (IDI-104)
-- Semestre 9
(2, 41, 9, NULL), -- Comunicaciones Inalámbricas (TEL-801)
(2, 53, 9, NULL), -- Electiva de Profundización III (ELE-301)
(2, 17, 9, NULL), -- Emprendimiento (EMP-101)
(2, 18, 9, NULL), -- Metodología de la Investigación II (MET-201)
(2, 55, 9, NULL), -- Optativa III (OPT-301)
(2, 42, 9, NULL), -- Telefonía IP (TEL-802)
-- Semestre 10
(2, 43, 10, 'TEL-801'), -- Laboratorio de Comunicaciones Inalámbricas (TEL-901)
(2, 44, 10, NULL), -- Comunicaciones Avanzadas (TEL-902)
(2, 45, 10, NULL), -- Programación de Dispositivos Móviles (TEL-903)
(2, 46, 10, NULL), -- Redes de Banda Ancha (TEL-904)
(2, 47, 10, NULL), -- Seguridad en Redes (TEL-905)
(2, 54, 10, NULL), -- Electiva de Profundización IV (ELE-401)
(2, 56, 10, NULL); -- Optativa IV (OPT-401)

-- ============================================
-- DATOS DE USUARIOS
-- ============================================

-- Insertar Profesores
INSERT INTO profesores (numero_documento, tipo_documento, nombres, apellidos, email, telefono, id_departamento, fecha_ingreso) VALUES
('12345678', 'CC', 'Carlos', 'Rodríguez', 'carlos.rodriguez@uts.edu.co', '3001234567', 1, '2020-01-15'),
('23456789', 'CC', 'María', 'González', 'maria.gonzalez@uts.edu.co', '3002345678', 1, '2019-03-20'),
('34567890', 'CC', 'Juan', 'Pérez', 'juan.perez@uts.edu.co', '3003456789', 3, '2018-06-10'),
('45678901', 'CC', 'Ana', 'Martínez', 'ana.martinez@uts.edu.co', '3004567890', 3, '2021-02-01'),
('56789012', 'CC', 'Luis', 'Hernández', 'luis.hernandez@uts.edu.co', '3005678901', 3, '2019-08-15'),
('67890123', 'CC', 'Laura', 'Sánchez', 'laura.sanchez@uts.edu.co', '3006789012', 2, '2020-04-10');

-- Insertar Profesor_Materia
INSERT INTO profesor_materia (id_profesor, id_materia) VALUES
-- Profesores de Ciencias Básicas
(1, 1), (1, 2), -- Carlos: Cálculo Diferencial e Integral
(2, 3), (2, 6), -- María: Álgebra Lineal y Estadística
(2, 4), (2, 5), -- María: Física Mecánica y Física de Ondas
-- Profesores de Telecomunicaciones
(3, 11), (3, 12), (3, 13), -- Juan: Fundamentos, Circuitos I y II
(4, 14), (4, 15), (4, 16), -- Ana: Señales y Sistemas, Comunicaciones Analógicas y Digitales
(5, 17), (5, 18), (5, 19), -- Luis: Redes, Antenas, Comunicación Móvil
(5, 20), (5, 22), -- Luis: Fibra Óptica, Telecomunicaciones Avanzadas
-- Profesores de Humanidades
(6, 7), (6, 9), (6, 10); -- Laura: Ética, Inglés I y II

-- Insertar Estudiantes (Telecomunicaciones)
INSERT INTO estudiantes (numero_documento, tipo_documento, nombres, apellidos, email, telefono, id_programa, semestre_actual, fecha_ingreso) VALUES
-- Estudiantes Tecnología en Telecomunicaciones
('1001234567', 'CC', 'Pedro', 'Ramírez', 'pedro.ramirez@uts.edu.co', '3101234567', 1, 3, '2021-01-15'),
('1002345678', 'CC', 'Sofía', 'Torres', 'sofia.torres@uts.edu.co', '3102345678', 1, 4, '2021-01-15'),
('1003456789', 'CC', 'Diego', 'Castro', 'diego.castro@uts.edu.co', '3103456789', 1, 2, '2021-01-15'),
('1004567890', 'CC', 'Camila', 'Vargas', 'camila.vargas@uts.edu.co', '3104567890', 1, 5, '2020-01-15'),
('1005678901', 'CC', 'Andrés', 'Morales', 'andres.morales@uts.edu.co', '3105678901', 1, 6, '2020-01-15'),
-- Estudiantes Ingeniería en Telecomunicaciones
('1006789012', 'CC', 'Valentina', 'García', 'valentina.garcia@uts.edu.co', '3106789012', 2, 7, '2019-01-15'),
('1007890123', 'CC', 'Sebastián', 'López', 'sebastian.lopez@uts.edu.co', '3107890123', 2, 8, '2019-01-15'),
('1008901234', 'CC', 'Isabella', 'Jiménez', 'isabella.jimenez@uts.edu.co', '3108901234', 1, 1, '2021-01-15');

-- ============================================
-- DATOS DE ESPACIOS Y HORARIOS
-- ============================================

-- Insertar Espacios Físicos
INSERT INTO espacios_fisicos (codigo, nombre, tipo, capacidad, ubicacion, descripcion, equipamiento) VALUES
('AULA-101', 'Aula 101', 'Aula', 30, 'Edificio A - Primer Piso', 'Aula estándar para tutorías', 'Pizarra, Proyector, Computador'),
('AULA-102', 'Aula 102', 'Aula', 25, 'Edificio A - Primer Piso', 'Aula estándar para tutorías', 'Pizarra, Proyector'),
('LAB-TEL-201', 'Laboratorio de Telecomunicaciones', 'Laboratorio', 20, 'Edificio B - Segundo Piso', 'Laboratorio especializado en telecomunicaciones', 'Equipos de medición, Osciloscopios, Generadores de señal'),
('SALA-EST-301', 'Sala de Estudio 301', 'Sala_Estudio', 15, 'Edificio C - Tercer Piso', 'Sala para estudio y tutorías grupales', 'Mesas, Sillas, Pizarra'),
('AULA-103', 'Aula 103', 'Aula', 35, 'Edificio A - Primer Piso', 'Aula grande para tutorías', 'Pizarra, Proyector, Computador, Sistema de audio');

-- Insertar Franjas Horarias
INSERT INTO franjas_horarias (dia_semana, hora_inicio, hora_fin) VALUES
('Lunes', '08:00:00', '09:30:00'),
('Lunes', '10:00:00', '11:30:00'),
('Lunes', '14:00:00', '15:30:00'),
('Lunes', '16:00:00', '17:30:00'),
('Martes', '08:00:00', '09:30:00'),
('Martes', '10:00:00', '11:30:00'),
('Martes', '14:00:00', '15:30:00'),
('Martes', '16:00:00', '17:30:00'),
('Miercoles', '08:00:00', '09:30:00'),
('Miercoles', '10:00:00', '11:30:00'),
('Miercoles', '14:00:00', '15:30:00'),
('Jueves', '08:00:00', '09:30:00'),
('Jueves', '10:00:00', '11:30:00'),
('Jueves', '14:00:00', '15:30:00'),
('Viernes', '08:00:00', '09:30:00'),
('Viernes', '10:00:00', '11:30:00'),
('Viernes', '14:00:00', '15:30:00');

-- ============================================
-- DATOS DE TUTORÍAS
-- ============================================

-- Insertar Tutorías (Ejemplos para las próximas semanas)
INSERT INTO tutorias (id_profesor, id_materia, id_espacio, id_franja, fecha, cupo_maximo, estado, tema, descripcion) VALUES
-- Tutorías del Profesor Juan (Circuitos)
(3, 12, 3, 1, DATE_ADD(CURDATE(), INTERVAL 3 DAY), 10, 'Programada', 'Análisis de Circuitos RC', 'Tutoría sobre análisis de circuitos RC en régimen transitorio'),
(3, 12, 3, 5, DATE_ADD(CURDATE(), INTERVAL 4 DAY), 8, 'Programada', 'Circuitos RLC', 'Análisis de circuitos RLC serie y paralelo'),
(3, 13, 3, 9, DATE_ADD(CURDATE(), INTERVAL 5 DAY), 12, 'Programada', 'Análisis Nodal y de Mallas', 'Métodos de análisis nodal y de mallas'),
-- Tutorías de la Profesora Ana (Comunicaciones)
(4, 15, 1, 2, DATE_ADD(CURDATE(), INTERVAL 3 DAY), 15, 'Programada', 'Modulación AM', 'Fundamentos de modulación en amplitud'),
(4, 16, 1, 6, DATE_ADD(CURDATE(), INTERVAL 4 DAY), 15, 'Programada', 'Modulación Digital', 'PSK, QAM y otros esquemas de modulación digital'),
(4, 14, 2, 10, DATE_ADD(CURDATE(), INTERVAL 5 DAY), 12, 'Programada', 'Transformada de Fourier', 'Aplicación de la transformada de Fourier en señales'),
-- Tutorías del Profesor Luis (Redes y Antenas)
(5, 17, 4, 3, DATE_ADD(CURDATE(), INTERVAL 3 DAY), 10, 'Programada', 'Modelo OSI y TCP/IP', 'Arquitectura de redes y protocolos'),
(5, 18, 3, 7, DATE_ADD(CURDATE(), INTERVAL 4 DAY), 8, 'Programada', 'Parámetros de Antenas', 'Ganancia, directividad y eficiencia de antenas'),
(5, 19, 3, 11, DATE_ADD(CURDATE(), INTERVAL 5 DAY), 10, 'Programada', 'Sistemas Celulares', 'Arquitectura de sistemas celulares GSM y LTE'),
-- Tutorías de Ciencias Básicas
(1, 1, 1, 4, DATE_ADD(CURDATE(), INTERVAL 3 DAY), 20, 'Programada', 'Derivadas', 'Repaso de derivadas y reglas de derivación'),
(1, 2, 1, 8, DATE_ADD(CURDATE(), INTERVAL 4 DAY), 20, 'Programada', 'Integrales Indefinidas', 'Técnicas de integración'),
(2, 3, 2, 12, DATE_ADD(CURDATE(), INTERVAL 5 DAY), 18, 'Programada', 'Espacios Vectoriales', 'Bases y dimensiones de espacios vectoriales'),
(2, 4, 2, 13, DATE_ADD(CURDATE(), INTERVAL 3 DAY), 18, 'Programada', 'Cinemática', 'Movimiento rectilíneo y parabólico');

-- Insertar Inscripciones de Tutoría
INSERT INTO inscripciones_tutoria (id_tutoria, id_estudiante, estado) VALUES
-- Inscripciones para tutorías de Circuitos
(1, 1, 'Inscrito'), -- Pedro se inscribe a tutoría de Circuitos RC
(1, 3, 'Inscrito'), -- Diego se inscribe a tutoría de Circuitos RC
(2, 1, 'Inscrito'), -- Pedro se inscribe a tutoría de Circuitos RLC
(3, 2, 'Inscrito'), -- Sofía se inscribe a Análisis Nodal
-- Inscripciones para tutorías de Comunicaciones
(4, 2, 'Inscrito'), -- Sofía se inscribe a Modulación AM
(4, 4, 'Inscrito'), -- Camila se inscribe a Modulación AM
(5, 2, 'Inscrito'), -- Sofía se inscribe a Modulación Digital
(6, 1, 'Inscrito'), -- Pedro se inscribe a Transformada de Fourier
-- Inscripciones para tutorías de Redes
(7, 4, 'Inscrito'), -- Camila se inscribe a Modelo OSI
(7, 5, 'Inscrito'), -- Andrés se inscribe a Modelo OSI
(8, 4, 'Inscrito'), -- Camila se inscribe a Parámetros de Antenas
(9, 5, 'Inscrito'), -- Andrés se inscribe a Sistemas Celulares
-- Inscripciones para tutorías de Ciencias Básicas
(10, 1, 'Inscrito'), -- Pedro se inscribe a Derivadas
(10, 3, 'Inscrito'), -- Diego se inscribe a Derivadas
(10, 8, 'Inscrito'), -- Isabella se inscribe a Derivadas
(11, 1, 'Inscrito'), -- Pedro se inscribe a Integrales
(12, 2, 'Inscrito'); -- Sofía se inscribe a Espacios Vectoriales

-- Insertar Asistencias (Ejemplos de tutorías pasadas)
-- Nota: Estas tutorías deberían tener fecha pasada, pero para el ejemplo usamos fechas futuras
-- En un caso real, estas se registrarían después de que ocurra la tutoría

-- Insertar Comentarios de Tutoría
INSERT INTO comentarios_tutoria (id_tutoria, id_profesor, id_estudiante, comentario, tipo) VALUES
(1, 3, NULL, 'Excelente participación de los estudiantes. Se resolvieron todas las dudas sobre circuitos RC.', 'General'),
(4, 4, 2, 'Sofía mostró buen entendimiento del tema. Recomiendo profundizar en modulación de banda lateral.', 'Estudiante_Especifico'),
(4, 4, 4, 'Camila necesita repasar los conceptos básicos de modulación analógica antes de la próxima sesión.', 'Estudiante_Especifico'),
(7, 5, NULL, 'Sesión productiva. Los estudiantes comprendieron bien la arquitectura de redes.', 'General');

