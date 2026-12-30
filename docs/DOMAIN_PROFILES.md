# DOMAIN_PROFILES.md - Perfiles de Dominio Soluctions1 (0.1.1)

Los perfiles de proyecto describen antecedentes históricos y expectativas de validación. No constituyen una auditoría vigente ni una garantía de seguridad, y no han sido revalidados en 0.1.1.

## Perfiles de Proyecto Documentados

### A. LANDING-PROMO-ENGINE
- **Objetivo**: Generar videos promocionales desde landing pages, por servicio y formato.
- **Antecedentes históricos (contexto, no estado actual)**: prototipo que generaba archivos MP4 con fondos uniformes y texto, sin demostrar incorporación de imágenes reales; misión de diagnóstico electrónico para Multimakina con precio indicado de $45 y formatos vertical/horizontal.
- **Lecciones de ingeniería**:
  - Diferenciar diseño visual de contenido realmente renderizado.
  - Verificar que los recursos gráficos estén incorporados en los videos.
  - Inspeccionar fotogramas de cada escena.
  - Validar dimensiones, FPS, duración, audio y reproducción.
  - Comprobar procedencia y licencias de los recursos.
  - Verificar comportamiento del watcher y regeneración incremental.
  - No confundir un MP4 técnicamente válido con un video comercial visualmente aceptable.

### B. GTA3-PILOT
- **Objetivo**: Construir una vertical slice jugable en Godot 4.8.
- **Validación requerida**:
  - Ejecución real en Godot 4.8.
  - Control del personaje y transiciones de estado.
  - Animaciones y transiciones entre estados.
  - Armas y comportamiento de ataque.
  - Enemigos e IA básica.
  - Colisiones y sistema de daño.
  - HUD e interacción de usuario.
  - Rendimiento y pruebas de jugabilidad.
- **Evidencia necesaria**: gameplay footage o capturas verificadas; comandos/pruebas runtime de colisión y daño; métricas de rendimiento; listado de recursos `.tscn`, scripts y modelos con licencia verificada.
- **Nota**: la existencia de archivos `.tscn`, scripts o modelos no demuestra una experiencia jugable. La aceptación requiere pruebas runtime y evidencia de interacción.

### C. PAEH-CORE
- **Objetivo**: Software multiempresa con aislamiento de datos.
- **Antecedentes reportados (histórico, no revalidado)**: 12/12 pruebas cross-tenant y 87/87 pruebas generales en verde.
- **Tratamiento**: resultado histórico reportado, no auditoría vigente ni garantía de seguridad.
- **Aspectos a incorporar**:
  - RLS (Row Level Security) en base de datos.
  - Autorización a nivel de aplicación y base de datos.
  - Aislamiento cross-tenant verificado.
  - Matrices de permisos documentadas y probadas.
  - Pruebas positivas y negativas por escenario.
  - Migraciones documentadas y reversibles cuando sea posible.
  - Funciones privilegiadas con auditoría completa.
  - Auditoría de operaciones sensibles.
  - Backup y recuperación probados de punta a punta.

## Directrices Comunes
1. **No afirmar estado actual sin verificación**: los antecedentes son históricos, no vigentes.
2. **Evidencia sobre afirmación**: cada requisito debe tener evidencia asociada.
3. **Fijar versión del framework**: cada proyecto debe referenciar versión/commit específico de Soluctions1 en su instrucción local de integración (ver `docs/ADOPTION_GUIDE.md`).
4. **Distinguir hecho de hipótesis**: las afirmaciones no verificadas se clasifican como ASSUMPTION o HYPOTHESIS, nunca como FACT.
5. **Riesgo proporcional**: R1–R3 determinan profundidad de especificación, revisión, verificación y aprobación.
