# ARCHITECTURE.md - Arquitectura del Framework Soluctions1

## Estructura de Capas
```
ESTÁNDAR CENTRAL → ADAPTADORES DE AGENTES → PROYECTOS → EVIDENCIA → CONOCIMIENTO REUTILIZABLE
```

### Capa 1: ESTÁNDAR CENTRAL
- Documentación en `docs/` (CORE_STANDARD, GOVERNANCE, RISK_MODEL, etc.).
- Ciclo obligatorio: DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT.
- Estados de verificación: PASS, FAIL, NOT VERIFIED, BLOCKED, NOT APPLICABLE.
- Clasificación de riesgo: R1, R2, R3.
- Roles de agente y niveles de autonomía: A0, A1, A2, A3, A4.

### Capa 2: ADAPTADORES DE AGENTES
- `AGENTS.md`: Entrada principal para agentes compatibles.
- `CLAIUDE.md`: Convenciones para Claude Code.
- `.github/copilot-instructions.md`: Instrucciones para GitHub Copilot.
- Perfiles de agente: Product/Requirements, Architect, Implementation, Verification, Security Reviewer, Independent Auditor, Release Operator, Human Owner.

### Capa 3: PROYECTOS
- Perfiles documentales en `projects/`:
  - LANDING-PROMO-ENGINE: Videos promocionales desde landing pages.
  - GTA3-PILOT: Vertical slice jugable en Godot 4.8.
  - PAEH CORE: Software multiempresa con aislamiento de datos.
- Cada proyecto fija una versión/commit del framework.
- No actualizar framework silenciosamente sin documentación y aprobación.

### Capa 4: EVIDENCIA
- `knowledge/evidence/`: Evidencias asociadas a requisitos.
- `templates/EVIDENCE_MANIFEST.md`: Plantilla para manifiestos de evidencia.
- Cada aceptación debe tener evidencia: comando, entorno, versión, commit, resultado, artefactos.

### Capa 5: CONOCIMIENTO REUTILIZABLE
- `knowledge/ENGINEERING_PRINCIPLES.md`: Principios de ingeniería.
- `knowledge/VERIFIED_PATTERNS.md`: Patrones verificados.
- `knowledge/LESSONS_LEARNED.md`: Lecciones aprendidas.
- Cada patrón distingue: Propuesto, Implementado, Verificado, Reutilizado, Deprecado.

## Flujo de Trabajo Completo
```
DISCOVER (inspeccionar proyecto/arquitectura/entorno)
→ SPECIFY (transformar objetivo en requisitos S1-<NUMBER>)
→ PLAN (arquitectura, secuencia, dependencias, riesgos R1/R2/R3)
→ IMPLEMENT (cambios pequeños y trazables, commits atómicos)
→ REVIEW (revisar implementación, errores, seguridad, desviaciones)
→ VERIFY (ejecutar pruebas por jerarquía: estática → unit → integration → E2E → runtime → security → performance → visual → independent audit)
→ EVIDENCE (conservar resultados reproducibles con formato completo)
→ ACCEPT (decidir si requisitos cumplidos, aprobación humana para R3)
```

## Principios de Diseño
1. **Fijar versiones**: Cada proyecto debe fijar versión/commit de Soluctions1.
2. **Trazabilidad**: Cada cambio debe rastrearse hasta un requisito S1-<NUMBER>.
3. **Evidencia primero**: Nunca afirmar sin evidencia respaldada.
4. **Riesgo proporcional**: Profundidad de especificación, revisión, pruebas y aprobación proporcional al nivel de riesgo.
5. **No hipótesis como hecho**: Transformar hipótesis en hecho por repetición está prohibido.
6. **Aprobación humana explícita**: Requerir para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.