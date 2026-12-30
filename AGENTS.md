# AGENTS.md - Contrato de Agentes Soluctions1 (0.1.1)

## Propósito
Soluctions1 es un framework central de ingeniería que establece estándares comunes para agentes y modelos de IA en todos los proyectos. Define cómo descubrir, especificar, planificar, implementar, revisar, verificar, evidenciar y aceptar trabajos de ingeniería.

Este es el contrato de entrada principal para agentes compatibles (por ejemplo OpenCode). Los adaptadores específicos (`CLAUDE.md`, `.github/copilot-instructions.md`) derivan de este documento y no lo reemplazan.

## Ciclo Obligatorio
`DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT`

Ver detalle en `docs/CORE_STANDARD.md`.

## Roles de Agente
- **Product / Requirements Agent**: Transformar objetivos en requisitos verificables.
- **Architect Agent**: Definir arquitectura y decisiones de diseño.
- **Implementation Agent**: Realizar cambios pequeños y trazables.
- **Verification Agent**: Ejecutar verificaciones apropiadas y validar comportamientos.
- **Security Reviewer**: Revisar riesgos y validar seguridad.
- **Independent Auditor**: Revisión independiente cuando sea posible y requerida.
- **Release Operator**: Operar producción, publicación y despliegues.
- **Human Owner**: Aprobación explícita para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.

## Niveles de Autonomía
- **A0**: Explicar e inspeccionar (solo lectura).
- **A1**: Proponer cambios y planes (sin escribir).
- **A2**: Realizar cambios locales reversibles.
- **A3**: Ejecutar flujos de trabajo validados y predefinidos.
- **A4**: Operar mediante delegación explícita, acotada y supervisada.

Los límites y condiciones de cada nivel están en `docs/GOVERNANCE.md`.

## Reglas Críticas
- Requerir aprobación humana explícita para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.
- Para trabajos de alto riesgo (R3), la revisión debe ser independiente cuando sea posible; si no lo es, documentar el motivo y escalar al Human Owner.
- Nunca transformar una hipótesis en hecho por repetición.
- El agente no puede autoaprobar operaciones que requieran aprobación humana.

## Estados de Verificación
Exclusivamente: **PASS**, **FAIL**, **NOT VERIFIED**, **BLOCKED**, **NOT APPLICABLE**.

## Dimensiones de Verificación
La verificación no es una escala lineal universal de calidad. Las dimensiones son independientes y se seleccionan según el riesgo, el tipo de sistema y la afirmación que se quiere respaldar:
- Inspección estática.
- Pruebas unitarias.
- Pruebas de integración.
- Pruebas end-to-end.
- Validación en tiempo de ejecución (runtime).
- Validación de seguridad.
- Validación de rendimiento.
- Inspección visual/audio.
- Auditoría independiente.

Ver criterios de aplicación en `docs/EVIDENCE_AND_VERIFICATION.md`.

## Control de Calidad
- Una compilación exitosa no demuestra funcionamiento.
- Un archivo presente no demuestra que el sistema lo utilice.
- Una prueba verde no demuestra ausencia total de defectos.
- Cada aceptación debe estar respaldada por evidencia: comando, entorno, versión, commit, resultado y artefactos disponibles.

## Evidencia y Trazabilidad
- Evidencia del framework: `evidence/` (versionada) e informes en `reports/`.
- Evidencia de proyectos consumidores: en su propio repositorio, referenciando versión/commit de Soluctions1.
- Requisitos funcionales: `S1-<NUMBER>`.
- Cambios no funcionales (defectos, mantenimiento, documentación, operaciones): trazabilidad equivalente con `FIX-<N>`, `MAINT-<N>`, `DOC-<N>` u `OPS-<N>` según `docs/SPECIFICATION_METHOD.md`.
- Política completa de almacenamiento de evidencia: `docs/EVIDENCE_AND_VERIFICATION.md`.
