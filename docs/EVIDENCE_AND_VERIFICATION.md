# EVIDENCE_AND_VERIFICATION.md - Evidencia y Verificación Soluctions1 (0.1.1)

## Estados de Verificación (obligatorios)
- **PASS**: la verificación se ejecutó y respalda la afirmación.
- **FAIL**: la verificación se ejecutó y no respalda la afirmación.
- **NOT VERIFIED**: la verificación no se ha ejecutado.
- **BLOCKED**: la verificación no puede ejecutarse por una restricción bloqueante (falta de acceso, entorno, aprobación, dependencia o herramienta).
- **NOT APPLICABLE**: la dimensión o criterio no aplica; debe indicarse el motivo.

## Dimensiones de Verificación
No es una jerarquía ni una escala lineal universal. Cada dimensión responde a una pregunta distinta; se seleccionan según riesgo, tipo de sistema y afirmación:

| Dimensión | Pregunta que responde | Ejemplos de aplicación |
|-----------|----------------------|------------------------|
| Inspección estática | ¿El contenido, estructura y referencias son correctos? | Documentación, código, configuración |
| Pruebas unitarias | ¿El componente aislado cumple su contrato? | Funciones, clases, módulos |
| Pruebas de integración | ¿Los componentes interactúan correctamente? | API + BD, servicios |
| Pruebas end-to-end | ¿El flujo completo usuario-sistema funciona? | Login, checkout |
| Validación runtime | ¿Se comporta como se afirma al ejecutarse? | Gameplay, render, watcher |
| Validación de seguridad | ¿Se cumplen las propiedades de seguridad? | AuthZ, aislamiento, secretos |
| Validación de rendimiento | ¿Cumple métricas de tiempo/recursos? | FPS, latencia, concurrencia |
| Inspección visual/audio | ¿La salida gráfica/sonora es aceptable? | Video, UI, animaciones |
| Auditoría independiente | ¿Un revisor distinto confirma la evidencia? | R3, seguridad, datos |

Registrar en el manifiesto de evidencia qué dimensiones se aplicaron y cuáles son NOT APPLICABLE con motivo.

### Aplicabilidad según riesgo y tipo de sistema
La selección combina el nivel de riesgo (R1-R3) con el tipo de sistema/afirmación:

| Tipo de sistema / afirmación | R1 (bajo) | R2 (medio) | R3 (alto) |
|------------------------------|-----------|------------|-----------|
| Documentación / configuración | Inspección estática y enlaces | Estática + revisión por par | Estática + revisión independiente |
| Backend / API / lógica de negocio | Estática + unitarias | Estática + unitarias + integración + runtime | Todas las aplicables, incluida seguridad y auditoría independiente |
| Frontend / UI | Estática + inspección visual si aplica | Unitarias/integración + runtime + inspección visual | Aplicables + seguridad (authZ, datos) + independiente |
| Juego / video / render | Estática + runtime/visual si aplica | Runtime + inspección visual/audio + rendimiento si el requisito lo exige | Aplicables + seguridad si hay datos/red + independiente |
| Seguridad / datos personales / aislamiento | No aplica como R1 | Unitarias/integración + seguridad + runtime | Unitarias/integración/E2E + seguridad + runtime + auditoría independiente; rendimiento si aplica |
| Operaciones / despliegue | Estática | Estática + verificación del flujo + runtime acotado | Aprobación humana + todas las aplicables + Release Operator |

Una dimensión no listada como obligatoria puede ser NOT APPLICABLE con motivo. Si el requisito declara rendimiento, seguridad o salida visual, la dimensión correspondiente pasa a ser obligatoria independientemente del nivel de riesgo.

## Requisitos de Evidencia
Cada aceptación debe estar respaldada por evidencia que incluya:
- **Comando**: comando exacto ejecutado.
- **Entorno**: sistema operativo/versión, configuración, dependencias.
- **Versión**: versión del framework, lenguaje, herramientas.
- **Commit**: commit donde se realizó el cambio (o commit de referencia para evidencia generada después).
- **Resultado**: salida completa o resumen fiel con estado PASS/FAIL.
- **Artefactos disponibles**: archivos, capturas, logs o reportes generados y su ubicación.

