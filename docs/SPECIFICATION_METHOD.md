# SPECIFICATION_METHOD.md - Método de Especificación Soluctions1 (0.1.1)

## Requisito Individual (funcional)
Cada requisito debe tener:
- **Identificador único**: Formato `S1-<NUMBER>` (ej. S1-001, S1-042).
- **Descripción inequívoca**: texto claro y sin ambigüedades.
- **Justificación**: por qué existe y qué problema resuelve.
- **Prioridad**: P0 crítica, P1 alta, P2 media, P3 baja.
- **Criterio de aceptación observable**: cómo se sabe cuándo se cumple.
- **Método de verificación**: dimensión(es) de verificación a ejecutar.
- **Evidencia asociada**: ruta o manifiesto de evidencia.

## Trazabilidad para Cambios No Funcionales
No se exige un requisito `S1-<NUMBER>` para cambios que correspondan a defectos, mantenimiento, documentación u operaciones. Deben tener trazabilidad equivalente con un identificador de cambio:

| Prefijo | Uso |
|---------|-----|
| `S1-<NUMBER>` | Requisito o funcionalidad |
| `FIX-<N>` | Corrección de defecto |
| `MAINT-<N>` | Mantenimiento, refactorización, actualización técnica |
| `DOC-<N>` | Documentación |
| `OPS-<N>` | Tarea operativa |
| `ADR-<N>` | Decisión arquitectónica |
| `EV-<N>` | Evidencia |

Cada cambio no funcional debe registrar: identificador, descripción, justificación, riesgo, verificación realizada, evidencia y commit. La trazabilidad equivalente no exime de cumplir el ciclo y las reglas de riesgo.

## Clasificación de Afirmaciones
- **FACT**: verdad objetivable, comprobable.
- **ASSUMPTION**: suposición necesaria, debe documentarse y verificarse.
- **HYPOTHESIS**: afirmación no verificada; nunca transformar en hecho por repetición.
- **DECISION**: elección deliberada entre opciones, documentada y aceptada.
- **CONSTRAINT**: restricción técnica o de negocio, innegociable.
- **OPEN QUESTION**: pregunta sin resolver, requiere decisión o investigación.

## Sistema de Identificadores
- Requisitos: `S1-<NUMBER>`.
- Decisiones arquitectónicas: `ADR-<NUMBER>`.
- Evidencias: `EV-<NUMBER>` (o nombre descriptivo dentro de `evidence/`).
- Los identificadores son consecutivos dentro de su categoría. No se reutilizan: si un concepto se depreca, se conserva su identificador marcado como deprecado y se crea uno nuevo si hace falta.
- Los cambios no funcionales usan `FIX-`, `MAINT-`, `DOC-`, `OPS-`.

## Ejemplo de Registro de Requisito (ilustrativo)
```
S1-001: El sistema debe permitir la autenticación de usuarios mediante OAuth 2.0
Justificación: Los usuarios necesitan acceso seguro sin gestionar contraseñas directamente.
Prioridad: P0 (crítico)
Criterio de aceptación: El usuario puede iniciar sesión con un proveedor OAuth 2.0 válido.
Método de verificación: Prueba de integración del flujo OAuth 2.0.
Evidencia: evidence/S1-001_<descripcion>.md
```

## Ejemplo de Registro de Cambio No Funcional (ilustrativo)
```
FIX-012: Corregir enlace roto en la guía de adopción
Justificación: El enlace apunta a un archivo renombrado.
Riesgo: R1 (documental).
Verificación: Inspección estática de referencias internas.
Evidencia: evidence/FIX-012_<descripcion>.md
```
