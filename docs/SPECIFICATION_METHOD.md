# SPECIFICATION_METHOD.md - Método de Especificación Soluctions1

## Requisito Individual
Cada requisito debe tener:
- **Identificador único**: Formato `S1-<NUMBER>` (ej. S1-001, S1-042).
- **Descripción inequívoca**: Texto claro y sin ambigüedades.
- **Justificación**: Por qué existe este requisito y el problema que resuelve.
- **Prioridad**: Nivel de importancia (ej. P0 crítica, P1 alta, P2 media, P3 baja).
- **Criterio de aceptación observable**: Cómo se sabe cuándo el requisito se cumple.
- **Método de verificación**: Prueba, inspección o validación a ejecutar.
- **Evidencia asociada**: Ruta y nombre del archivo de evidencia.

## Clasificación de Afirmaciones
- **FACT**: Verdad objetivable, comprobable.
- **ASSUMPTION**: Suposición necesaria, debe documentarse y verificarse.
- **HYPOTHESIS**: Afirmación no verificada, nunca transformar en hecho por repetición.
- **DECISION**: Elección deliberada entre opciones, documentada y aceptada.
- **CONSTRAINT**: Restricción técnica o de negocio, innegociable.
- **OPEN QUESTION**: Pregunta sin resolver, requiere decisión o investigación.

## Sistema de Identificadores
- Todos los requisitos, decisiones y evidencias deben tener identificador único.
- Formato: `S1-<NUMBER>` para requisitos, `ADR-<NUMBER>` para decisiones arquitectónicas, `EV-<NUMBER>` para evidencias.
- Los identificadores son consecutivos dentro de su categoría pero pueden reutilizarse si se deprecated el concepto anterior.

## Ejemplo de Registro de Requisito
```
S1-001: El sistema debe permitir la autenticación de usuarios mediante OAuth 2.0
Justificación: Los usuarios necesitan acceso seguro sin gestionar contraseñas directamente.
Prioridad: P0 (crítico)
Criterio de aceptación: El usuario puede iniciar sesión con un proveedor OAuth 2.0 válido.
Método de verificación: Test de integración de flujo OAuth 2.0.
Evidencia: knowledge/evidence/S1-001_oauth_test.md
```