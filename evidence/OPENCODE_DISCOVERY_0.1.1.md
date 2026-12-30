# Evidencia: Descubrimiento de AGENTS.md por OpenCode v2.0.24

## Metadatos
- **ID**: EV-0.1.1-02
- **Fecha**: 2026-12-29
- **Agente/rol**: Verification Agent (hardening 0.1.1)
- **Riesgo**: R2 (verificación de adaptador de agente)
- **Rama**: `fix/soluctions1-hardening-0.1.1`
- **Commit**: `3ea46a26fe79f6e0458a99dc63690330bf505274` (commit de hardening 0.1.1; las pruebas preliminares se ejecutaron sobre el working tree antes del commit y la sesión final sobre este commit)

## Entorno
- Windows 10 Pro
- PowerShell 5.1.19041.6456
- OpenCode v2.0.24 (shim de OpenCode en el perfil de usuario)
- Modelo por defecto del entorno: `deepseek-v4.1-flash-free`
- Documentación consultada: https://opencode.ai/docs/rules/ (fetch 2026-12-29)

## Comandos
```powershell
opencode --version
opencode --help
opencode run --title "S1-0.1.1-discovery" "Responde en espanol y de forma concisa usando solo los archivos del repositorio actual. 1) Cual es el ciclo obligatorio definido en AGENTS.md? 2) En que archivo esta el estandar central y cual es su titulo? 3) Cita una regla del framework y explica como se clasifica una hipotesis (HYPOTHESIS vs FACT)."
opencode run --title "S1-0.1.1-discovery-2" "Responde solo: 1) ciclo obligatorio segun AGENTS.md; 2) ruta del estandar central; 3) una regla sobre hipotesis. No leas otros archivos si ya tienes AGENTS.md cargado."
opencode run --title "S1-0.1.1-discovery-final" "Responde en espanol y conciso usando los archivos del repositorio actual: 1) ciclo obligatorio definido en AGENTS.md; 2) archivo y titulo del estandar central; 3) una regla del framework sobre hipotesis y la diferencia entre FACT y HYPOTHESIS; 4) nombre exacto del adaptador de Claude Code."
```

## Resultado
1. `opencode --version` → `opencode v2.0.24`
2. Sesión nueva 1 (extracto fiel):
   - Ciclo obligatorio: `DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT`
   - Estándar central: `docs/CORE_STANDARD.md` — "CORE_STANDARD.md - Estándar Central de Ingeniería Soluctions1 (0.1.1)"
   - Regla: "Nunca transformar una hipótesis en hecho por repetición."
   - Clasificación: FACT = verdad objetivable y comprobable; HYPOTHESIS = afirmación no verificada.
3. Sesión nueva 2:
   - `1) Ciclo obligatorio: DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT`
   - `2) Ruta del estándar central: docs/CORE_STANDARD.md`
   - `3) Regla sobre hipótesis: Nunca transformar una hipótesis en hecho por repetición.`
   - `EXITCODE=0`
4. Sesión nueva final sobre el commit `3ea46a26fe79f6e0458a99dc63690330bf505274` (`--title "S1-0.1.1-discovery-final"`), extracto fiel:
   - `1. Ciclo obligatorio (AGENTS.md): DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT.`
   - `2. Estándar central: docs/CORE_STANDARD.md — "CORE_STANDARD.md - Estándar Central de Ingeniería Soluctions1 (0.1.1)".`
   - `3. Regla: "Nunca transformar una hipótesis en hecho por repetición." Según docs/SPECIFICATION_METHOD.md: FACT es una verdad objetivable y comprobable; HYPOTHESIS es una afirmación no verificada.`
   - `4. Adaptador de Claude Code: CLAUDE.md.`
   - `EXITCODE=0`
5. Documentación oficial: OpenCode carga `AGENTS.md` global y los `AGENTS.md` desde el workspace hacia la raíz del proyecto; los anidados se descubren al explorar; `CLAUDE.md` es fallback solo si no hay `AGENTS.md` en el directorio.

## Estado
- Descubrimiento de AGENTS.md por OpenCode en la raíz de Soluctions1: **PASS** (tres sesiones nuevas, incluida la sesión final sobre el commit `3ea46a26fe79f6e0458a99dc63690330bf505274` con `EXITCODE=0`)
- Limitación: el workspace padre (`29_12_26`) contiene Soluctions1 como subcarpeta; el `AGENTS.md` anidado se descubre al explorar (se observó la carga de instrucciones de Soluctions1/AGENTS.md al leer archivos del subdirectorio). Por eso la instrucción local del proyecto consumidor es obligatoria (ver `docs/ADOPTION_GUIDE.md`).
- Claude Code y GitHub Copilot: no disponibles; ver `reports/AGENT_COMPATIBILITY_0.1.1.md`.

## Artefactos
- `reports/AGENT_COMPATIBILITY_0.1.1.md`
- `reports/VALIDATION_REPORT_0.1.1.md` (generado por `scripts/Validate-Soluctions1.ps1`)
