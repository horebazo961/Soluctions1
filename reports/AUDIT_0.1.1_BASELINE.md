# AUDIT_0.1.1_BASELINE.md - Auditoría inicial de Soluctions1

- **Fecha**: 2026-12-29
- **Rama base**: `main`
- **Commit base verificado**: `ce9b02ed66206360d116d86133a68cf77a1765fa` (`feat: initialize Soluctions1 engineering framework 0.1.0`)
- **Estado inicial del working tree**: limpio (`git status --short --branch` → `## main...origin/main`)
- **Método**: inspección estática de todos los archivos versionados (24 archivos) y comprobaciones Git.
- **Clasificación**: FACT (inspección reproducible con los comandos registrados en `reports/ACCEPTANCE_0.1.1.md`).

## Inventario baseline verificado (`git ls-files` = 24 archivos)

| Categoría | Cantidad | Archivos |
|-----------|----------|----------|
| Raíz + adaptadores | 5 | `.gitignore`, `AGENTS.md`, `CLAIUDE.md` (nombre incorrecto), `README.md`, `.github/copilot-instructions.md` |
| docs | 8 | `CORE_STANDARD.md`, `GOVERNANCE.md`, `SPECIFICATION_METHOD.md`, `EVIDENCE_AND_VERIFICATION.md`, `RISK_MODEL.md`, `ADOPTION_GUIDE.md`, `ARCHITECTURE.md`, `DOMAIN_PROFILES.md` |
| templates | 5 | `FEATURE_SPEC.md`, `IMPLEMENTATION_PLAN.md`, `ACCEPTANCE_REPORT.md`, `ADR.md`, `EVIDENCE_MANIFEST.md` |
| projects | 3 | `LANDING-PROMO-ENGINE.md`, `GTA3-PILOT.md`, `PAEH-CORE.md` |
| knowledge | 3 | `ENGINEERING_PRINCIPLES.md`, `VERIFIED_PATTERNS.md`, `LESSONS_LEARNED.md` |

## Hallazgos obligatorios

### AUD-01 - Nombre incorrecto `CLAIUDE.md`
- **Archivo y ubicación**: `CLAIUDE.md` (raíz); referencias en `docs/ARCHITECTURE.md:17`, `docs/ADOPTION_GUIDE.md:5,31`, y contenido propio.
- **Problema**: el adaptador de Claude Code está nombrado `CLAIUDE.md` en lugar de `CLAUDE.md`. Además incluye comandos inexistentes (`s1-verify`, `s1-status`, `s1-evidence`) y afirma referencias a `knowledge/evidence/` que no existe.
- **Impacto**: Claude Code no reconoce el nombre esperado; el adaptador promete capacidades no implementadas.
- **Severidad**: Alta.
- **Corrección propuesta**: renombrar a `CLAUDE.md`, reescribirlo como adaptador breve y correcto (sin comandos inexistentes), actualizar referencias.
- **Resultado de verificación**: PASS (corregido en 0.1.1; `CLAUDE.md` existe, sin referencias activas a `CLAIUDE.md`).

### AUD-02 - Patrones declarados Verificados sin evidencia disponible
- **Archivo y ubicación**: `knowledge/VERIFIED_PATTERNS.md:20-39`.
- **Problema**: S1-001, S1-002 y S1-003 figuran como **Verificado** citando `knowledge/evidence/S1-001_cycle_verify.md`, `S1-002_risks_verify.md` y `S1-003_id_format_verify.md`, archivos que no existen en el commit baseline. También hay placeholders `<Patrón pendiente 1>` y similares.
- **Impacto**: se declara verificación sin evidencia reproducible; viola el principio de evidencia del propio framework.
- **Severidad**: Alta.
- **Corrección propuesta**: degradar a **Implementado**; eliminar referencias inexistentes; documentar la regla de promoción a Verificado.
- **Resultado de verificación**: PASS (corregido en 0.1.1; sin referencias a evidencia inexistente).

### AUD-03 - `.gitignore` excluye `knowledge/evidence/` mientras CORE_STANDARD exige guardar allí evidencia
- **Archivo y ubicación**: `.gitignore:9` (`knowledge/evidence/**`); `docs/CORE_STANDARD.md:41`; `docs/SPECIFICATION_METHOD.md:33`; `docs/ARCHITECTURE.md:30`; `docs/ADOPTION_GUIDE.md:34`; `CLAIUDE.md:8`; `templates/IMPLEMENTATION_PLAN.md:32`.
- **Problema**: el estándar exige conservar evidencia en `knowledge/evidence/` pero `.gitignore` excluye globalmente esa ruta; además no existe la carpeta. Contradicción directa.
- **Impacto**: la evidencia exigida no sería versionada ni revisable; trazabilidad rota.
- **Severidad**: Alta.
- **Corrección propuesta**: definir política: `evidence/` versionada para el framework, `reports/` para auditorías/aceptación, evidencia del proyecto consumidor en su propio repo; actualizar `.gitignore` y todas las referencias; crear manifiesto `evidence/VALIDATION_MANIFEST_0.1.1.md`.
- **Resultado de verificación**: PASS (corregido en 0.1.1; sin referencias activas a `knowledge/evidence/`).

