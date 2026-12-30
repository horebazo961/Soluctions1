# ADOPTION_GUIDE.md - Guía de Adopción Soluctions1

## Para Nuevos Proyectos
1. **Clonar el framework**: `git clone <soluctions1-repo> <proyecto>`.
2. **Fijar versión**: Verificar `Soluctions1/CLAIUDE.md` o `Soluctions1/AGENTS.md` para la versión compatible.
3. **Añadir como submodule o referencia**: `git submodule add <soluctions1-repo> <ruta>` o referenciar commit específico en `go.mod`/`package.json`/requirements.txt.
4. **Leer AGENTS.md**: Entender gobernanza, roles y estándares.
5. **Revisar CORE_STANDARD.md**: Implementar el ciclo DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT.
6. **Crear perfil de proyecto**: Documentar en `projects/<NOMBRE>.md` con alcance, tecnología y equipos.
7. **Adaptar plantillas**: Usar `templates/` para FEATURE_SPEC, IMPLEMENTATION_PLAN, ACCEPTANCE_REPORT, ADR, EVIDENCE_MANIFEST.
8. **Integrar con agente**: Configurar el agente (OpenCode, Claude Code, Copilot) para leer `AGENTS.md` y `docs/` automáticamente.

## Para Proyectos Existentes
1. **Fijar commit**: Clonar Soluctions1 en el proyecto y fijar a commit/versión específica.
2. **No actualizar silenciosamente**: Si se actualiza Soluctions1, documentar cambios y obtener aprobación.
3. **Adoptar estándarios gradualmente**: Comenzar con AGENTS.md y CORE_STANDARD.md, luego incorporar el resto.
4. **Migrar requisitos**: Migrar requisitos existentes al formato `S1-<NUMBER>`.
5. **Establecer evidencia**: Migrar evidencias existentes al formato definido en `EVIDENCE_AND_VERIFICATION.md`.

## Integración con Agentes Específicos

### OpenCode
- Leer el contrato de `AGENTS.md`.
- Consultar los documentos relevantes de `docs/`.
- Identificar el perfil del proyecto.
- Crear o actualizar especificaciones y planes.
- Mantener trazabilidad entre requisitos, cambios y evidencias.
- Informar limitaciones y bloqueos.

### Claude Code
- Leer `CLAIUDE.md` para convenciones y atajos.
- Aplicar formato `S1-<NUMBER>` para requisitos.
- Usar plantillas de `templates/` para consistencia.
- Documentar evidencias en formato `knowledge/evidence/`.

### GitHub Copilot
- Aplicar instrucciones de `.github/copilot-instructions.md`.
- Seguir ciclo `DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT`.
- Asociar código a requisitos `S1-<NUMBER>`.
- Generar evidencia acompañante.

## Advertencias
- No asumir que todos los agentes leen automáticamente archivos de carpetas hermanas.
- Verificar compatibilidad y documentar cómo se integra.
- Cada proyecto debe fijar una versión o commit del framework.
- No catalogar una solución como verificada sin evidencia.
- Transformar hipótesis en hecho por repetición está prohibido.