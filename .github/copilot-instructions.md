# GitHub Copilot Instructions - Soluctions1 (0.1.1)

Este archivo es un adaptador breve para GitHub Copilot dentro del repositorio Soluctions1.

## Estado
- Archivo existente en estructura estándar: FACT.
- Reconocimiento por GitHub Copilot y aplicación efectiva de las instrucciones: NOT VERIFIED. No se ejecutó una prueba real con Copilot en el entorno de validación de 0.1.1 (ver `reports/AGENT_COMPATIBILITY_0.1.1.md`).

## Antes de actuar
1. Leer `AGENTS.md` (contrato principal de gobernanza y roles).
2. Leer `docs/CORE_STANDARD.md` (ciclo obligatorio).
3. Consultar según la tarea: `docs/SPECIFICATION_METHOD.md`, `docs/RISK_MODEL.md`, `docs/EVIDENCE_AND_VERIFICATION.md`.

## Reglas mínimas
- Seguir el ciclo DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT.
- No afirmar hechos sin evidencia reproducible.
- Clasificar afirmaciones: FACT, ASSUMPTION, HYPOTHESIS, DECISION, CONSTRAINT, OPEN QUESTION.
- Usar exclusivamente los estados: PASS, FAIL, NOT VERIFIED, BLOCKED, NOT APPLICABLE.
- Trazabilidad: requisitos `S1-<NUMBER>`; cambios no funcionales con `FIX-`, `MAINT-`, `DOC-` u `OPS-` (ver `docs/SPECIFICATION_METHOD.md`).
- Evidencia del framework en `evidence/` e informes en `reports/`; en proyectos consumidores, en su propio repositorio con la versión/commit de Soluctions1 fijada.
- No confundir un archivo presente con una integración funcional ni una prueba verde con ausencia de defectos.