### AUD-04 - Métodos contradictorios de adopción
- **Archivo y ubicación**: `docs/ADOPTION_GUIDE.md:4-6`.
- **Problema**: mezcla clonar el framework como proyecto, añadir como submódulo y referenciar en `go.mod`/`package.json`/`requirements.txt` como si fuera una dependencia de software. No define una modalidad clara ni el descubrimiento por agentes.
- **Impacto**: guía no accionable y técnicamente inválida (Soluctions1 no es una librería).
- **Severidad**: Alta.
- **Corrección propuesta**: reescribir con modalidades Vendored, Git Submodule y Referencia Remota; ventajas/desventajas/actualización/trazabilidad/riesgos/descubrimiento; recomendación por proyecto; plantilla de instrucción local. Eliminar referencias a gestores de paquetes.
- **Resultado de verificación**: PASS (corregido en 0.1.1).

### AUD-05 - Adaptadores no probados mecánicamente
- **Archivo y ubicación**: `CLAIUDE.md`, `.github/copilot-instructions.md`, `AGENTS.md`; `docs/ADOPTION_GUIDE.md:22-40`; `docs/ARCHITECTURE.md:15-19`.
- **Problema**: se describen integraciones con OpenCode, Claude Code y Copilot sin evidencia de que el mecanismo real de descubrimiento las cargue. Se afirma "para OpenCode: ..." sin prueba.
- **Impacto**: se puede asumir una integración funcional inexistente.
- **Severidad**: Alta.
- **Corrección propuesta**: probar OpenCode real (versión, sesión nueva, carga de `AGENTS.md`); para Claude Code y Copilot verificar disponibilidad y marcar BLOCKED/NOT VERIFIED si no están disponibles; crear matriz de compatibilidad.
- **Resultado de verificación**: PASS parcial según disponibilidad (ver `reports/AGENT_COMPATIBILITY_0.1.1.md`; OpenCode probado, Claude Code y Copilot no disponibles en el entorno).

### AUD-06 - Versiones y commits pendientes en perfiles de proyectos
- **Archivo y ubicación**: `projects/LANDING-PROMO-ENGINE.md:4`, `projects/GTA3-PILOT.md:4`, `projects/PAEH-CORE.md:4`.
- **Problema**: los tres perfiles fijan `S1-0.1.0 (fijado en commit <hash-pendiente>)`: placeholder sin hash real fijado.
- **Impacto**: no hay trazabilidad de versión; parece una versión fijada cuando no lo está.
- **Severidad**: Media.
- **Corrección propuesta**: referenciar el commit base real `ce9b02ed66206360d116d86133a68cf77a1765fa` como versión de referencia histórica y declarar la fijación en el proyecto consumidor como NOT VERIFIED (la fijación real la hace cada proyecto en su instrucción local).
- **Resultado de verificación**: PASS (corregido en 0.1.1; sin placeholders de hash pendientes).

### AUD-07 - Inconsistencias en el inventario documental
- **Archivo y ubicación**: `README.md`, `docs/ARCHITECTURE.md`, `docs/ADOPTION_GUIDE.md`, `docs/DOMAIN_PROFILES.md`; reportes externos previos.
- **Problema**: README no incluía inventario verificable; reportes previos declararon cantidades incorrectas (p. ej. "12 docs", "CLAIUDE.md", "7 templates"), contradiciendo el commit real: 24 archivos = 5 raíz/adaptadores + 8 docs + 5 templates + 3 projects + 3 knowledge. Además `docs/DOMAIN_PROFILES.md` duplicaba parcialmente los perfiles de `projects/` sin declarar su relación.
- **Impacto**: inventario no auditable; confusión sobre el alcance documental.
- **Severidad**: Media.
- **Corrección propuesta**: añadir inventario exacto en README y validarlo automáticamente; alinear DOMAIN_PROFILES con projects y aclarar que es resumen de perfiles (no inventario nuevo); corregir declaraciones en el informe externo.
- **Resultado de verificación**: PASS (inventario en README y validador V-06).

### AUD-08 - Jerarquía de pruebas presentada como secuencia única
- **Archivo y ubicación**: `AGENTS.md:31-40`; `docs/CORE_STANDARD.md:34`; `docs/EVIDENCE_AND_VERIFICATION.md:10-19`; `docs/ARCHITECTURE.md:47`; `docs/GOVERNANCE.md:33-36`.
- **Problema**: se presenta "inspección estática → unit → integration → E2E → runtime → security → performance → visual → independent audit" como una jerarquía/escala de menor a mayor profundidad. En realidad son dimensiones independientes; seguridad, rendimiento o runtime no son "superiores" a integración y no todas aplican a todo sistema.
- **Impacto**: induce a creer que pasar pruebas unitarias y de integración equivale a calidad superior, y que todas las dimensiones deben aplicarse siempre en ese orden.
- **Severidad**: Alta.
- **Corrección propuesta**: reformular como dimensiones independientes seleccionables según riesgo, tipo de sistema y afirmación; registrar aplicables y NOT APPLICABLE con motivo.
- **Resultado de verificación**: PASS (corregido en 0.1.1).

