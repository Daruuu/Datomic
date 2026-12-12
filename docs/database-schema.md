# Guía del esquema de datos

Esta guía describe las tablas del panel **Your data** del módulo SQLite. La estación contiene tripulantes, cubiertas, módulos, escuadrones, misiones y registros de actividad. Los nombres visibles y las fechas pueden variar según el usuario: consulta tus propios datos antes de escribir filtros.

Para entender el esquema, sigue este orden: **qué representa cada fila → qué datos contiene → cómo se identifica → con qué otras tablas se relaciona**.

## 1. Qué representa cada tabla

| Tabla | Qué representa una fila | Para qué consultarla |
| --- | --- | --- |
| `crew` | Un miembro de la tripulación. | Consultar su indicativo, rango, estado, asignaciones y métricas. |
| `deck` | Una cubierta de la estación. | Obtener el nombre de una cubierta. |
| `module` | Un módulo de la estación. | Obtener el nombre de un módulo. |
| `squad` | Un escuadrón. | Consultar su nombre y el módulo al que está asociado. |
| `mission` | Una misión. | Consultar su código, módulo, fecha de inicio y duración. |
| `mission_log` | Un registro de actividad de un tripulante en una misión. | Consultar las horas y anomalías registradas en esa actividad. |

Aquí `module` pertenece al modelo de la estación; no representa los módulos de ejercicios del repositorio.

Una fila de `mission_log` no representa un tripulante completo ni una misión completa. Un tripulante puede tener varios registros y una misión puede aparecer en registros de distintos tripulantes. No asumas que cada pareja de tripulante y misión solo aparece una vez sin comprobarlo.

## 2. Cómo leer las columnas

Los tipos que muestra el panel son:

- `integer`: números enteros, incluidos identificadores y contadores.
- `real`: números que permiten decimales.
- `text`: texto; en este esquema también se utiliza para las fechas.

El tipo no indica por sí solo si una columna es única, admite `NULL` o tiene una relación obligatoria con otra tabla. `NULL` representa un valor ausente o desconocido; no equivale a cero ni a una cadena vacía.

### `crew`: tripulación

| Columna | Tipo | Significado |
| --- | --- | --- |
| `id` | `integer` | Identificador del tripulante. |
| `callsign` | `text` | Indicativo del tripulante. |
| `grade` | `text` | Rango. |
| `status` | `text` | Estado del tripulante. |
| `module_id` | `integer` | Identificador del módulo asociado. |
| `squad_id` | `integer` | Identificador del escuadrón asociado. |
| `deck_id` | `integer` | Identificador de la cubierta asociada. |
| `joined_on` | `text` | Fecha de incorporación. |
| `mission_hours` | `integer` | Horas acumuladas de misión que figuran en la ficha. |
| `incident_count` | `integer` | Contador de incidentes del tripulante. |
| `uptime_pct` | `real` | Porcentaje de disponibilidad. |

Puedes agrupar estas columnas mentalmente: identificación (`id`), descripción (`callsign`, `grade`, `status`), relaciones (columnas terminadas en `_id`), fecha (`joined_on`) y métricas (las tres últimas).

### `deck`, `module` y `squad`: organización de la estación

`deck` y `module` tienen la misma forma: `id` (`integer`) identifica la entidad y `name` (`text`) contiene su nombre. Que compartan estructura no significa que representen lo mismo.

`squad` contiene `id` (`integer`), `name` (`text`) y `module_id` (`integer`), que vincula el escuadrón con un módulo.

### `mission`: misiones

| Columna | Tipo | Significado |
| --- | --- | --- |
| `id` | `integer` | Identificador de la misión. |
| `code` | `text` | Código de la misión. |
| `module_id` | `integer` | Identificador del módulo asociado. |
| `started_on` | `text` | Fecha de inicio. |
| `duration_h` | `integer` | Duración de la misión en horas. |

### `mission_log`: registros de actividad

| Columna | Tipo | Significado |
| --- | --- | --- |
| `id` | `integer` | Identificador del registro. |
| `crew_id` | `integer` | Identificador del tripulante. |
| `mission_id` | `integer` | Identificador de la misión. |
| `logged_on` | `text` | Fecha del registro. |
| `hours` | `integer` | Horas de actividad de este registro. |
| `anomalies` | `integer` | Anomalías contabilizadas en este registro. |

## 3. Cómo se relacionan las tablas

Las columnas terminadas en `_id` permiten localizar información en otras tablas. Por sus nombres y el contexto, estas son las relaciones esperables:

