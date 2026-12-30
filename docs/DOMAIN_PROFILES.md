# DOMAIN_PROFILES.md - Perfiles de Dominio Soluctions1

## Perfiles de Proyecto Documentados

### A. LANDING-PROMO-ENGINE
- **Objetivo**: Generar videos promocionales desde landing pages, por servicio y formato.
- **Antecedentes históricos**: Prototipo que generaba archivos MP4 con fondos uniformes y texto, sin demostrar incorporación de imágenes reales. Misión de diagnóstico electrónico para Multimakina con precio indicado de $45 y formatos vertical/horizontal.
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
  - Rendimiento y pruebas de jugabilidad (FPS mínimo, sin lag grave).
- **Evidencia necesaria**:
  - Gameplay footage o screenshots verificadas.
  - Comandos de test de colisión y daño.
  - Métricas de rendimiento (FPS, memoria).
  - Listado de recursos .tscn, scripts y modelos con licencia verificada.
- **Nota**: La existencia de archivos .tscn, scripts o modelos no demuestra que exista una experiencia jugable. La aceptación debe incluir pruebas runtime y evidencia de interacción.

### C. PAEH CORE
- **Objetivo**: Software multiempresa con aislamiento de datos.
- **Antecedentes reportados**: 12/12 pruebas cross-tenant y 87/87 pruebas generales en verde.
- **Tratamiento**: Tratar como resultado histórico reportado, no como auditoría vigente ni garantía de seguridad.
- **Incorporar**:
  - RLS (Row Level Security) en base de datos.
  - Autorización a nivel de aplicación y base de datos.
  - Aislamiento cross-tenant verificado.
  - Matrices de permisos documentadas y probadas.
  - Pruebas positivas y negativas por escenario.
  - Migraciones documentadas y reversibles cuando sea posible.
  - Funciones privilegiadas con auditoría completa.
  - Auditoría de todas las operaciones sensibles.
  - Backup y recuperación probados de punta a punta.

## Directrices Comunes a Todos los Perfiles
1. **No afirmar estado actual sin verificación**: Los antecedentes son históricos, no vigentes.
2. **Evidencia sobre afirmación**: Cada requisito debe tener evidencia asociada.
3. **Fijar versión del framework**: Cada proyecto debe referenciar commit/versión específica de Soluctions1.
4. **Distinguir hecho de hipótesis**: Las afirmaciones no verificadas deben clasificarse como ASSUMPTION o HYPOTHESIS, nunca como FACT.
5. **Aprobar riesgo proporcional**: R1-R3 determinar profundidad de especificación y revisión.