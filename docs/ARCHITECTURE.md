# ARCHITECTURE.md - Arquitectura del Framework Soluctions1 (0.1.1)

## Estructura de Capas
```
ESTÁNDAR CENTRAL → ADAPTADORES DE AGENTES → PROYECTOS → EVIDENCIA → CONOCIMIENTO REUTILIZABLE
```

### Capa 1: ESTÁNDAR CENTRAL
- Documentación en `docs/`:
  - `docs/CORE_STANDARD.md`
  - `docs/GOVERNANCE.md`
  - `docs/SPECIFICATION_METHOD.md`
  - `docs/EVIDENCE_AND_VERIFICATION.md`
  - `docs/RISK_MODEL.md`
  - `docs/ADOPTION_GUIDE.md`
  - `docs/ARCHITECTURE.md`
  - `docs/DOMAIN_PROFILES.md`
- Ciclo obligatorio: DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT.
- Estados de verificación: PASS, FAIL, NOT VERIFIED, BLOCKED, NOT APPLICABLE.
- Clasificación de riesgo: R1, R2, R3.
- Roles de agente y niveles de autonomía: A0, A1, A2, A3, A4.
- Validación reproducible: `scripts/Validate-Soluctions1.ps1`.

### Capa 2: ADAPTADORES DE AGENTES
- `AGENTS.md`: contrato principal de entrada para agentes compatibles (validado con OpenCode v2.0.24 según `reports/AGENT_COMPATIBILITY_0.1.1.md`).
- `CLAUDE.md`: adaptador breve para Claude Code (archivo existente; carga automática NOT VERIFIED).
- `.github/copilot-instructions.md`: adaptador breve para GitHub Copilot (archivo existente; reconocimiento y aplicación NOT VERIFIED).
- Perfiles lógicos: Product/Requirements, Architect, Implementation, Verification, Security Reviewer, Independent Auditor, Release Operator, Human Owner.
- Cada adaptador no duplica el estándar central; apunta a `AGENTS.md` y `docs/`.

### Capa 3: PROYECTOS
- Perfiles documentales en `projects/`:
  - `projects/LANDING-PROMO-ENGINE.md`: videos promocionales desde landing pages.
  - `projects/GTA3-PILOT.md`: vertical slice jugable en Godot 4.8.
  - `projects/PAEH-CORE.md`: software multiempresa con aislamiento de datos.
- Cada perfil describe antecedentes históricos y expectativas; no afirma estado vigente revalidado.
- Cada proyecto consumidor debe fijar una versión/commit del framework y tener su propia instrucción local de entrada (ver `docs/ADOPTION_GUIDE.md`).
- No actualizar el framework silenciosamente sin documentación y aprobación.

### Capa 4: EVIDENCIA
- `evidence/`: evidencia versionada del propio framework (manifiestos, referencias).
- `reports/`: informes de auditoría, aceptación, compatibilidad y reportes de validación.
- `templates/EVIDENCE_MANIFEST.md`: plantilla para manifiestos de evidencia.
- Cada aceptación debe tener evidencia: comando, entorno, versión, commit, resultado y artefactos.
- Proyectos consumidores: evidencia en su propio repositorio, referenciando la versión/commit de Soluctions1.
- Política completa: `docs/EVIDENCE_AND_VERIFICATION.md`.

### Capa 5: CONOCIMIENTO REUTILIZABLE
- `knowledge/ENGINEERING_PRINCIPLES.md`: principios de ingeniería.
- `knowledge/VERIFIED_PATTERNS.md`: registro de patrones con estados Propuesto, Implementado, Verificado, Reutilizado, Deprecado.
- `knowledge/LESSONS_LEARNED.md`: lecciones aprendidas (contexto histórico, no evidencia de verificación).

## Flujo de Trabajo Completo
```
DISCOVER (inspeccionar proyecto/arquitectura/entorno)
→ SPECIFY (requisitos S1-<NUMBER> o trazabilidad equivalente FIX/MAINT/DOC/OPS)
→ PLAN (arquitectura, secuencia, dependencias, riesgo R1/R2/R3, dimensiones de verificación aplicables)
→ IMPLEMENT (cambios pequeños y trazables, commits atómicos)
→ REVIEW (revisión continua, independiente para R3 cuando sea posible)
→ VERIFY (aplicar dimensiones seleccionadas: estática, unitarias, integración, E2E, runtime, seguridad, rendimiento, visual/audio, auditoría independiente)
→ EVIDENCE (conservar resultados reproducibles; política de almacenamiento)
→ ACCEPT (ACEPTADO / ACEPTADO PARCIAL / RECHAZADO; aprobación humana para R3)
```

## Principios de Diseño
1. **Fijar versiones**: cada proyecto debe fijar versión/commit de Soluctions1.
2. **Trazabilidad**: cada cambio debe rastrearse a un requisito `S1-<NUMBER>` o a trazabilidad equivalente.
3. **Evidencia primero**: nunca afirmar sin evidencia respaldada.
4. **Riesgo proporcional**: profundidad de especificación, revisión, verificación y aprobación proporcional al nivel de riesgo.
5. **No hipótesis como hecho**: transformar una hipótesis en hecho por repetición está prohibido.
6. **Aprobación humana explícita**: requerida para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.
