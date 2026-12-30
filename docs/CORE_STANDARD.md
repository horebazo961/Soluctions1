# CORE_STANDARD.md - Estándar Central de Ingeniería Soluctions1

## Ciclo Obligatorio
`DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT`

### DISCOVER
- Inspeccionar el proyecto, arquitectura, entorno, dependencias, instrucciones y estado actual.
- Revisar `AGENTS.md`, documentación existente, commits recientes, issues y PRs.
- Identificar riesgos, restricciones y dependencias acopladas.

### SPECIFY
- Transformar el objetivo en requisitos verificables.
- Cada requisito debe tener: identificador único, descripción inequívoca, justificación, prioridad, criterio de aceptación observable, método de verificación y evidencia asociada.
- Clasificar afirmaciones: FACT, ASSUMPTION, HYPOTHESIS, DECISION, CONSTRAINT, OPEN QUESTION.
- Nunca transformar una hipótesis en hecho por repetición.

### PLAN
- Establecer arquitectura, secuencia, dependencias, riesgos y pruebas.
- Clasificar riesgo: R1 (bajo, cambios locales y reversibles), R2 (medio, múltiples componentes o comportamiento de usuario), R3 (alto, seguridad, producción, datos, permisos o acciones irreversibles).
- La profundidad de especificación, revisión, pruebas y aprobación debe ser proporcional al riesgo.

### IMPLEMENTAR
- Realizar cambios pequeños y trazables.
- Commit atómicos con mensajes descriptivos.
- No realizar cambios destructivos, de producción, de publicación, de gastos, de permisos, de credenciales, de seguridad, de datos sensibles o irreversibles sin aprobación humana explícita.

### REVIEW
- Revisar continuamente implementación, errores, seguridad y desviaciones.
- Revisión independiente cuando sea posible para trabajos de alto riesgo.
- Verificar que los cambios no introduzcan regresiones.

### VERIFY
- Ejecutar pruebas apropiadas al comportamiento que se afirma.
- Jerarquía: inspección estática → unit tests → integration tests → end-to-end tests → runtime validation → security validation → performance validation → visual/audio inspection → independent audit.
- Una compilación exitosa no demuestra funcionamiento.
- Una prueba verde no demuestra ausencia total de defectos.

### EVIDENCE
- Conservar resultados reproducibles.
- Cada aceptación debe estar respaldada por evidencia: comando, entorno, versión, commit, resultado y artefactos disponibles.
- Las evidencias se guardan en `knowledge/evidence/` con nombre `<identificador>_<descripcion>.md`.

### ACCEPT
- Decidir si los requisitos se cumplieron realmente.
- Requerir aprobación humana explícita para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.
- Documentar la decisión y la evidencia asociada.

## Estados de Verificación
- PASS, FAIL, NOT VERIFIED, BLOCKED, NOT APPLICABLE.

## Clasificación de Riesgo
- **R1**: bajo riesgo, cambios locales y reversibles.
- **R2**: riesgo medio, múltiples componentes o comportamiento de usuario.
- **R3**: alto riesgo, seguridad, producción, datos, permisos o acciones irreversibles.

## Principios Clave
1. Cada requisito debe tener identificador único.
2. Distinguir entre: Propuesto, Implementado, Verificado, Reutilizado, Deprecado.
3. Nunca catalogar una solución como verificada sin evidencia.
4. La revisión y verificación deben ser continuas, no exclusiva una auditoría final.
5. Una compilación exitosa no demuestra funcionamiento.
6. Un archivo presente no demuestra que el sistema lo utilice.