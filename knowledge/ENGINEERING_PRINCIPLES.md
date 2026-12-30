# ENGINEERING_PRINCIPLES.md - Principios de Ingeniería Soluctions1 (0.1.1)

## Principios Fundamentales

### 1. Evidence Over Assertion
- Nunca afirmar que un sistema funciona sin evidencia reproducible.
- Toda aceptación debe estar respaldada por: comando, entorno, versión, commit, resultado y artefactos.
- Una compilación exitosa no demuestra funcionamiento.
- Un archivo presente no demuestra que el sistema lo utilice.
- Una prueba verde no demuestra ausencia total de defectos.

### 2. No Hypothesis as Fact
- Nunca transformar una hipótesis en hecho por repetición.
- Clasificar afirmaciones como: FACT (verificable), ASSUMPTION (suposición), HYPOTHESIS (no verificada), DECISION (elección), CONSTRAINT (restricción), OPEN QUESTION (pendiente).

### 3. Risk-Proportional Verification
- La profundidad de especificación, revisión, verificación y aprobación debe ser proporcional al riesgo:
  - R1 (bajo): especificación ligera, revisión informal, dimensiones proporcionales (p. ej. inspección estática y unitarias).
  - R2 (medio): especificación completa, revisión por par, integración y runtime cuando aplique.
  - R3 (alto): especificación completa con casos borde, revisión independiente cuando sea posible, dimensiones aplicables (seguridad, rendimiento, runtime, etc.) y aprobación humana explícita.
- Las dimensiones de verificación son independientes; no son una escala lineal universal.

### 4. Autonomous Levels Respect
- A0: Explicar e inspeccionar.
- A1: Proponer cambios.
- A2: Realizar cambios locales reversibles.
- A3: Ejecutar flujos de trabajo validados.
- A4: Operar mediante delegación explícita, acotada y supervisada.
- Requerir aprobación humana explícita para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles. Límites detallados en `docs/GOVERNANCE.md`.

### 5. Version Fixing
- Cada proyecto consumidor debe fijar una versión o commit del framework.
- Si se actualiza el estándar, no se cambian silenciosamente las reglas de proyectos en desarrollo.
- No actualizar el framework silenciosamente sin documentación y aprobación.

### 6. Small, Traceable Changes
- Realizar cambios pequeños y trazables.
- Commits atómicos con mensajes descriptivos.
- Cada cambio debe rastrearse a un requisito `S1-<NUMBER>` o tener trazabilidad equivalente para cambios no funcionales (`FIX-`, `MAINT-`, `DOC-`, `OPS-`). Ver `docs/SPECIFICATION_METHOD.md`.

### 7. Continuous Review and Verification
- La revisión y verificación deben ser continuas, no exclusivamente una auditoría final.
- Revisar continuamente implementación, errores, seguridad y desviaciones.
- Para trabajos de alto riesgo, la revisión debe ser independiente cuando sea posible; si no lo es, documentar y escalar.

### 8. Knowledge Reusability
- Cada patrón debe distinguir entre: Propuesto, Implementado, Verificado, Reutilizado, Deprecado.
- No catalogar una solución como verificada sin evidencia.
- Registrar principios, patrones verificados, decisiones arquitectónicas, errores recurrentes, causas raíz, soluciones probadas, limitaciones y lecciones aprendidas.

## Aplicación Práctica
Estos principios se aplican en todos los proyectos que integren Soluctions1, independientemente de la tecnología o dominio. La violación de un principio debe reportarse y documentarse como bloqueo (BLOCKED) en el estado de verificación.
