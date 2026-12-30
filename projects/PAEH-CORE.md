# PAEH-CORE - Perfil de Proyecto Soluctions1

## Metadatos
- **Versión del framework de referencia**: 0.1.0 (commit `ce9b02ed66206360d116d86133a68cf77a1765fa`)
- **Fijación en el proyecto consumidor**: NOT VERIFIED (no gestionada por este repositorio; ver `docs/ADOPTION_GUIDE.md`)
- **Estado de revalidación 0.1.1**: no revalidado
- **Riesgo reportado**: R3 (seguridad, aislamiento de datos, producción)
- **Antecedentes**: 12/12 pruebas cross-tenant y 87/87 pruebas generales reportadas en verde.
- **Tratamiento**: Tratar como resultado histórico reportado, no como auditoría vigente ni garantía de seguridad.

## Objetivo
Software multiempresa con aislamiento de datos.

## Características Principales
### Aislamiento Cross-Tenant
- RLS (Row Level Security) en base de datos configurado y probado.
- Autorización a nivel de aplicación y base de datos verificada.
- Matrices de permisos documentadas y probadas por escenario.
- Aislamiento cross-tenant asegurando que los datos de un tenant no sean accesibles por otro.

### Pruebas Positivas y Negativas
- 87/87 pruebas generales reportadas en verde (contexto histórico, no revalidado).
- Pruebas cross-tenant: 12/12 reportadas en verde (contexto histórico, no revalidado).
- Pruebas de borde casos y fallos intencionados documentadas.

### Migraciones
- Migraciones documentadas con número de versión asociado.
- Capacidad de rollback probado en entorno de staging.
- No se aplican automáticamente a producción sin aprobación humana explícita (R3).

### Funciones Privilegiadas
- Todas las funciones privilegiadas tienen auditoría completa registrada.
- Logs de operaciones sensibles (creación, modificación, eliminación de datos críticos).
- Retención de logs acorde a políticas de cumplimiento.

### Auditoría
- Auditoría completa de todas las operaciones sensibles.
- Registro de quién realizó el cambio, cuándo y qué cambió.
- Reportes de auditoría disponibles para revisión.

### Backup y Recuperación
- Backup probado de punta a punta (restaurar en base temporal y comparar conteos exactos).
- Tiempo de recuperación (RTO) y punto de recuperación (RPO) documentados.
- Pruebas periódicas de restauración (recomendado cada sprint).
- El script `./scripts/backup.sh` genera `backups/*.sql.gz` (rechaza volcados < 500 B).
- `./scripts/restaurar.sh <fichero> --verificar` restaura en una base temporal y compara conteos exactos.
- `--produccion` pide confirmación `RESTAURAR` antes de aplicar.

## Evidencia Requerida (no revalidada actualmente)
- Reportes de pruebas positivas y negativas con comando, entorno, versión y commit.
- Snapshots de matrices de permisos.
- Historial de migraciones con estado previo y posterior.
- Logs de funciones privilegiadas con firma de auditoría.
- Resultados de restauración backup/restauración con comparación de conteos.
- Cualquier otra evidencia de funcionamiento en aislamiento multi-tenant.

## Estado Actual
- **No revalidado**: Los reportes de 12/12 y 87/87 son históricos, no han sido revalidados con este framework S1.
- **Lecciones aprendidas**: Importancia del aislamiento cross-tenant, necesidad de auditoría completa y validación de backup/restauración.
- **Próximos pasos**: Si se reactiva el proyecto, aplicar framework S1 completos con evidencia nueva y revalidación de todos losreportes históricos.

## Advertencia Crítica
Tratar el resultado histórico (12/12 cross-tenant, 87/87 generales) como contexto reportado, **no** como auditoría vigente ni garantía de seguridad. Cada requisito debe revalidarse independientemente con este framework.