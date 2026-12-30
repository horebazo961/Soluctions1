# TEMPLATE: IMPLEMENTATION_PLAN.md - Plan de Implementación Soluctions1

## Metadatos
- **Característica / Trazabilidad**: S1-<NUMBER> o FIX-<N> / MAINT-<N> / DOC-<N> / OPS-<N>
- **Versión del documento**: 0.1.1
- **Riesgo**: R1 / R2 / R3
- **Dimensiones de verificación aplicables**: <lista; indicar NOT APPLICABLE con motivo>

## 1. Tareas de Implementación
| # | Tarea | Descripción | Comando/Comandos | Riesgo | Verificación |
|---|-------|-------------|------------------|--------|-------------|
| 1 | <Tarea 1> | <Descripción> | `<comando>` | R1/R2/R3 | <Cómo se verifica> |
| 2 | <Tarea 2> | <Descripción> | `<comando>` | R1/R2/R3 | <Cómo se verifica> |
| ... | ... | ... | ... | ... | ... |

## 2. Secuencia de Ejecución
1. Paso 1: <descripción>
2. Paso 2: <descripción>
3. Paso 3: <descripción>

## 3. Comandos Críticos
```
<comando importante 1>
<comando importante 2>
```

## 4. Verificaciones Intermedias
- Después de cada tarea crítica, ejecutar la verificación correspondiente.
- Estado esperado: PASS.
- Si FAIL o BLOCKED: detener y reportar antes de continuar.

## 5. Evidencia Esperada
- En el framework: `evidence/<identificador>_<descripcion>.md` (o el manifiesto correspondiente).
- En un proyecto consumidor: `evidence/` del propio repositorio, referenciando la versión/commit de Soluctions1.
- Artefactos externos: indicar ruta, hash/versión y condiciones de acceso.

## 6. Rollback (si aplica)
- Comandos de deshacer.
- Justificación de cuándo aplicar rollback.
