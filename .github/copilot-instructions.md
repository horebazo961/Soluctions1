# GitHub Copilot Instructions - Soluctions1

## Descubrimiento de Instrucciones
Este archivo proporciona instrucciones para GitHub Copilot al trabajar con el framework Soluctions1. Copilot debe:

1. **Leer AGENTS.md primero** para entender la gobernanza, roles y estándares.
2. **Consultar docs/CORE_STANDARD.md** para el estándar técnico central.
3. **Identificar el perfil del proyecto** revisando docs en `docs/SPECIFICATION_METHOD.md` y perfiles en `projects/`.
4. **Aplicar el ciclo DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT** en todas las tareas.

## Patrones de Código
- Los identificadores de requisitos deben seguir formato `S1-<NUMBER>`.
- Las evidencias deben documentarse con: comando, entorno, versión, commit, resultado y artefactos disponibles.
- Los cambios deben ser pequeños y trazables, con commits atómicos.
- Nunca asumir que una hipótesis es un hecho.

## Estructuras Esperadas
- `FEATURE_SPEC.md` para especificaciones de funcionalidad.
- `IMPLEMENTATION_PLAN.md` para planes de implementación.
- `ACCEPTANCE_REPORT.md` para informes de aceptación.
- `ADR.md` para decisiones arquitectónicas.
- `EVIDENCE_MANIFEST.md` para manifiestos de evidencia.

## Restricciones
- No generar código sin asociar un requisito identificable.
- No declarar funcionalidades completas sin evidencia correspondiente.
- Mantener trazabilidad entre requisitos, cambios y evidencias.

## Integración con OpenCode
- Este archivo complementa (no reemplaza) el `AGENTS.md` de OpenCode.
- Para OpenCode: Leer el contrato de `AGENTS.md`, consultar documentos de `docs/`, identificar el perfil del proyecto, crear/actualizar especificaciones y planes, mantener trazabilidad.