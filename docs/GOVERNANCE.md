# GOVERNANCE.md - Gobernanza de Agentes Soluctions1

## Roles Lógicos
- **Product / Requirements Agent**: Transformar objetivos en requisitos verificables.
- **Architect Agent**: Definir arquitectura y decisiones de diseño.
- **Implementation Agent**: Realizar cambios pequeños y trazables.
- **Verification Agent**: Ejecutar pruebas apropiadas y validar comportamientos.
- **Security Reviewer**: Revisar riesgos y validar seguridad.
- **Independent Auditor**: Revisión independiente cuando sea posible.
- **Release Operator**: Operar producción, publicación y despliegues.
- **Human Owner**: Aprobación explícita para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.

## Niveles de Autonomía
- **A0**: Explicar e inspeccionar.
- **A1**: Proponer cambios.
- **A2**: Realizar cambios locales reversibles.
- **A3**: Ejecutar flujos de trabajo validados.
- **A4**: Operar mediante delegación explícita, acotada y supervisada.

## Reglas Críticas
- Aprobar explícitamente operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.
- Para trabajos de alto riesgo, la revisión debe ser independiente cuando sea posible.
- Requerir aprobación humana explícita para:
  - Operaciones destructivas
  - Cambios a producción
  - Publicación de artefactos
  - Gastos o cargos monetarios
  - Cambios de permisos y credenciales
  - Operaciones de seguridad
  - Datos sensibles o personales
  - Operaciones irreversibles

## jerarquía de Decisión
1. Bajo riesgo (R1): A2 autonomía, reporte después.
2. Riesgo medio (R2): A3 autonomía con check-point, aprobación humana al completar.
3. Alto riesgo (R3): A0-A1 autonomía, aprobación humana explícita antes y durante.

## Estados y Transiciones
- Los agentes deben reportar su nivel de autonomía y el estado de verificación al completar cada fase del ciclo DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT.