# TEMPLATE: EVIDENCE_MANIFEST.md - Manifiesto de Evidencia Soluctions1

## Metadatos
- **Característica / Trazabilidad**: S1-<NUMBER> o FIX-<N> / MAINT-<N> / DOC-<N> / OPS-<N>
- **Versión del documento**: 0.1.1
- **Fecha**: YYYY-MM-DD
- **Agente**: <nombre>
- **Ubicación de evidencia**: framework (`evidence/` / `reports/`) o proyecto consumidor (`evidence/` del proyecto)

## Lista de Evidencias
| # | Tipo | Descripción | Comando | Entorno | Versión | Commit | Resultado | Artefactos |
|---|------|-------------|---------|---------|---------|--------|-----------|------------|
| 1 | test | <descripción> | `<comando>` | <entorno> | <versión> | <hash> | PASS/FAIL | <archivos o referencia> |
| 2 | inspection | <descripción> | `<comando o inspección>` | <entorno> | <versión> | <hash> | PASS/FAIL | <archivos o referencia> |
| ... | ... | ... | ... | ... | ... | ... | ... | ... |

## Dimensiones de Verificación
| Dimensión | Estado | Motivo si NOT APPLICABLE |
|-----------|--------|--------------------------|
| Inspección estática | PASS/FAIL/NOT VERIFIED/BLOCKED/NOT APPLICABLE | |
| Pruebas unitarias | | |
| Pruebas de integración | | |
| Pruebas end-to-end | | |
| Validación runtime | | |
| Validación de seguridad | | |
| Validación de rendimiento | | |
| Inspección visual/audio | | |
| Auditoría independiente | | |

## Resumen de Estado
- **Total de evidencias**: <número>
- **PASS**: <número>
- **FAIL**: <número>
- **NOT VERIFIED**: <número>
- **BLOCKED**: <número>
- **NOT APPLICABLE**: <número>

## Notas de Sensibilidad
- Artefactos que contienen datos sensibles NO se versionan. Indicar referencia externa segura y condiciones de acceso.

## Comentarios
<comentarios adicionales>
