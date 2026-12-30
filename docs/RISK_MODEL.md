# RISK_MODEL.md - Modelo de Riesgo Soluctions1

## Niveles de Riesgo
- **R1**: bajo riesgo, cambios locales y reversibles.
  - Ejemplos: cambios de documentación, pruebas nuevas, refactoring local.
  - Profundidad: especificación ligera, revisión informal, unit tests suficientes.
  - Aprobación: auto-evaluación del agente responsable.

- **R2**: riesgo medio, múltiples componentes o comportamiento de usuario.
  - Ejemplos: nuevas funcionalidades, cambios en API, modificaciones de base de datos.
  - Profundidad: especificación completa, revisión por par, integration tests, algunos runtime validation.
  - Aprobación: revisión del agente senior o lead.

- **R3**: alto riesgo, seguridad, producción, datos, permisos o acciones irreversibles.
  - Ejemplos: autenticación/autoricación, procesamiento de pagos, acceso a datos personales, cambios en permisos del sistema, desplegues a producción.
  - Profundidad: especificación completa, revisión independiente, unit + integration + end-to-end tests, runtime validation exhaustivo, security validation, aprobación humana explícita.
  - Aprobación: Humano Owner + Security Reviewer + Release Operator.

## Profundidad por Nivel
| Nivel | Especificación | Revisión | Pruebas | Aprobación |
|-------|---------------|----------|---------|------------|
| R1 | Ligera | Informal | Unit tests | Agente responsable |
| R2 | Completa | Por par | Integration tests | Agente senior |
| R3 | Completa + casos edge | Independiente | Unit + Integration + E2E + Security + Performance | Humano Owner + Security + Release |

## Clasificación de Operaciones
- **Destructivas**: Eliminación de datos, cambios de esquema, refactoring con riesgo de ruptura.
- **Producción**: Desplegues, configuración de entornos en vivo.
- **Publicación**: Publicar artefactos, releases, versiones.
- **Gastos**: Cargar créditos, comprar recursos, suscripciones.
- **Permisos**: Grant, revoke o modificar accesos.
- **Credenciales**: Rotar passwords, keys, tokens.
- **Seguridad**: Cualquier cambio que afecte la postura de seguridad.
- **Datos sensibles**: PII, PHI, financieros, clasificados.
- **Irreversibles**: Cualquier acción que no tenga rollback comprobado.

## Protocolo de Aprobación Humana
Para operaciones en la lista anterior:
1. El agente propone el cambio con identificación de riesgo (R1/R2/R3).
2. Si R3: requiere aprobación explícita de Humano Owner antes de iniciar.
3. Si R3: también requiere Security Reviewer validate.
4. Si R3: Release Operator autoriza el despliegue/launch.
5. Documentar la aprobación en el registro de decisiones.
6. Ejecutar el cambio.
7. Verificar y evidenciar el resultado.