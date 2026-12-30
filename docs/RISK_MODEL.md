# RISK_MODEL.md - Modelo de Riesgo Soluctions1 (0.1.1)

## Niveles de Riesgo
- **R1**: bajo riesgo, cambios locales y reversibles.
  - Ejemplos: cambios de documentación, pruebas nuevas, refactorización local sin cambio de comportamiento.
  - Profundidad: especificación ligera, revisión informal, verificaciones proporcionales (p. ej. inspección estática y pruebas unitarias cuando aplique).
  - Aprobación: auto-evaluación del agente responsable; reporte posterior.

- **R2**: riesgo medio, múltiples componentes o comportamiento de usuario.
  - Ejemplos: nuevas funcionalidades, cambios en API, modificaciones de base de datos no destructivas.
  - Profundidad: especificación completa, revisión por par o Architect Agent, verificaciones de integración y runtime cuando aplique.
  - Aprobación: revisión por par; notificación al completar. Aprobación humana previa solo si la operación entra en la lista de operaciones críticas.

- **R3**: alto riesgo, seguridad, producción, datos, permisos o acciones irreversibles.
  - Ejemplos: autenticación/autorización, procesamiento de pagos, acceso a datos personales, cambios en permisos del sistema, despliegues a producción, migraciones destructivas.
  - Profundidad: especificación completa con casos borde, revisión independiente cuando sea posible, dimensiones de verificación aplicables (runtime, seguridad, rendimiento, etc.) y auditoría independiente.
  - Aprobación: aprobación humana explícita del Human Owner antes de iniciar; Security Reviewer cuando cruza límites de seguridad; Release Operator para despliegue/publicación.

## Profundidad por Nivel
| Nivel | Especificación | Revisión | Verificación | Aprobación |
|-------|----------------|----------|--------------|------------|
| R1 | Ligera | Informal | Dimensiones proporcionales (p. ej. estática + unitarias) | Agente responsable; reporte posterior |
| R2 | Completa | Por par / Architect Agent | Estática + unitarias + integración + runtime si aplica | Revisión por par; notificación al completar; aprobación previa solo si es operación crítica |
| R3 | Completa + casos borde | Independiente cuando sea posible | Todas las dimensiones aplicables, incluida seguridad y rendimiento | Human Owner antes de iniciar + Security Reviewer si aplica + Release Operator para despliegue/publicación |

Las dimensiones de verificación son independientes y se seleccionan según el sistema; no son una escala lineal (ver `docs/CORE_STANDARD.md` y `docs/EVIDENCE_AND_VERIFICATION.md`).

## Clasificación de Operaciones Críticas
- **Destructivas**: eliminación de datos, cambios de esquema, refactorización con riesgo de ruptura.
- **Producción**: despliegues, configuración de entornos en vivo.
- **Publicación**: publicar artefactos, releases, versiones.
- **Gastos**: cargar créditos, comprar recursos, suscripciones.
- **Permisos**: conceder, revocar o modificar accesos.
- **Credenciales**: rotar contraseñas, keys, tokens.
- **Seguridad**: cualquier cambio que afecte la postura de seguridad.
- **Datos sensibles**: PII, PHI, financieros, clasificados.
- **Irreversibles**: cualquier acción sin rollback comprobado.

## Límites de Aprobación Humana para R3
1. La aprobación humana es obligatoria **antes** de iniciar cualquier operación crítica o cambio R3.
2. La aprobación debe ser explícita y quedar registrada con: quién aprueba (Human Owner o autoridad delegada), alcance exacto (acciones, entorno, archivos/sistemas), versión/commit, fecha y condiciones.
3. El agente no puede autoaprobar. Si no hay aprobación, el estado es BLOCKED.
4. Un cambio fuera del alcance aprobado requiere nueva aprobación.
5. Para R3 que cruce seguridad, permisos, credenciales o datos sensibles, se requiere además revisión del Security Reviewer cuando esté disponible.
6. Para despliegue o publicación, el Release Operator autoriza la ejecución con base en la aprobación vigente.
7. Si no hay revisor independiente disponible, documentar el motivo, escalar al Human Owner y registrar la limitación; no declarar verificación completa.

## Revisión Independiente
- Obligatoria para R3 cuando sea posible.
- Recomendada para R2 cuando cruza límites de seguridad, permisos, datos sensibles o integraciones con efectos externos.
- Opcional para R1.
- La revisión independiente debe ser realizada por un rol/persona/agente distinto del implementador y quedar evidenciada.

## Protocolo de Aprobación Humana
Para operaciones en la lista crítica:
1. El agente propone el cambio con identificación de riesgo (R1/R2/R3) y alcance.
2. Si R3: solicita aprobación explícita del Human Owner antes de iniciar.
3. Si R3 y cruza seguridad: solicita revisión del Security Reviewer.
4. Si R3 y hay despliegue/publicación: el Release Operator autoriza.
5. Documenta la aprobación en el registro de decisiones o evidencia.
6. Ejecuta el cambio dentro del alcance aprobado.
7. Verifica y evidencia el resultado.