## Hallazgos adicionales detectados en la inspección

### AUD-09 - Contradicción entre GOVERNANCE y RISK_MODEL sobre aprobación R2/R3
- **Archivos**: `docs/GOVERNANCE.md:20-36` vs `docs/RISK_MODEL.md:9-45`; `templates/ACCEPTANCE_REPORT.md:38-39`.
- **Problema**: GOVERNANCE decía "R2: aprobación humana al completar" mientras RISK_MODEL decía "revisión del agente senior o lead"; la línea de firma de ACCEPTANCE_REPORT decía "Revisor independiente (opcional para R3)" contradiciendo la revisión independiente de R3.
- **Impacto**: reglas de aprobación ambiguas en trabajo de riesgo.
- **Severidad**: Alta.
- **Corrección propuesta**: alinear matriz de aprobación, definir límites de autonomía A0–A4 y corregir plantilla.
- **Resultado de verificación**: PASS (corregido en 0.1.1).

### AUD-10 - Referencias y erratas menores
- **Archivos**: `templates/ACCEPTANCE_REPORT.md:27` ("linguaje"), `docs/RISK_MODEL.md:15` ("autoricación", "desplegues"), `docs/GOVERNANCE.md:33` ("jerarquía" minúscula), `knowledge/LESSONS_LEARNED.md:10` ("comprovados"), `docs/ADOPTION_GUIDE.md:16` ("estándarios"), `.gitignore:22` (`/p-lock.json` incorrecto), `docs/ARCHITECTURE.md:17` (`CLAIUDE.md`).
- **Problema**: erratas y entradas de `.gitignore` sin sentido para este framework.
- **Impacto**: baja calidad documental; confusión menor.
- **Severidad**: Baja.
- **Corrección propuesta**: corregir todas las erratas y limpiar `.gitignore`.
- **Resultado de verificación**: PASS (corregido en 0.1.1).

### AUD-11 - Método ausente para cambios no funcionales y aceptación parcial/bloqueo
- **Archivos**: `docs/CORE_STANDARD.md`, `docs/EVIDENCE_AND_VERIFICATION.md`, `docs/SPECIFICATION_METHOD.md`.
- **Problema**: el estándar exigía identificador `S1-<NUMBER>` para todo cambio; no definía aceptación parcial, condiciones de bloqueo ni trazabilidad para defectos/mantenimiento/documentación/operaciones.
- **Impacto**: cambios legítimos no encajaban en el estándar; ambigüedad en decisiones de aceptación.
- **Severidad**: Media.
- **Corrección propuesta**: agregar trazabilidad equivalente FIX/MAINT/DOC/OPS y reglas de aceptación parcial/bloqueo en estándares.
- **Resultado de verificación**: PASS (corregido en 0.1.1).

### AUD-12 - Referencias a entornos/tecnologías de consumo inexistentes en `.gitignore`
- **Archivo**: `.gitignore:19-26` (`/node_modules`, `/yarn.lock`, `/p-lock.json`, `/venv`, `/dist`...).
- **Problema**: el framework no tiene implementación de software que justifique estas entradas; eran genéricas y una estaba mal escrita.
- **Impacto**: ruido y posible confusión.
- **Severidad**: Baja.
- **Corrección propuesta**: simplificar `.gitignore` a secretos, temporales, sistema/IDE y nota explícita de que `evidence/` y `reports/` no se ignoran.
- **Resultado de verificación**: PASS (corregido en 0.1.1).

### AUD-13 - README con afirmación histórica confusa sobre remoto vacío
- **Archivo**: `README.md:44-45`.
- **Problema**: afirmaba que el remoto "fue verificado como vacío" sin aclarar que 0.1.0 se pobló y se publicó; el README no reflejaba el estado 0.1.1.
- **Impacto**: documentación desactualizada.
- **Severidad**: Baja.
- **Corrección propuesta**: actualizar README a 0.1.1 con estado real, inventario, política de evidencia y validación.
- **Resultado de verificación**: PASS (corregido en 0.1.1).

## Resumen de severidad
| Severidad | Cantidad | Hallazgos |
|-----------|----------|-----------|
| Alta | 7 | AUD-01, AUD-02, AUD-03, AUD-04, AUD-05, AUD-08, AUD-09 |
| Media | 3 | AUD-06, AUD-07, AUD-11 |
| Baja | 3 | AUD-10, AUD-12, AUD-13 |
| **Total** | **13** | |

## Comandos de inspección baseline
```text
git status --short --branch
git log --oneline --decorate -5
git ls-files
git rev-parse HEAD
git branch -vv
git remote -v
opencode --version
```
Resultados registrados en `reports/ACCEPTANCE_0.1.1.md` y `reports/AGENT_COMPATIBILITY_0.1.1.md`.
