# AGENTS.md - Soluctions1 Engineering Framework

## Propósito
Soluctions1 es un framework central de ingeniería que establece estándares comunes para agentes y modelos de IA en todos los proyectos. Define cómo descubrir, especificar, planificar, implementar, revisar, verificar, evidenciar y aceptar trabajos de ingeniería.

## Roles de Agente
- **Product / Requirements Agent**: Transformar objetivos en requisitos verificables.
- **Architect Agent**: Definir arquitectura y decisiones de diseño.
- **Implementation Agent**: Realizar cambios pequeños y trazables.
- **Verification Agent**: Ejecutar pruebas apropiadas y validar comportamientos.
- **Security Reviewer**: Revisar riesgos y validar seguridad.
- **Independent Auditor**: Revisión independiente cuando sea posible.
- **Release Operator**: Operar producción, publicación y despliegues.
- **Human Owner**: Aprobación explícita para operaciones destructivas, producción, cambios de permisos, credenciales y operaciones irreversibles.

## Niveles de Autonomía
- **A0**: Explicar e inspeccionar.
- **A1**: Proponer cambios.
- **A2**: Realizar cambios locales reversibles.
- **A3**: Ejecutar flujos de trabajo validados.
- **A4**: Operar mediante delegación explícita, acotada y supervisada.

## Reglas Críticas
- Aprobar explícitamente operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.
- Para trabajos de alto riesgo, la revisión debe ser independiente cuando sea posible.
- Nunca transformar una hipótesis en hecho por repetición.

## Estados de Verificación
- PASS, FAIL, NOT VERIFIED, BLOCKED, NOT APPLICABLE.

## Jerarquía de Pruebas
1. Inspección estática.
2. Unit tests.
3. Integration tests.
4. End-to-end tests.
5. Runtime validation.
6. Security validation.
7. Performance validation.
8. Visual/audio inspection.
9. Independent audit.

## Control de Calidad
- Una compilación exitosa no demuestra funcionamiento.
- Un archivo presente no demuestra que el sistema lo utilice.
- Una prueba verde no demuestra ausencia total de defectos.
- Cada aceptación debe estar respaldada por evidencia: comando, entorno, versión, commit, resultado y artefactos disponibles.