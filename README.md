# Base de Datos Institucional de Tutorías para Telecomunicaciones

## Integrantes

- **Juan Sebastián Garcia Romero**
- **Kenner Tique Sierra**
- **Manuel Yesid Ballesteros**
- **Misael Felipe Aguirre Escobar**
- **William Alexis Meza Ballesteros**

---

## Problema

En el contexto académico de la UTS, el sistema institucional de gestión de tutorías permite a los estudiantes agendar acompañamientos académicos de manera libre a través de la plataforma general. Actualmente, este proceso abarca todas las carreras y asignaturas, sin distinción del programa académico al que pertenece cada estudiante ni de las materias que cursa en el semestre.

### Problemas Identificados:

- **Falta de filtrado automático**: No existe un mecanismo que filtre automáticamente las tutorías disponibles según el plan de estudios o las materias inscritas del estudiante.

- **Dificultades en el control de asistencia**: El sistema actual presenta dificultades para confirmar la asistencia del estudiante a la sesión, lo que afecta el control y seguimiento académico.

- **Pérdida de confiabilidad en la información**: La información generada pierde confiabilidad, dificultando la toma de decisiones y la planificación institucional basada en datos reales.

---

## Solución Propuesta

Se ha diseñado e implementado una base de datos MySQL escalable que permite:

1. **Gestión completa de tutorías** con control de cupos, horarios y espacios físicos
2. **Filtrado automático** de tutorías según el programa académico y materias del estudiante
3. **Control de asistencia** tanto de estudiantes como de tutores
4. **Registro de comentarios** por parte de los profesores
5. **Seguimiento y reportes** de las actividades de tutoría
6. **Escalabilidad** para incluir todas las carreras de la universidad

---

## Estructura del Proyecto

```
BDITT-ExpoTeleco2025/
│
├── BDITT.dbm                 # Modelo DBML para visualización en DBDiagram.io
├── DDL.sql                   # Script de definición de estructura (tablas, vistas, triggers)
├── DML.sql                   # Script de datos de ejemplo
├── DQL.sql                   # Consultas útiles para el sistema
├── DCL.sql                   # Script de usuarios y permisos
└── README.md                 # Este archivo
```

---

## Modelo de Datos

### Jerarquía Académica

La base de datos está diseñada para reflejar la estructura académica de la UTS:

- **Facultades**: Nivel superior que agrupa programas
  - Facultad de Ciencias Naturales e Ingenierías
  - Facultad de Ciencias Socioeconómicas y Empresariales

- **Departamentos**: Ofrecen materias (transversales o especializadas)
  - Departamento de Ciencias Básicas (transversal)
  - Departamento de Humanidades (transversal)
  - Departamentos Especializados (por carrera)

- **Programas**: Carreras con dos niveles
  - Nivel Tecnológico (6 semestres)
  - Nivel Ingeniería (4 semestres adicionales)

- **Materias**: Pueden ser únicas o transversales
  - Únicas: Pertenecen solo a una carrera
  - Transversales: Se dictan para múltiples carreras

### Entidades Principales

1. **Estudiantes**: Información de estudiantes con su programa y semestre actual
2. **Profesores**: Información de tutores con sus materias asignadas
3. **Tutorías**: Sesiones programadas con profesor, materia, espacio y franja horaria
4. **Inscripciones**: Relación entre estudiantes y tutorías
5. **Asistencias**: Control de asistencia de estudiantes y tutores
6. **Comentarios**: Observaciones de profesores sobre las tutorías

---

## Instalación y Configuración

### Requisitos Previos

- MySQL 8.0 o superior
- Cliente MySQL (mysql, MySQL Workbench, phpMyAdmin, etc.)

### Pasos de Instalación

1. **Clonar o descargar el repositorio**

2. **Ejecutar los scripts en orden:**

