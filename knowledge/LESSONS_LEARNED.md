# LESSONS_LEARNED.md - Lecciones Aprendidas Soluctions1 (0.1.1)

> Las lecciones aprendidas son contexto histórico y operativo. No constituyen evidencia de verificación de un proyecto ni una garantía de seguridad.

## Categoría: Evidencia vs. Afirmación
- **Lección**: Una compilación exitosa no demuestra funcionamiento. Un archivo presente no demuestra que el sistema lo utilice. Una prueba verde no demuestra ausencia total de defectos.
- **Impacto**: Todos los informes y documentos deben incluir evidencia reproducible, no solo afirmaciones de que "funciona".
- **Acción**: Aplicar formato estricto de evidencia (comando, entorno, versión, commit, resultado, artefactos) en todos los proyectos.

## Categoría: Hypothesis as Fact
- **Lección**: Nunca transformar una hipótesis en hecho por repetición. Las afirmaciones no verificadas deben clasificarse como ASSUMPTION o HYPOTHESIS, nunca como FACT.
- **Impacto**: Proyectos antiguos presentaban afirmaciones no verificadas como hechos comprobados.
- **Acción**: Aplicar clasificación de afirmaciones en todos los requisitos y reportes.

## Categoría: Risk-Proportional Verification
- **Lección**: La profundidad de especificación, revisión, verificación y aprobación debe ser proporcional al riesgo (R1/R2/R3). Aplicar el mismo nivel de verificaciones a un cambio R1 que a un cambio R3 desperdicia esfuerzo o deja riesgo sin cubrir.
- **Impacto**: Proyectos anteriores aplicaron verificaciones excesivas a cambios menores o insuficientes a cambios críticos.
- **Acción**: Clasificar siempre el riesgo antes de implementar y seleccionar dimensiones de verificación según sistema y afirmación.

## Categoría: Version Fixing
- **Lección**: Cada proyecto consumidor debe fijar una versión o commit del framework. Actualizar el framework en proyectos en desarrollo sin notificación y aprobación rompe la trazabilidad.
- **Impacto**: Proyectos recibieron actualizaciones de estándar sin documentación, cambiando reglas de trabajo sin control.
- **Acción**: Exigir fijación de versión en la instrucción local de integración y documentar cualquier actualización.

## Categoría: Gitlink sin .gitmodules
- **Lección**: Un repositorio raíz puede trackear un subproyecto como gitlink (modo 160000) sin `.gitmodules`; un clon limpio deja esa carpeta vacía. En ese caso se requiere checkout separado del repositorio correspondiente.
- **Impacto**: Configuración inicial confusa; carpeta vacía hasta resolver el gitlink.
- **Acción**: Documentar y preferir `.gitmodules` o repositorio unificado cuando aplique. Esta lección es contexto de un proyecto externo, no del repositorio Soluctions1.

## Categoría: Aprobación Humana Explícita para R3
- **Lección**: Requerir aprobación humana explícita para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles.
- **Impacto**: Evita que un agente ejecute operaciones críticas sin supervisión.
- **Acción**: Documentar siempre quién aprueba, alcance y condiciones; el agente no puede autoaprobar.

## Categoría: Backup/Restore de Punta a Punta
- **Lección**: Un procedimiento de backup debe probarse restaurando de verdad y comparando resultados (por ejemplo, conteos exactos), no solo generando el archivo de backup.
- **Impacto**: Valida la recuperación ante desastres.
- **Acción**: Mantener y probar periódicamente los procedimientos de backup/restauración en los proyectos que aplique.

## Categoría: Separación de Primitivas de UI
- **Lección**: Mezclar helpers/tokens y componentes puros en el mismo archivo puede romper reglas de herramientas (p. ej. `react-refresh/only-export-components` en un proyecto frontend). Mantener `estilos` y primitivas de componentes separadas.
- **Impacto**: Evita errores de lint/estructura en proyectos frontend.
- **Acción**: Revisar las convenciones del proyecto consumidor; esta lección es contexto de un proyecto externo.

## Próximos Registros de Lecciones
Las nuevas lecciones se agregarán a medida que el framework se use en proyectos reales y se documenten con origen y contexto. No se elevarán a patrones verificados sin evidencia reproducible.
