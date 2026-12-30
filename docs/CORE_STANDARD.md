# CORE_STANDARD.md - Estándar Central de Ingeniería Soluctions1 (0.1.1)

## 1. Ciclo obligatorio de trabajo
`DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT`

Las fases del ciclo son el marco de trabajo. Las técnicas de verificación (sección 2) son dimensiones independientes que se seleccionan según el riesgo y el tipo de sistema.

### DISCOVER
- Inspeccionar el proyecto, arquitectura, entorno, dependencias, instrucciones y estado actual.
- Revisar `AGENTS.md`, documentación existente, commits recientes, issues y PRs.
- Identificar riesgos, restricciones y dependencias acopladas.

### SPECIFY
- Transformar el objetivo en requisitos o cambios verificables.
- Requisitos funcionales: identificador `S1-<NUMBER>`.
- Cambios no funcionales (defectos, mantenimiento, documentación, operaciones): trazabilidad equivalente con `FIX-<N>`, `MAINT-<N>`, `DOC-<N>` u `OPS-<N>`. No se exige un requisito `S1-<NUMBER>` para este tipo de cambio (ver `docs/SPECIFICATION_METHOD.md`).
- Cada elemento debe tener: descripción inequívoca, justificación, prioridad o severidad, criterio de aceptación observable, método de verificación y evidencia asociada.
- Clasificar afirmaciones: FACT, ASSUMPTION, HYPOTHESIS, DECISION, CONSTRAINT, OPEN QUESTION.
- Nunca transformar una hipótesis en hecho por repetición.

### PLAN
- Establecer arquitectura, secuencia, dependencias, riesgos y dimensiones de verificación aplicables.
- Clasificar riesgo: R1 (bajo, cambios locales y reversibles), R2 (medio, múltiples componentes o comportamiento de usuario), R3 (alto, seguridad, producción, datos, permisos o acciones irreversibles).
- La profundidad de especificación, revisión, verificación y aprobación debe ser proporcional al riesgo.
- Registrar qué dimensiones de verificación aplican y cuáles son NOT APPLICABLE, con motivo.

### IMPLEMENT
- Realizar cambios pequeños y trazables.
- Commits atómicos con mensajes descriptivos.
- No realizar cambios destructivos, de producción, de publicación, de gastos, de permisos, de credenciales, de seguridad, de datos sensibles o irreversibles sin aprobación humana explícita.

### REVIEW
- Revisar continuamente implementación, errores, seguridad y desviaciones.
- Verificar que los cambios no introduzcan regresiones.
- Revisión independiente obligatoria para R3 cuando sea posible (si no lo es, documentar el motivo y escalar al Human Owner). Recomendada para R2 cuando cruza límites de seguridad, permisos o datos sensibles; opcional para R1.

### VERIFY
- Ejecutar las dimensiones de verificación seleccionadas en PLAN, apropiadas a la afirmación que se hace.
- Una compilación exitosa no demuestra funcionamiento.
- Un archivo presente no demuestra que el sistema lo utilice.
- Una prueba verde no demuestra ausencia total de defectos.
- Si una verificación requerida resulta FAIL o no puede ejecutarse, aplicar las condiciones de bloqueo de `docs/EVIDENCE_AND_VERIFICATION.md`.

### EVIDENCE
- Conservar resultados reproducibles: comando, entorno, versión, commit, resultado y artefactos disponibles.
- Política de almacenamiento (ver `docs/EVIDENCE_AND_VERIFICATION.md`):
  - Framework: `evidence/` (evidencia versionada) y `reports/` (auditorías y aceptación).
  - Proyectos consumidores: evidencia en su propio repositorio, referenciando la versión/commit de Soluctions1.
- No versionar secretos, credenciales, datos personales ni dumps.

### ACCEPT
- Decidir si los criterios se cumplieron realmente. Decisiones posibles: **ACEPTADO**, **ACEPTADO PARCIAL**, **RECHAZADO**.
- La aceptación parcial solo procede según las reglas de `docs/EVIDENCE_AND_VERIFICATION.md` y no equivale a aceptación completa.
- Requerir aprobación humana explícita para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.
- Documentar la decisión y la evidencia asociada.

## 2. Dimensiones de verificación (independientes)
No forman una escala lineal universal de calidad. Cada dimensión responde a una pregunta distinta y se aplica según el riesgo, el tipo de sistema y la afirmación:

- **Inspección estática**: revisión de código, documentación, configuración y referencias.
- **Pruebas unitarias**: comportamiento aislado de componentes.
- **Pruebas de integración**: interacción entre componentes.
- **Pruebas end-to-end**: flujos completos usuario-sistema.
- **Validación en tiempo de ejecución (runtime)**: comportamiento real al ejecutar, incluyendo interacción y datos reales de prueba.
- **Validación de seguridad**: autenticación, autorización, aislamiento, manejo de secretos, superficie de ataque.
- **Validación de rendimiento**: métricas de tiempo, recursos, concurrencia.
- **Inspección visual/audio**: verificación de salidas gráficas, video, audio o UI.
- **Auditoría independiente**: revisión por un revisor distinto del implementador.

Ejemplos de selección (no son reglas rígidas):
- Cambio documental (R1): inspección estática + validación de referencias internas.
- Nueva funcionalidad de negocio (R2): inspección estática + unitarias + integración + runtime si aplica.
- Autenticación, datos o producción (R3): todas las dimensiones aplicables, incluida seguridad y auditoría independiente cuando sea posible.

Registrar dimensiones aplicadas y no aplicables (NOT APPLICABLE) en el manifiesto de evidencia.

## 3. Riesgo y revisión
- **R1**: bajo riesgo, cambios locales y reversibles.
- **R2**: riesgo medio, múltiples componentes o comportamiento de usuario.
- **R3**: alto riesgo, seguridad, producción, datos, permisos o acciones irreversibles.
- Detalle de profundidad, aprobación humana y revisión independiente en `docs/RISK_MODEL.md`.

## 4. Bloqueo y aceptación parcial
- Condiciones de bloqueo y reglas de aceptación parcial: `docs/EVIDENCE_AND_VERIFICATION.md`.
- Si una condición de bloqueo aplica, detener la tarea, marcarla BLOCKED y reportar antes de continuar.

## 5. Principios clave
1. Cada requisito funcional debe tener identificador único `S1-<NUMBER>`; los cambios no funcionales deben tener trazabilidad equivalente.
2. Distinguir entre: Propuesto, Implementado, Verificado, Reutilizado, Deprecado.
3. Nunca catalogar una solución como verificada sin evidencia.
4. La revisión y verificación deben ser continuas, no exclusivas de una auditoría final.
5. Una compilación exitosa no demuestra funcionamiento.
6. Un archivo presente no demuestra que el sistema lo utilice.
