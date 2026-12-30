# CLAUDE.md - Soluctions1 Framework Reference

## Propósito
Archivo de referencia para agentes Claude Code y otros asistentes de IA que trabajan con el framework Soluctions1. Define convenciones, atajos y puntos de entrada estándar.

## Convenciones de Archivos
- Todos los requisitos deben tener identificador único en la forma `S1-<NUMBER>`.
- Las evidencias se conservan en la ruta `knowledge/evidence/` con nombre `<identificador>_<descripcion>.md`.
- Los ADRs (Architecture Decision Records) van en `templates/ADR.md` y se numeran consecutivamente.

## Comandos Útiles
- `s1-verify`: Ejecutar verificación rápida del estado actual.
- `s1-status`: Mostrar estado PASS/FAIL/NOT VERIFIED de requisitos críticos.
- `s1-evidence <id>`: Mostrar evidencia asociada a un requisito.

## Puntos de Entrada para Agentes
1. Leer `AGENTS.md` para gobernanza y roles.
2. Consultar `docs/CORE_STANDARD.md` para el estándar central.
3. Revisar perfiles de proyecto en `projects/`.
4. Usar plantillas en `templates/` para documentación consistente.

## Limitaciones
- No asumir que todos los agentes leen automáticamente archivos de carpetas hermanas.
- Verificar compatibilidad con el mecanismo específico del agente.
- Documentar cómo se integra el framework en cada proyecto consumidor.

## Control de Versión
- Este archivo debe sincronizarse con la versión del framework.
- Si el framework actualiza su estándar, los proyectos deben fijar el commit versionado.