# LESSONS_LEARNED.md - Lecciones Aprendidas Soluctions1

## Categoría: Evidencia vs. Afirmación
- **Lección**: Una compilación exitosa no demuestra funcionamiento. Un archivo presente no demuestra que el sistema lo utilice. Una prueba verde no demuestra ausencia total de defectos.
- **Impacto**: Todos los informes y documentos deben incluir evidencia reproducible, no solo afirmaciones de que "funciona".
- **Acción**: Implementar formato de evidencia estricto (comando, entorno, versión, commit, resultado, artefactos) en todos los proyectos.

## Categoría: Hypothesis as Fact
- **Lección**: Nunca transformar una hipótesis en hecho por repetición. Las afirmaciones no verificadas deben clasificarse como ASSUMPTION o HYPOTHESIS, nunca como FACT.
- **Impacto**: Varios proyectos antiguos tenían afirmaciones no verificadas presentadas como hechos comprovados.
- **Acción**: Aplicar clasificación de afirmaciones en todos los requisitos nuevos (S1-<NUMBER>).

## Categoría: Risk-Proportional Verification
- **Lección**: La profundidad de especificación, revisión, pruebas y aprobación debe ser proporcional al riesgo (R1/R2/R3). Aplicar el mismo nivel de pruebas a un cambio R1 que a un cambio R3 es desperdicio y riesgo innecesario.
- **Impacto**: Proyectos anteriores aplicaron pruebas excesivas a cambios menores (waste) o insuficientes a cambios críticos (risk).
- **Acción**: Clasificar siempre el riesgo antes de iniciar implementación y definir profundidad correspondiente.

## Categoría: Version Fixing
- **Lección**: Cada proyecto consumidor debe fijar una versión o commit del framework. Actualizar el framework en proyectos en desarrollo sin notificación y aprobación rompe la trazabilidad.
- **Impacto**: Algunos proyectos recibieron actualizaciones de estándar sin documentación, cambiando silenciosamente reglas del juego.
- **Acción**: Exigir fijación de versión en integración y documentar cualquier actualización mayor.

## Categoría: Gitlink sin .gitmodules
- **Lección**: El repositorio raíz trackea `frontend/` y registra `backend/` como gitlink (modo 160000) sin `.gitmodules`. Un clon limpio deja `backend/` vacío. Esto requiere checkout separado del repositorio backend.
- **Impacto**: Configuración inicial confusa, desarrollo con backend vacío hasta configurar el gitlink manualmente.
- **Acción**: Documentar patrón y asegurar `.gitmodules` o unificar repositorio. Este es un problema pendiente en la arquitectura actual.

## Categoría: Aprobación Humana Explícita para R3
- **Lección**: Requerir aprobación humana explícita para operaciones destructivas, producción, publicación, gastos, cambios de permisos, credenciales, seguridad, datos sensibles y operaciones irreversibles. Sin esta aprobación, el riesgo es inaceptable.
- **Impacto**: Algunos proyectos permitían operaciones críticas sin aprobación humana documentada.
- **Acción**: Implementar flujo de aprobación en todos los proyectos R3 y documentar siempre.

## Categoría: Backup/Restore Punta a Punto
- **Lección**: Los scripts `./scripts/backup.sh` y `./scripts/restaurar.sh` probados de punta a punta: restauración revierte el estado (registro previo al backup presente, registro creado después eliminado). Rechazar volcados < 500 B.
- **Impacto**: Validación de procedimientos de recuperación ante desastres.
- **Acción**: Mantener y probar periódicamente procedimientos de backup/restauración.

## Categoría: Documentation Consistency
- **Lección**: Mezclar estilos de documentación (tokens/ayudas de React vs. componentes puros) en el mismo archivo está prohibido por restricciones técnicas (react-refresh/only-export-components). Los primitivas visuales deben mantenerse separadas.
- **Impacto**: Arquitectura inconsistente en proyectos frontend.
- **Acción**: Mantener `src/components/estilos.ts` (tokens, helpers y etiquetas de enums) y `src/components/ui.tsx` (solo componentes) separados.

## Próximos Registro de Lecciones
Nuevas lecciones serán agregadas a medida que el framework se use en proyectos reales y se descubran nuevos patrones o gotchas.