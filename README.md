# Soluctions1 - Engineering Framework 0.1.1

## Descripción General
Soluctions1 es un framework central de ingeniería que establece estándares, gobernanza y plantillas para que agentes y modelos de IA puedan consultar, interpretar y aplicar un estándar común en todos los proyectos.

## Objetivo
Proporcionar una capa metodológica y operativa que establezca cómo deben trabajar los agentes, qué deben verificar y cómo demostrar sus resultados. No es un modelo fundacional, ni un sustituto de OpenCode, ni un agente autónomo que garantice resultados, ni una garantía automática de seguridad o calidad.

## Estado de la versión 0.1.1
- Versión base: 0.1.0 (commit `ce9b02ed66206360d116d86133a68cf77a1765fa`).
- Esta versión es un hardening documental y de validación básica. No implementa las funcionalidades de los roadmap 0.2, 0.3 ni 0.4.
- Validación reproducible: `scripts/Validate-Soluctions1.ps1` (ver `reports/VALIDATION_REPORT_0.1.1.md`).
- Estado de integración con agentes: contrato documentado; pruebas de descubrimiento en `reports/AGENT_COMPATIBILITY_0.1.1.md`. No todas las herramientas estaban disponibles en el entorno de validación.
- Auditoría base: `reports/AUDIT_0.1.1_BASELINE.md`.
- Aceptación: `reports/ACCEPTANCE_0.1.1.md`.

## Estructura de Estándar
```
ESTÁNDAR CENTRAL → ADAPTADORES DE AGENTES → PROYECTOS → EVIDENCIA → CONOCIMIENTO REUTILIZABLE
```

## Ciclo Obligatorio
`DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT`

## Inventario documental

### Base 0.1.0: 24 archivos versionados
Archivos raíz y adaptadores (5):
- `.gitignore`
- `AGENTS.md`
- `CLAUDE.md`
- `README.md`
- `.github/copilot-instructions.md`

Documentos (8):
- `docs/CORE_STANDARD.md`
- `docs/GOVERNANCE.md`
- `docs/SPECIFICATION_METHOD.md`
- `docs/EVIDENCE_AND_VERIFICATION.md`
- `docs/RISK_MODEL.md`
- `docs/ADOPTION_GUIDE.md`
- `docs/ARCHITECTURE.md`
- `docs/DOMAIN_PROFILES.md`

Plantillas (5):
- `templates/FEATURE_SPEC.md`
- `templates/IMPLEMENTATION_PLAN.md`
- `templates/ACCEPTANCE_REPORT.md`
- `templates/ADR.md`
- `templates/EVIDENCE_MANIFEST.md`

Perfiles de proyecto (3):
- `projects/LANDING-PROMO-ENGINE.md`
- `projects/GTA3-PILOT.md`
- `projects/PAEH-CORE.md`

Conocimiento (3):
- `knowledge/ENGINEERING_PRINCIPLES.md`
- `knowledge/VERIFIED_PATTERNS.md`
- `knowledge/LESSONS_LEARNED.md`

### Añadidos 0.1.1
- `reports/AUDIT_0.1.1_BASELINE.md`
- `reports/ACCEPTANCE_0.1.1.md`
- `reports/AGENT_COMPATIBILITY_0.1.1.md`
- `reports/VALIDATION_REPORT_0.1.1.md` (generado por el validador)
- `evidence/VALIDATION_MANIFEST_0.1.1.md`
- `evidence/OPENCODE_DISCOVERY_0.1.1.md`
- `scripts/Validate-Soluctions1.ps1`

## Principios Fundamentales
1. **No catalogar una solución como verificada sin evidencia.**
2. **Distinguir entre: Propuesto, Implementado, Verificado, Reutilizado, Deprecado.**
3. **Cada requisito debe tener: identificador único, descripción inequívoca, justificación, prioridad, criterio de aceptación observable, método de verificación y evidencia asociada.**
4. **Clasificar afirmaciones: FACT, ASSUMPTION, HYPOTHESIS, DECISION, CONSTRAINT, OPEN QUESTION.**
5. **Nunca transformar una hipótesis en hecho por repetición.**
6. **Usar exclusivamente estos estados: PASS, FAIL, NOT VERIFIED, BLOCKED, NOT APPLICABLE.**
7. **La profundidad de especificación, revisión, pruebas y aprobación debe ser proporcional al riesgo (R1-R3).**
8. **Requerir aprobación humana explícita para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.**

## Política de Evidencia
- Framework: evidencia versionada en `evidence/`; auditorías y aceptación en `reports/`.
- Proyectos consumidores: la evidencia vive en su propio repositorio y referencia la versión/commit de Soluctions1 utilizado.
- No se versionan secretos, credenciales, datos personales ni artefactos sensibles. Detalle en `docs/EVIDENCE_AND_VERIFICATION.md`.

## Perfiles de Proyecto (contexto histórico, no revalidado en 0.1.1)
- LANDING-PROMO-ENGINE: Videos promocionales desde landing pages.
- GTA3-PILOT: Vertical slice jugable en Godot 4.8.
- PAEH-CORE: Software multiempresa con aislamiento de datos.
Los perfiles describen antecedentes y expectativas; no son una auditoría vigente ni una garantía de seguridad.

## Integración con Agentes
- `AGENTS.md` es la entrada principal para agentes compatibles.
- Adaptadores: `CLAUDE.md` (Claude Code), `.github/copilot-instructions.md` (GitHub Copilot).
- Las herramientas no asumen que una carpeta hermana se cargue automáticamente. Cada proyecto consumidor debe tener una instrucción local de entrada que indique la ruta, la versión/commit y los documentos a consultar (ver `docs/ADOPTION_GUIDE.md`).
- Ver resultados reales de descubrimiento en `reports/AGENT_COMPATIBILITY_0.1.1.md`.

## Roadmap
- **0.1 Foundation**: estándares, gobernanza, plantillas y perfiles (0.1.1: hardening y validación básica).
- **0.2 Agent Integration**: adaptadores y skills.
- **0.3 Verification Engine**: validadores, trazabilidad y evidencia automatizada.
- **0.4 Knowledge System**: patrones y aprendizaje reutilizable.
- **1.0 Stable Framework**: integración probada en varios proyectos.

## Versionado
Cada proyecto consumidor debe fijar una versión o commit del framework. Actualizar el estándar no debe cambiar silenciosamente las reglas de proyectos en desarrollo. Ver `docs/ADOPTION_GUIDE.md`.
