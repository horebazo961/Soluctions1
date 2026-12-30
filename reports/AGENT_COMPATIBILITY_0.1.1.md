# AGENT_COMPATIBILITY_0.1.1.md - Matriz de compatibilidad de agentes

- **Fecha**: 2026-12-29
- **Entorno**: Windows 10 Pro, PowerShell 5.1.19041.6456, Git local
- **Alcance**: verificación de descubrimiento de instrucciones de Soluctions1 0.1.1 por distintos agentes. La existencia de un archivo no demuestra reconocimiento ni aplicación efectiva.

## Matriz de compatibilidad

| Agente | Archivo adaptador | Archivo existe | Reconocimiento / carga | Aplicación efectiva | Estado |
|--------|-------------------|:---:|:---:|:---:|:---:|
| OpenCode v2.0.24 | `AGENTS.md` (principal); `CLAUDE.md` (fallback si no hay `AGENTS.md`) | PASS | PASS | PASS (sesión nueva respondió correctamente) | **PASS** |
| Claude Code | `CLAUDE.md` | PASS | BLOCKED (CLI no instalada) | NOT VERIFIED | **BLOCKED** |
| GitHub Copilot | `.github/copilot-instructions.md` | PASS | BLOCKED (CLI no disponible) | NOT VERIFIED | **BLOCKED** |

## OpenCode v2.0.24

### Comandos y resultados
1. `opencode --version` → `opencode v2.0.24`
2. `opencode --help` → confirma subcomando `run` y flags `--title`, `--format`, `--model`, etc.
3. Documentación oficial consultada: https://opencode.ai/docs/rules/ (fetch 2026-12-29). La documentación indica:
   - OpenCode carga el `AGENTS.md` global y los `AGENTS.md` desde el directorio del workspace hacia la raíz del proyecto.
   - Los archivos `AGENTS.md` anidados se descubren al explorar el proyecto.
   - Si no hay `AGENTS.md` en un directorio, OpenCode lee `CLAUDE.md` como fallback. Si hay `AGENTS.md`, este gana.
4. Prueba real de sesión nueva:
   `opencode run --title "S1-0.1.1-discovery" "<prompt>"` desde la raíz de Soluctions1.
   Resultado (extracto fiel):
   - Ciclo obligatorio: `DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT`
   - Estándar central: `docs/CORE_STANDARD.md` — "Estándar Central de Ingeniería Soluctions1 (0.1.1)"
   - Regla: "Nunca transformar una hipótesis en hecho por repetición." Clasificación: HYPOTHESIS = afirmación no verificada; FACT = verdad objetivable y comprobable.
5. Segunda sesión nueva (`--title "S1-0.1.1-discovery-2"`): respondió el ciclo, la ruta del estándar central y la regla sobre hipótesis; `EXITCODE=0`.
6. Sesión final sobre el commit `3ea46a26fe79f6e0458a99dc63690330bf505274` (`--title "S1-0.1.1-discovery-final"`): respondió correctamente ciclo obligatorio, `docs/CORE_STANDARD.md` (título 0.1.1), regla sobre hipótesis con diferencia FACT/HYPOTHESIS y nombre exacto del adaptador `CLAUDE.md`; `EXITCODE=0`.

Evidencia completa: `evidence/OPENCODE_DISCOVERY_0.1.1.md`.

### Observaciones
- Cuando el workspace es la carpeta padre de Soluctions1, `Soluctions1/AGENTS.md` es un archivo anidado y se descubre al explorar el directorio; no se carga inicialmente como si fuera la raíz del proyecto. Por eso cada proyecto consumidor debe tener una instrucción local de entrada (ver `docs/ADOPTION_GUIDE.md`).
- En la raíz de Soluctions1, `AGENTS.md` está presente y es el contrato que OpenCode carga; `CLAUDE.md` no reemplaza a `AGENTS.md` en OpenCode.

## Claude Code

- `CLAUDE.md` existe en la raíz y fue revisado por inspección estática (adaptador breve que apunta a `AGENTS.md` y `docs/CORE_STANDARD.md`).
- Verificación de disponibilidad:
  - `Get-Command claude` → sin resultado (NO DISPONIBLE).
- No se ejecutó prueba real de carga ni de aplicación.
- **Reconocimiento/carga**: BLOCKED. **Aplicación efectiva**: NOT VERIFIED.
- No se afirma que Claude Code reconozca el archivo; esta versión no lo prueba.

## GitHub Copilot

- `.github/copilot-instructions.md` existe y fue revisado por inspección estática (adaptador breve que referencia `AGENTS.md` y `docs/CORE_STANDARD.md`).
- Verificación de disponibilidad:
  - `Get-Command copilot` → shim de VS Code en `C:\Users\DELL\AppData\Local\Programs\Microsoft VS Code\bin\copilot-shim\copilot.exe`.
  - `copilot --version` → `GitHub Copilot CLI was not found.` (`EXIT=127`). El shim no tiene CLI instalado.
  - `Get-Command gh` → NO DISPONIBLE.
- No se ejecutó prueba real de reconocimiento ni de aplicación de instrucciones.
- **Reconocimiento/carga**: BLOCKED. **Aplicación efectiva**: NOT VERIFIED.
- No se afirma integración funcional con Copilot.

## Limitaciones
- Solo OpenCode v2.0.24 fue probado realmente en sesión nueva.
- Claude Code y GitHub Copilot no estaban disponibles en el entorno; sus pruebas quedan BLOCKED y sus adaptadores solo verificados por inspección estática.
- La prueba de OpenCode usó el modelo por defecto del entorno (`deepseek-v4.1-flash-free`); no se evaluó calidad de razonamiento, solo descubrimiento y respuesta a partir de los documentos.
- Este informe no garantiza que otros agentes o versiones futuras se comporten igual.