```bash
# 1. Crear la estructura de la base de datos
mysql -u root -p < DDL.sql

# 2. Insertar datos de ejemplo
mysql -u root -p < DML.sql

# 3. Configurar usuarios y permisos
mysql -u root -p < DCL.sql
```

3. **Verificar la instalación:**

```bash
mysql -u root -p -e "USE sistema_tutorias; SHOW TABLES;"
```

### Visualización del Modelo en DBDiagra.io

Para visualizar el modelo de datos click [aquí.](https://dbdiagram.io/d/BDITT-ExpoTeleco2025-68aa409c1e7a6119674c7ed0)

---

## Uso del Sistema

### Consultas Básicas

#### Ver tutorías disponibles

```sql
SELECT * FROM v_tutorias_disponibles
ORDER BY fecha, hora_inicio;
```

#### Inscribirse a una tutoría

```sql
INSERT INTO inscripciones_tutoria (id_tutoria, id_estudiante)
VALUES (1, 1);
```

#### Cancelar inscripción

```sql
UPDATE inscripciones_tutoria
SET estado = 'Cancelado',
    motivo_cancelacion = 'Motivo de cancelación',
    fecha_cancelacion = NOW()
WHERE id_inscripcion = 1;
```

#### Registrar asistencia de estudiante

```sql
INSERT INTO asistencias (id_tutoria, id_estudiante, asistio, registrado_por, observaciones)
VALUES (1, 1, TRUE, 3, 'Asistió puntualmente');
```

#### Registrar asistencia de tutor

```sql
INSERT INTO asistencia_tutor (id_tutoria, id_profesor, asistio, registrado_por, observaciones)
VALUES (1, 3, TRUE, 3, 'Tutoría completada exitosamente');
```

#### Agregar comentario a una tutoría

```sql
-- Comentario general
INSERT INTO comentarios_tutoria (id_tutoria, id_profesor, comentario, tipo)
VALUES (1, 3, 'Excelente participación de los estudiantes', 'General');

-- Comentario específico para un estudiante
INSERT INTO comentarios_tutoria (id_tutoria, id_profesor, id_estudiante, comentario, tipo)
VALUES (1, 3, 1, 'Necesita reforzar conceptos básicos', 'Estudiante_Especifico');
```

### Consultas Avanzadas

Ver el archivo `DQL.sql` para consultas más complejas incluyendo:

- Tutorías filtradas por programa del estudiante
- Estadísticas de asistencia
- Reportes de ocupación de espacios
- Detección de conflictos de horario

---

## Características Principales

### 1. Control de Cupos

- Cada tutoría tiene un cupo máximo configurable
- El sistema actualiza automáticamente el cupo actual mediante triggers
- Previene inscripciones cuando no hay cupos disponibles

### 2. Filtrado por Programa

- Los estudiantes solo ven tutorías de materias de su programa
- Soporte para materias transversales (vistas por múltiples programas)
- Consideración del semestre actual del estudiante

### 3. Control de Asistencia Dual

- Registro de asistencia de estudiantes
- Registro de asistencia de tutores
- Detección de casos donde el estudiante asiste pero el tutor no

### 4. Gestión de Comentarios

- Comentarios generales sobre la tutoría
- Comentarios específicos por estudiante
- Historial completo de observaciones

### 5. Validaciones y Restricciones

- Un profesor no puede tener dos tutorías en la misma fecha y franja
- Un estudiante solo puede inscribirse una vez por tutoría
- El cupo actual no puede exceder el cupo máximo
- Validación de integridad referencial

---

## Estructura de Tablas

### Tablas de Jerarquía Académica

- `facultades`: Facultades de la universidad
- `departamentos`: Departamentos que ofertan materias
- `programas`: Programas académicos (Tecnología/Ingeniería)
- `materias`: Materias del sistema
- `programa_materia`: Relación programas-materias con semestralización

### Tablas de Usuarios

- `estudiantes`: Información de estudiantes
- `profesores`: Información de profesores/tutores
- `profesor_materia`: Materias que puede dictar cada profesor

### Tablas de Espacios y Horarios

- `espacios_fisicos`: Aulas, laboratorios, salas
- `franjas_horarias`: Horarios disponibles

### Tablas de Tutorías

- `tutorias`: Sesiones de tutoría programadas
- `inscripciones_tutoria`: Inscripciones de estudiantes
- `asistencias`: Asistencia de estudiantes
- `asistencia_tutor`: Asistencia de tutores
- `comentarios_tutoria`: Comentarios y observaciones

### Tablas de Auditoría

- `historial_cambios`: Registro de cambios en el sistema

---

## Vistas Disponibles

1. **v_tutorias_completas**: Información completa de todas las tutorías
2. **v_tutorias_disponibles**: Tutorías con cupos disponibles y estado Programada
3. **v_estudiantes_programas**: Estudiantes con información de su programa

---

## Triggers Implementados

1. **tr_inscripcion_insert**: Actualiza el cupo actual al insertar una inscripción
2. **tr_inscripcion_cancelar**: Actualiza el cupo actual al cancelar una inscripción
3. **tr_asistencia_registrada**: Actualiza el estado de la inscripción cuando se registra asistencia

---

## Usuarios y Permisos

El sistema incluye los siguientes usuarios predefinidos:

- **admin_tutorias**: Acceso completo (administración)
- **app_tutorias**: Lectura y escritura (aplicación web)
- **estudiante_tutorias**: Lectura y operaciones específicas (inscripciones)
- **profesor_tutorias**: Lectura y escritura limitada (gestión de tutorías)
- **reportes_tutorias**: Solo lectura (reportes y estadísticas)

---

## Escalabilidad

La base de datos está diseñada para ser escalable:

- **Múltiples programas**: Fácil agregar nuevos programas académicos
- **Múltiples facultades**: Soporte para todas las facultades
- **Materias transversales**: Sistema flexible para materias compartidas
- **Semestralización variable**: Una materia puede verse en diferentes semestres según el programa

### Ejemplo: Agregar una nueva carrera

```sql
-- 1. Insertar el programa
INSERT INTO programas (id_facultad, codigo, nombre, nivel, duracion_semestres)
VALUES (1, 'SIS-TEC', 'Tecnología en Sistemas', 'Tecnologico', 6);

-- 2. Asociar materias al programa
INSERT INTO programa_materia (id_programa, id_materia, semestre)
VALUES (3, 1, 1); -- Asociar Cálculo Diferencial al semestre 1
```

---

## Pruebas y Validación

### Pruebas Funcionales Realizadas

1. ✅ **Creación de tutorías**: Verificado que se pueden crear tutorías con todos los campos requeridos
2. ✅ **Inscripción de estudiantes**: Validado que los estudiantes pueden inscribirse a tutorías disponibles
3. ✅ **Control de cupos**: Confirmado que el sistema actualiza automáticamente los cupos
4. ✅ **Cancelación de inscripciones**: Verificado que se puede cancelar y libera el cupo
5. ✅ **Registro de asistencias**: Confirmado el registro de asistencia de estudiantes y tutores
6. ✅ **Comentarios**: Validado que se pueden agregar comentarios generales y específicos
7. ✅ **Restricciones de integridad**: Verificado que las restricciones de clave foránea funcionan correctamente
8. ✅ **Filtrado por programa**: Confirmado que las consultas filtran correctamente por programa del estudiante

### Validaciones Implementadas

- ✅ Un profesor no puede tener dos tutorías en la misma fecha y franja horaria
- ✅ Un estudiante solo puede inscribirse una vez por tutoría
- ✅ El cupo actual no puede exceder el cupo máximo
- ✅ Las fechas de tutorías deben ser válidas
- ✅ Las horas de fin deben ser mayores que las de inicio

### Manejo de Errores

El sistema maneja errores mediante:

- **Restricciones de integridad referencial**: Previene datos inconsistentes
- **Constraints CHECK**: Valida reglas de negocio
- **Triggers**: Mantiene consistencia automática
- **Índices únicos**: Previene duplicados

---

## Casos de Uso

### Caso 1: Estudiante busca tutorías disponibles

```sql
-- El estudiante con ID 1 ve solo tutorías de materias de su programa
SELECT DISTINCT
    t.id_tutoria,
    t.fecha,
    CONCAT(p.nombres, ' ', p.apellidos) AS profesor,
    m.nombre AS materia,
    (t.cupo_maximo - t.cupo_actual) AS cupos_disponibles
FROM tutorias t
INNER JOIN materias m ON t.id_materia = m.id_materia
INNER JOIN programa_materia pm ON m.id_materia = pm.id_materia
INNER JOIN estudiantes e ON pm.id_programa = e.id_programa
INNER JOIN profesores p ON t.id_profesor = p.id_profesor
WHERE e.id_estudiante = 1
AND t.estado = 'Programada'
AND (t.cupo_maximo - t.cupo_actual) > 0
AND t.fecha >= CURDATE();
```

### Caso 2: Profesor registra asistencia

```sql
-- Registrar asistencia de todos los estudiantes inscritos
INSERT INTO asistencias (id_tutoria, id_estudiante, asistio, registrado_por)
SELECT 
    it.id_tutoria,
    it.id_estudiante,
    TRUE, -- o FALSE según corresponda
    3 -- ID del profesor que registra
FROM inscripciones_tutoria it
WHERE it.id_tutoria = 1
AND it.estado = 'Inscrito';
```

### Caso 3: Detectar estudiantes que asistieron pero el tutor no

```sql
SELECT 
    t.id_tutoria,
    t.fecha,
    e.numero_documento,
    CONCAT(e.nombres, ' ', e.apellidos) AS estudiante,
    a.asistio AS estudiante_asistio,
    at.asistio AS tutor_asistio
FROM tutorias t
INNER JOIN asistencias a ON t.id_tutoria = a.id_tutoria
INNER JOIN estudiantes e ON a.id_estudiante = e.id_estudiante
LEFT JOIN asistencia_tutor at ON t.id_tutoria = at.id_tutoria
WHERE (at.asistio = FALSE OR at.asistio IS NULL)
AND a.asistio = TRUE;
```

---

## Capturas de Pantalla

### Diagrama de Base de Datos

Para ver el diagrama completo, importe el archivo `BDITT.dbm` en [DBDiagram.io](https://dbdiagram.io/) o visualice directamente [aquí.](https://dbdiagram.io/d/BDITT-ExpoTeleco2025-68aa409c1e7a6119674c7ed0)

### Estructura de Tablas

```
sistema_tutorias
├── Jerarquía Académica
│   ├── facultades
│   ├── departamentos
│   ├── programas
│   ├── materias
│   └── programa_materia
├── Usuarios
│   ├── estudiantes
│   ├── profesores
│   └── profesor_materia
├── Espacios y Horarios
│   ├── espacios_fisicos
│   └── franjas_horarias
├── Tutorías
│   ├── tutorias
│   ├── inscripciones_tutoria
│   ├── asistencias
│   ├── asistencia_tutor
│   └── comentarios_tutoria
└── Auditoría
    └── historial_cambios
```

---

## Mejoras Futuras o Recomendaciones

1. **Procedimientos almacenados**: Crear procedimientos para operaciones comunes
2. **Eventos programados**: Automatizar tareas como cerrar tutorías pasadas
3. **Índices adicionales**: Optimizar consultas frecuentes
4. **Particionamiento**: Para tablas grandes de historial
5. **Replicación**: Para alta disponibilidad
6. **Backup automatizado**: Scripts de respaldo programados

---

## Contribuciones

Este proyecto fue desarrollado como parte del trabajo académico del grupo de Telecomunicaciones de la UTS.