## Política de Almacenamiento de Evidencia

### Framework Soluctions1
- `evidence/`: evidencia versionada del propio framework (manifiestos, resultados pequeños en texto/Markdown, referencias a artefactos).
- `reports/`: informes de auditoría, aceptación, compatibilidad y reportes generados por validador.

### Proyectos consumidores
- La evidencia vive en el repositorio del proyecto consumidor (por ejemplo, su propia carpeta `evidence/`), no en este repositorio.
- Debe referenciar la versión o commit de Soluctions1 utilizado.

### Qué se versiona
- Manifiestos de evidencia en Markdown.
- Salidas de texto pequeñas y reproducibles.
- Referencias (ruta, hash, commit) a artefactos externos.

### Qué se conserva localmente o fuera del repositorio
- Artefactos grandes (videos, capturas pesadas, dumps, binarios de build).
- Logs extensos o efímeros.
- Cualquier artefacto que contenga datos sensibles.

### Artefactos que pueden contener datos sensibles
- Logs de ejecución, capturas de pantalla con datos reales, dumps de base de datos, configuraciones, tokens, credenciales.
- Nunca versionar secretos ni datos personales. Redactar o almacenar fuera del repositorio en un almacén seguro con acceso controlado.

### Referenciar evidencia externa
Indicar: ubicación, condiciones de acceso, hash o versión, commit asociado y responsable. Si no hay acceso reproducible, el estado no puede ser PASS pleno.

### Relación con requisitos y commits
- Cada registro debe vincular el criterio (`S1-<NUMBER>` o trazabilidad equivalente `FIX/MAINT/DOC/OPS`) con el commit y la evidencia.

## Formato de Registro de Evidencia (ejemplo ilustrativo)
```markdown
# Evidencia S1-XXX

**Comando**: `<comando exacto>`
**Entorno**: `<sistema/versión, dependencias>`
**Versión**: `Soluctions1 0.1.1, <herramienta/versión>`
**Commit**: `<hash verificado>`
**Resultado**: PASS `<resumen de salida>`
**Artefactos**: `<rutas o referencia externa>`
```

## Aceptación Completa, Parcial, Rechazo y Bloqueo

### Aceptación completa (ACEPTADO)
Todos los criterios obligatorios son PASS (los NOT APPLICABLE están justificados) y la evidencia requerida existe y es reproducible.

### Aceptación parcial (ACEPTADO PARCIAL)
- Al menos un criterio es PASS y al menos uno es FAIL, NOT VERIFIED o BLOCKED.
- Debe listar los criterios pendientes, su estado, responsable, plan de remediación y plazo.
- No equivale a aceptación completa.
- En R3, la aceptación parcial requiere aprobación explícita del Human Owner; los criterios de seguridad, integridad o datos sensibles en estado no PASS bloquean la aceptación.

### Rechazo (RECHAZADO / FAIL)
Un criterio obligatorio es FAIL y no existe justificación aceptada. Se debe corregir y volver a verificar.

### Condiciones de Bloqueo (BLOCKED)
Marcar la tarea BLOCKED y detenerse/reportar cuando:
1. Falta acceso, entorno, dependencia o herramienta necesaria para verificar.
2. Una verificación requerida es FAIL y no puede corregirse dentro del alcance.
3. No se obtuvo aprobación humana requerida (R3) o no hay revisor independiente disponible sin escalamiento documentado.
4. Los requisitos son contradictorios o ambiguos y no permiten un criterio de aceptación observable.
5. Existe riesgo de pérdida de datos o cambio irreversible sin backup o aprobación.
6. Se detecta un secreto/credencial expuesta o un riesgo de seguridad inaceptable.

## Revisión Independiente
- Obligatoria para R3 cuando sea posible; si no, documentar y escalar al Human Owner.
- Recomendada para R2 que cruza seguridad, permisos o datos sensibles.
- Opcional para R1.
- Debe quedar registrada (revisor, fecha, resultado).
