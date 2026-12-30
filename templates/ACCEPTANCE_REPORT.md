# TEMPLATE: ACCEPTANCE_REPORT.md - Informe de Aceptación Soluctions1

## Metadatos
- **Característica / Trazabilidad**: S1-<NUMBER> o FIX-<N> / MAINT-<N> / DOC-<N> / OPS-<N>
- **Versión del documento**: 0.1.1
- **Fecha**: YYYY-MM-DD
- **Agente**: <nombre>
- **Riesgo**: R1 / R2 / R3

## 1. Resumen
Breve resumen de qué se implementó y si cumplió los requisitos/criterios.

## 2. Criterios de Aceptación Verificados
| ID | Criterio | Resultado | Evidencia |
|----|----------|-----------|-----------|
| S1-XXX | <Criterio> | PASS / FAIL / NOT VERIFIED / BLOCKED / NOT APPLICABLE | <archivo o referencia> |

## 3. Pruebas Ejecutadas
| Test | Comando | Entorno | Resultado |
|------|---------|---------|-----------|
| <test 1> | `<comando>` | <entorno> | PASS / FAIL |
| <test 2> | `<comando>` | <entorno> | PASS / FAIL |

## 4. Evidencia
- **Comando**: `<comando exacto>`
- **Entorno**: `<sistema/versión, dependencias>`
- **Versión**: `<framework/lenguaje>`
- **Commit**: `<hash verificado>`
- **Resultado**: `<resumen fiel de la salida>`
- **Artefactos**: `<rutas o referencia externa>`

## 5. Decisión
- **ACEPTADO**: todos los criterios obligatorios son PASS (NOT APPLICABLE justificados).
- **ACEPTADO PARCIAL**: al menos un criterio PASS y otros FAIL/NOT VERIFIED/BLOCKED. Listar pendientes, responsable, plan y plazo. No equivale a aceptación completa; en R3 requiere aprobación del Human Owner y los criterios de seguridad/datos no PASS bloquean la aceptación.
- **RECHAZADO**: un criterio obligatorio es FAIL sin justificación aceptada.
- **Decisión**: ACEPTADO / ACEPTADO PARCIAL / RECHAZADO
- **Detalle**: <descripción>

## 6. Firmas
- Agente implementador: <nombre y firma>
- Revisor independiente (R3 obligatorio cuando sea posible; si no, documentar motivo y escalar): <nombre y firma>
- Dueño humano (R3 obligatorio): <nombre y firma>
