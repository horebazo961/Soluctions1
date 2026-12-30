# VERIFIED_PATTERNS.md - Registro de Patrones Soluctions1 (0.1.1)

## Propósito
Registrar patrones de ingeniería y su estado real. Un patrón solo puede declararse **Verificado** si existe evidencia reproducible que respalde exactamente la afirmación. Un patrón documentado no es evidencia de cumplimiento operativo.

## Estados de Patrón (obligatorios)
- **Propuesto**: patrón definido pero no implementado.
- **Implementado**: incorporado documental o técnicamente, sin verificación suficiente.
- **Verificado**: existe evidencia reproducible que respalda exactamente la afirmación (referencia a un archivo existente en `evidence/` con resultado PASS).
- **Reutilizado**: aplicado en otro proyecto y nuevamente validado con evidencia.
- **Deprecado**: sustituido o abandonado con justificación.

## Patrones Registrados

### S1-001 - Ciclo DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT
- **Estado**: Implementado
- **Implementado en**: documentación base 0.1.0 y refuerzo en 0.1.1 (`docs/CORE_STANDARD.md`, `AGENTS.md`)
- **Evidencia**: NOT VERIFIED — no hay evidencia reproducible de cumplimiento completo del ciclo en un trabajo real. La inspección estática solo confirma que el ciclo está documentado.
- **Fecha**: 2026-12-29
- **Agente**: bootstrap 0.1.0 / hardening 0.1.1

### S1-002 - Clasificación de Riesgo R1/R2/R3 con Aprobación Proporcional
- **Estado**: Implementado
- **Implementado en**: `docs/RISK_MODEL.md`, `docs/GOVERNANCE.md` (0.1.1)
- **Evidencia**: NOT VERIFIED — documentado y revisado por inspección estática; no hay evidencia reproducible de aplicación en un proyecto real.
- **Fecha**: 2026-12-29
- **Agente**: bootstrap 0.1.0 / hardening 0.1.1

### S1-003 - Formato de Identificador S1-<NUMBER> para Requisitos
- **Estado**: Implementado
- **Implementado en**: `docs/SPECIFICATION_METHOD.md`, `templates/FEATURE_SPEC.md` (0.1.1)
- **Evidencia**: NOT VERIFIED — documentado y revisado por inspección estática; no hay evidencia reproducible de uso conforme en un ciclo completo.
- **Fecha**: 2026-12-29
- **Agente**: bootstrap 0.1.0 / hardening 0.1.1

## Patrones Pendientes (Propuestos)
- Uso completo de manifiestos de evidencia en un proyecto real (pendiente de verificación en 0.2/0.3).
- Validación automatizada de trazabilidad requisito–cambio–evidencia (pendiente de 0.3).

## Patrones Deprecados
- Ninguno registrado a la fecha.

## Regla de Promoción a Verificado
Para cambiar un patrón a **Verificado**:
1. Crear un archivo de evidencia en `evidence/` con comando, entorno, versión, commit, resultado PASS y artefactos.
2. Referenciarlo en este documento.
3. Verificar que el archivo existe y que la evidencia respalda la afirmación exacta.
