# ENGINEERING_PRINCIPLES.md - Principios de Ingeniería Soluctions1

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
- La profundidad de especificación, revisión, pruebas y aprobación debe ser proporcional al riesgo:
  - R1 (bajo): especificación ligera, revisión informal, unit tests.
  - R2 (medio): especificación completa, revisión por par, integration tests.
  - R3 (alto): especificación completa, revisión independiente, unit + integration + E2E + security + performance, aprobación humana explícita.

### 4. Autonomous Levels Respect
- A0: Explicar e inspeccionar.
- A1: Proponer cambios.
- A2: Realizar cambios locales reversibles.
- A3: Ejecutar flujos de trabajo validados.
- A4: Operar mediante delegación explícita, acotada y supervisada.
- Aprobar explícitamente operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.

### 5. Version Fixing
- Cada proyecto consumidor debe fijar una versión o commit del framework.
- Si actualizamos el estándar, no cambiamos silenciosamente las reglas de proyectos en desarrollo.
- No actualizar framework silenciosamente sin documentación y aprobación.

### 6. Small, Traceable Changes
- Realizar cambios pequeños y trazables.
- Commit atómicos con mensajes descriptivos.
- Cada cambio debe rastrearse hasta un requisito S1-<NUMBER>.

### 7. Continuous Review and Verification
- La revisión y verificación deben ser continuas, no exclusivamente una auditoría final.
- Revisar continuamente implementación, errores, seguridad y desviaciones.
- Para trabajos de alto riesgo, la revisión debe ser independiente cuando sea posible.

### 8. Knowledge Reusability
- Cada patrón debe distinguir entre: Propuesto, Implementado, Verificado, Reutilizado, Deprecado.
- No catalogar una solución como verificada sin evidencia.
- Registrar principios, patrones verificados, decisiones arquitectónicas, errores recurrentes, causas raíz, soluciones probadas, limitaciones y lecciones aprendidas.

## Aplicación Práctica
Estos principios deben aplicarse en todos los proyectos que integren Soluctions1, independientemente de la tecnología o dominio. La violación de cualquier principio debe reportarse y documentarse como bloqueo (BLOCKED) en el estado de verificación.