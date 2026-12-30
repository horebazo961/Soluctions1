# Soluctions1 - Engineering Framework 0.1.0

## Descripción General
Soluctions1 es un framework central de ingeniería que establece estándares, gobernanza y plantillas para que agentes y modelos de IA puedan consultar, interpretar y aplicar un estándar común en todos los proyectos.

## Objetivo
Proporcionar una capa metodológica y operativa que establezca cómo deben trabajar los agentes, qué deben verificar y cómo demostrar sus resultados. No es un modelo fundacional, ni un sustituto de OpenCode, ni un agente autónomo que garantice resultados.

## Estructura de Estándar
```
ESTÁNDAR CENTRAL → ADAPTADORES DE AGENTES → PROYECTOS → EVIDENCIA → CONOCIMIENTO REUTILIZABLE
```

## Ciclo Obligatorio
`DISCOVER → SPECIFY → PLAN → IMPLEMENT → REVIEW → VERIFY → EVIDENCE → ACCEPT`

## Principios Fundamentales
1. **No catalogar una solución como verificada sin evidencia.**
2. **Distinguir entre: Propuesto, Implementado, Verificado, Reutilizado, Deprecado.**
3. **Cada requisito debe tener: identificador único, descripción inequívoca, justificación, prioridad, criterio de aceptación observable, método de verificación y evidencia asociada.**
4. **Clasificar afirmaciones: FACT, ASSUMPTION, HYPOTHESIS, DECISION, CONSTRAINT, OPEN QUESTION.**
5. **Nunca transformar una hipótesis en hecho por repetición.**
6. **Usar exclusivamente estos estados: PASS, FAIL, NOT VERIFIED, BLOCKED, NOT APPLICABLE.**
7. **La profundidad de especificación, revisión, pruebas y aprobación debe ser proporcional al riesgo (R1-R3).**
8. **Requerir aprobación humana explícita para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.**

## Perfiles de Proyecto
- LANDING-PROMO-ENGINE: Videos promocionales desde landing pages.
- GTA3-PILOT: Vertical slice jugable en Godot 4.8.
- PAEH CORE: Software multiempresa con aislamiento de datos.

## Integración con Agentes
- `AGENTS.md` es la entrada principal para agentes compatibles.
- Preparar instrucciones para OpenCode, Claude Code, GitHub Copilot y otros agentes.
- Para OpenCode: Leer el contrato de `AGENTS.md`, consultar documentos de `docs/`, identificar el perfil del proyecto, crear/actualizar especificaciones y planes, mantener trazabilidad.

## Roadmap
- **0.1 Foundation**: estándares, gobernanza, plantillas y perfiles.
- **0.2 Agent Integration**: adaptadores y skills.
- **0.3 Verification Engine**: validadores, trazabilidad y evidencia automatizada.
- **0.4 Knowledge System**: patrones y aprendizaje reutilizable.
- **1.0 Stable Framework**: integración probada en varios proyectos.

## Advertencia Importante
El repositorio remoto original (https://github.com/horebazo961/Soluctions1) fue verificado como vacío. Este framework se crea localmente para establecer estándares de ingeniería. Cada proyecto consumidor debe fijar una versión o commit del framework para evitar cambios silenciosos en reglas de proyectos en desarrollo.