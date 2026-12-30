# GOVERNANCE.md - Gobernanza de Agentes Soluctions1 (0.1.1)

## Roles Lógicos
- **Product / Requirements Agent**: Transformar objetivos en requisitos verificables.
- **Architect Agent**: Definir arquitectura y decisiones de diseño.
- **Implementation Agent**: Realizar cambios pequeños y trazables.
- **Verification Agent**: Ejecutar verificaciones apropiadas y validar comportamientos.
- **Security Reviewer**: Revisar riesgos y validar seguridad.
- **Independent Auditor**: Revisión independiente cuando sea posible y requerida.
- **Release Operator**: Operar producción, publicación y despliegues.
- **Human Owner**: Aprobación explícita para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.

No es obligatorio usar modelos distintos para cada rol. Para trabajos de alto riesgo, la revisión debe ser independiente del implementador cuando sea posible.

## Niveles de Autonomía y Límites

### A0 - Explicar e inspeccionar
- Permitido: leer archivos, inspeccionar estado, explicar, proponer diagnóstico.
- Prohibido: modificar archivos, ejecutar comandos que muten estado, acceder a secretos.

### A1 - Proponer cambios
- Permitido: A0 + redactar especificaciones, planes, parches propuestos o ADRs sin aplicarlos.
- Prohibido: escribir en el repositorio o en sistemas externos.

### A2 - Cambios locales reversibles
- Permitido: A1 + editar archivos locales del workspace y ejecutar comandos locales reversibles (con rollback identificable).
- Prohibido: producción, publicación, operaciones destructivas, cambios de credenciales/permisos, datos sensibles, acciones irreversibles.
- Requisito: dejar evidencia y poder revertir el cambio.

### A3 - Ejecutar flujos de trabajo validados
- Permitido: A2 + ejecutar flujos predefinidos y validados, con entradas acotadas y verificaciones intermedias.
- Prohibido: cambiar la definición del flujo, ampliar permisos o actuar fuera del alcance del flujo; detenerse ante condiciones inesperadas.
- Requisito: el flujo debe estar documentado y haber sido validado previamente.

### A4 - Operar mediante delegación explícita, acotada y supervisada
- Permitido: ejecutar acciones dentro de un alcance explícitamente delegado por el Human Owner (acciones, entorno, duración, límites).
- Prohibido: ampliar el alcance sin nueva aprobación; actuar sin supervisión definida.
- Requisito: registrar la aprobación (quién, alcance, fecha, condiciones) y la evidencia de la ejecución.

## Reglas Críticas
- Requerir aprobación humana explícita (Human Owner o autoridad delegada documentada) para:
  - Operaciones destructivas.
  - Cambios a producción o despliegues.
  - Publicación de artefactos, releases o versiones.
  - Gastos o cargos monetarios.
  - Cambios de permisos y credenciales.
  - Operaciones de seguridad.
  - Datos sensibles o personales.
  - Operaciones irreversibles o sin rollback comprobado.
- El agente no puede autoaprobar estas operaciones.
- La aprobación debe registrar: quién aprueba, alcance, entorno, commit/versión, fecha y condiciones. Un cambio fuera del alcance aprobado requiere nueva aprobación.
- Para trabajos de alto riesgo, la revisión debe ser independiente cuando sea posible. Si no es posible, documentar el motivo y escalar al Human Owner.

## Jerarquía de Decisión (proporcional al riesgo)
| Riesgo | Autonomía operable | Revisión | Aprobación humana |
|--------|--------------------|----------|-------------------|
| R1 | A2 (cambios locales reversibles) | Auto-revisión o par informal | No requerida salvo operación de la lista crítica; reportar después |
| R2 | A2–A3 según validación del flujo | Revisión por par / Architect Agent | Notificación al completar; aprobación humana previa solo si aplica la lista crítica |
| R3 | A0–A1 hasta aprobación; A4 o A2 acotado tras aprobación | Independiente (Security Reviewer si cruza seguridad); si no disponible, escalar al Human Owner | Human Owner explícita antes de iniciar; Release Operator para despliegue/publicación |

## Estados y Transiciones
- Los agentes deben reportar su nivel de autonomía y el estado de verificación al completar cada fase del ciclo `DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT`.
- Estados permitidos: PASS, FAIL, NOT VERIFIED, BLOCKED, NOT APPLICABLE.
- Si una acción excede el nivel de autonomía permitido, el agente debe detenerse y solicitar aprobación o delegación explícita.
