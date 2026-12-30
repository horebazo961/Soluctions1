# CLAUDE.md - Adaptador breve para Claude Code (Soluctions1 0.1.1)

## Propósito
Este archivo es un adaptador breve para Claude Code. No duplica el estándar central: indica qué documentos leer y cómo usar el framework Soluctions1 en un proyecto consumidor.

## Estado del adaptador
- Archivo creado y revisado por inspección estática: FACT.
- Reconocimiento/carga automática por Claude Code: NOT VERIFIED. Claude Code no estaba instalado en el entorno de validación de 0.1.1 (ver `reports/AGENT_COMPATIBILITY_0.1.1.md`).

## Entrada principal
1. Leer `AGENTS.md` (contrato de gobernanza, roles, autonomía y estados).
2. Leer `docs/CORE_STANDARD.md` (ciclo DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT).
3. Consultar según la tarea:
   - `docs/GOVERNANCE.md` (roles, autonomía A0–A4, aprobaciones).
   - `docs/SPECIFICATION_METHOD.md` (requisitos y trazabilidad).
   - `docs/RISK_MODEL.md` (riesgo R1–R3 y aprobación humana).
   - `docs/EVIDENCE_AND_VERIFICATION.md` (dimensiones de verificación y evidencia).
   - `docs/ADOPTION_GUIDE.md` (cómo integrar el framework en un proyecto).

## Cómo consultar
- Plantillas: `templates/FEATURE_SPEC.md`, `templates/IMPLEMENTATION_PLAN.md`, `templates/ACCEPTANCE_REPORT.md`, `templates/ADR.md`, `templates/EVIDENCE_MANIFEST.md`.
- Perfiles de proyecto: `projects/<NOMBRE>.md` solo si existe en este repositorio. Un proyecto consumidor debe tener su propia instrucción local de entrada (ver `docs/ADOPTION_GUIDE.md`).
- Evidencia del framework: `evidence/`; informes de auditoría y aceptación: `reports/`.
- En proyectos consumidores, la evidencia vive en el repositorio del proyecto y debe referenciar la versión/commit de Soluctions1 utilizado.

## Reglas mínimas
- No afirmar hechos sin evidencia reproducible (ver `knowledge/ENGINEERING_PRINCIPLES.md`).
- Clasificar afirmaciones como FACT, ASSUMPTION, HYPOTHESIS, DECISION, CONSTRAINT u OPEN QUESTION.
- Usar exclusivamente los estados PASS, FAIL, NOT VERIFIED, BLOCKED, NOT APPLICABLE.
- No asumir que Claude Code descubre automáticamente archivos fuera del workspace. La instrucción local del proyecto debe indicar ruta, versión/commit y documentos a consultar.