| Columna de origen | Identificador de destino |
| --- | --- |
| `crew.deck_id` | `deck.id` |
| `crew.module_id` | `module.id` |
| `crew.squad_id` | `squad.id` |
| `squad.module_id` | `module.id` |
| `mission.module_id` | `module.id` |
| `mission_log.crew_id` | `crew.id` |
| `mission_log.mission_id` | `mission.id` |

Por ejemplo, si un tripulante tiene `deck_id = 3`, busca la fila con `id = 3` en `deck` para conocer el nombre de su cubierta. No relaciones tablas por sus nombres visibles: utiliza los identificadores correspondientes.

El panel de la captura muestra nombres y tipos, pero no las restricciones. Las relaciones anteriores se deducen del esquema; para confirmar claves primarias, claves foráneas, unicidad y valores obligatorios, consulta la definición de las tablas. En SQLite, si el playground permite estas consultas, puedes inspeccionarlas con:

```sql
PRAGMA table_info(crew);
PRAGMA foreign_key_list(crew);
```

Al relacionar tablas, piensa cuántas filas pueden coincidir. Un tripulante puede tener varios registros en `mission_log`: un `JOIN` entre ambas tablas puede devolver varias filas para la misma persona. Por eso, contar las filas de ese resultado no siempre equivale a contar tripulantes. Un `INNER JOIN` también deja fuera a los tripulantes que no tengan registros coincidentes.

## 4. Medidas que no debes confundir

| Columna | Qué mide |
| --- | --- |
| `crew.mission_hours` | Total acumulado que figura en la ficha del tripulante. |
| `mission_log.hours` | Horas de un registro concreto de actividad. |
| `mission.duration_h` | Duración de una misión. |

El enunciado distingue expresamente **cumulative mission hours** (`crew.mission_hours`) de **logged hours** (`mission_log.hours`). No asumas que el total de la ficha coincide con la suma de los registros. Un tripulante puede no tener ninguna entrada en `mission_log`.

Tampoco presupongas que `crew.incident_count` equivale a la suma de `mission_log.anomalies`: son columnas distintas y debes seguir la medida que pida el ejercicio.

## 5. Cómo explorar los datos antes de resolver un ejercicio

Ejecuta estas consultas por separado para ver ejemplos pequeños:

```sql
SELECT * FROM deck LIMIT 5;
SELECT * FROM crew LIMIT 5;
SELECT * FROM mission_log LIMIT 5;
```

Fíjate en el formato de las fechas, los valores ausentes y los identificadores que se repiten. `LIMIT 5` limita la cantidad de filas; sin `ORDER BY`, no garantiza cuáles aparecen ni su orden.

Para descubrir los valores disponibles de una categoría:

```sql
SELECT DISTINCT grade FROM crew;
SELECT DISTINCT status FROM crew;
```

Así puedes comprobar cómo están escritos los valores antes de utilizarlos en un filtro. Para buscar valores ausentes, utiliza `IS NULL`, no `= NULL`:

```sql
SELECT id, callsign
FROM crew
WHERE squad_id IS NULL;
```

Esta consulta puede no devolver filas; sirve para comprobar si hay tripulantes sin un escuadrón indicado.

## 6. Cómo pasar del enunciado a una consulta

Antes de escribir SQL, responde:

1. **¿Qué debe representar cada fila del resultado?** Un tripulante, una misión, un escuadrón, un resumen por grupo, etc.
2. **¿Qué columnas debo devolver y en qué orden?** Selecciona solo las que pide el enunciado.
3. **¿En qué tabla está cada dato?** Comprueba si basta con una tabla o necesitas relacionar varias.
4. **¿Qué condiciones deben cumplirse?** Identifica columnas, operadores y valores del filtro.
5. **¿Necesito agrupar, ordenar o limitar filas?** Hazlo según lo que pida el ejercicio.
6. **¿Qué ocurre con los `NULL`, los duplicados y las filas sin relaciones?** Revisa si afectan al resultado.

Por ejemplo: «Devuelve el indicativo y el rango de los tripulantes cadetes que estén en reserva».

- Cada fila del resultado representa un tripulante.
- Las columnas solicitadas son `callsign` y `grade`.
- Todos los datos necesarios están en `crew`.
- Deben cumplirse las dos condiciones: rango `cadet` y estado `reserve`.
- No se necesita otra tabla ni una agregación.

```sql
SELECT callsign, grade
FROM crew
WHERE grade = 'cadet'
  AND status = 'reserve';
```

Usa esta misma secuencia para los siguientes ejercicios. Comprender qué representa cada fila y cómo puede multiplicarse al relacionar tablas es más útil que memorizar sus columnas.
