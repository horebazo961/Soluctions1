# ADOPTION_GUIDE.md - Guía de Adopción Soluctions1 (0.1.1)

Soluctions1 no es una dependencia de software tradicional (no se instala vía gestor de paquetes). Es un framework documental y metodológico que cada proyecto consumidor incorpora de una de tres modalidades y fija a una versión o commit.

## Modalidades de Adopción

### A. Vendored (copia fijada dentro del proyecto)
Copiar una versión específica del framework dentro del repositorio del proyecto consumidor (por ejemplo en una carpeta local `soluctions1/` del proyecto).

- **Ventajas**: autocontenido; el agente descubre los archivos dentro del workspace; no requiere acceso de red; versión visible en el propio árbol.
- **Desventajas**: duplica el framework; la actualización es manual; puede desincronizarse.
- **Actualización**: reemplazar la copia por la nueva versión mediante un commit revisado y documentado.
- **Trazabilidad**: el commit del proyecto consumidor registra la versión copiada; incluir el commit de origen de Soluctions1 en la instrucción local.
- **Riesgos**: copias divergentes; actualizaciones silenciosas si no se documentan.
- **Descubrimiento por agentes**: alta, porque los archivos están dentro del workspace. Aun así, requiere una instrucción local que indique el punto de entrada.

### B. Git Submodule (repositorio referenciado con commit fijado)
Incorporar Soluctions1 como submódulo Git en el proyecto consumidor y fijar el commit correspondiente.

- **Ventajas**: commit exacto fijado; historial y auditoría claros; una sola fuente; actualización explícita.
- **Desventajas**: requiere que el proyecto use Git y que los agentes/entornos resuelvan submódulos; clones sin `--recursive` pueden quedar incompletos.
- **Actualización**: cambiar el commit del submódulo en un commit revisado del proyecto y registrar el motivo.
- **Trazabilidad**: el propio submódulo fija el commit; documentar en la instrucción local la ruta y el commit.
- **Riesgos**: submódulos no inicializados; confusión si el agente no explora esa ruta.
- **Descubrimiento por agentes**: medio; la ruta está dentro del workspace si el submódulo está inicializado, pero el agente debe recibir la instrucción local.

### C. Referencia Remota (consulta de una versión/commit específico)
El proyecto consumidor no copia los documentos; referencia una versión o commit remoto de Soluctions1.

- **Ventajas**: sin duplicación; siempre se puede consultar la fuente original.
- **Desventajas**: depende de conectividad y permisos; los agentes no leen automáticamente rutas externas al workspace; la versión puede cambiar si no se fija el commit.
- **Actualización**: cambiar la referencia de versión/commit en la instrucción local y documentar.
- **Trazabilidad**: la instrucción local debe fijar el commit exacto; el commit del proyecto registra el cambio.
- **Riesgos**: acceso no reproducible; deriva si se referencia una rama en lugar de un commit; un agente puede no consultar la fuente remota.
- **Descubrimiento por agentes**: bajo; requiere que la instrucción local indique explícitamente la ruta/URL, el commit y los documentos a consultar. No asumir que el agente la cargará automáticamente.

## Recomendación para los Tres Proyectos

| Proyecto | Modalidad recomendada | Motivo |
|----------|----------------------|--------|
| LANDING-PROMO-ENGINE | Vendored (A) | Proyecto de entrega autocontenida y riesgo R2; simplicidad de copia fijada por entrega. |
| GTA3-PILOT | Git Submodule (B) | Proyecto de código activo que se beneficia de actualizaciones explícitas y trazabilidad de commit. |
| PAEH-CORE | Git Submodule (B) con commit fijado y compuerta de revisión | R3 (seguridad, datos, aislamiento); requiere trazabilidad fuerte, actualización revisada y aprobación humana. |

## Instrucción Local de Entrada (obligatoria en cada proyecto consumidor)
Cada proyecto consumidor debe tener un archivo local de entrada (por ejemplo `AGENTS.md`, `CLAUDE.md` o `.github/copilot-instructions.md` del proyecto, o un documento `docs/<archivo-integracion>.md` referenciado desde ellos) que indique:

- Ruta donde está Soluctions1 dentro del proyecto o desde dónde se consulta.
- Versión y commit exacto de Soluctions1 utilizado.
- Documentos que se deben consultar (`AGENTS.md`, `docs/CORE_STANDARD.md`, y según la tarea `docs/GOVERNANCE.md`, `docs/SPECIFICATION_METHOD.md`, `docs/RISK_MODEL.md`, `docs/EVIDENCE_AND_VERIFICATION.md`).
- Dónde vive la evidencia del proyecto consumidor (su propio `evidence/`).
- Quién aprueba actualizaciones del framework y con qué revisión.
- Fecha de última sincronización.

Plantilla sugerida (copiar en el proyecto consumidor):
```markdown
# Integración con Soluctions1

- Ruta: `<ruta/local/o/submodulo>`
- Versión: `0.1.1`
- Commit fijado: `<commit verificado>`
- Fecha de sincronización: `YYYY-MM-DD`
- Punto de entrada: leer `AGENTS.md` y `docs/CORE_STANDARD.md` en la ruta indicada.
- Documentos de consulta según tarea: `docs/GOVERNANCE.md`, `docs/SPECIFICATION_METHOD.md`, `docs/RISK_MODEL.md`, `docs/EVIDENCE_AND_VERIFICATION.md`.
- Evidencia del proyecto: `evidence/` en este repositorio.
- Actualizaciones: requieren revisión y aprobación según el riesgo del proyecto.
```

## Reglas Comunes de Adopción
1. **Fijar versión/commit**: no referenciar una rama móvil para reglas de trabajo.
2. **No actualizar silenciosamente**: documentar el cambio y obtener aprobación según riesgo.
3. **Trazabilidad**: requisitos funcionales `S1-<NUMBER>`; cambios no funcionales `FIX/MAINT/DOC/OPS`.
4. **Evidencia**: en el repositorio del proyecto consumidor; referenciar la versión/commit de Soluctions1.
5. **No asumir descubrimiento automático**: verificar el mecanismo real del agente y documentar limitaciones.
6. **Estado de adaptadores**: la existencia de un archivo no demuestra que el agente lo reconozca o aplique. Ver `reports/AGENT_COMPATIBILITY_0.1.1.md`.
