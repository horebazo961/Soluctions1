# LANDING-PROMO-ENGINE - Perfil de Proyecto Soluctions1

## Metadatos
- **Versión del framework de referencia**: 0.1.0 (commit `ce9b02ed66206360d116d86133a68cf77a1765fa`)
- **Fijación en el proyecto consumidor**: NOT VERIFIED (no gestionada por este repositorio; ver `docs/ADOPTION_GUIDE.md`)
- **Riesgo reportado**: R2 (comportamiento de usuario, múltiples componentes)
- **Estado**: Contexto histórico; no revalidado en 0.1.1

## Objetivo
Generar videos promocionales desde landing pages, por servicio y formato.

## Antecedentes (contexto histórico)
- Prototipo que generaba archivos MP4 con fondos uniformes y texto, sin demostrar incorporación de imágenes reales.
- Misión de diagnóstico electrónico para Multimakina con precio indicado de $45 y formatos vertical/horizontal.
- Estos antecedentes son contexto histórico, no una afirmación del estado actual.

## Lecciones de Ingeniería (extraídas de los antecedentes)
### Diferenciar diseño visual de contenido renderizado
- Verificar que los recursos gráficos estén realmente incorporados en los videos, no solo referenciados.
- Inspeccionar fotogramas de cada escena para confirmar visibilidad de elementos.

### Validación de recursos
- Comprobar procedencia y licencias de todos los recursos gráficos y de audio.
- Validar dimensiones, FPS, duración y reproducción en distintos dispositivos.

### Comportamiento del watcher y regeneración
- Verificar que el sistema de watcher detecte cambios y regenere videos incrementalmente.
- Probar regeneración con distintos formatos y confirmar salida correcta.

### Aceptación (no revalidada actualmente)
- No confundir un MP4 técnicamente válido con un video comercial visualmente aceptable.
- Cada aceptación debe estar respaldada por evidencia: comando de render, versión de herramienta, captura de salida, versión de licencias de recursos.

## Estado Actual
- **No revalidado**: Los informes previos no han sido revalidados con este framework.
- **Lecciones aprendidas**: Documentadas como contexto, no como garantía.
- **Próximos pasos**: Si se reactiva el proyecto, aplicar framework S1 completos con evidencia nueva.