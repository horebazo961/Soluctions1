# GTA3-PILOT - Perfil de Proyecto Soluctions1

## Metadatos
- **Versión del framework de referencia**: 0.1.0 (commit `ce9b02ed66206360d116d86133a68cf77a1765fa`)
- **Fijación en el proyecto consumidor**: NOT VERIFIED (no gestionada por este repositorio; ver `docs/ADOPTION_GUIDE.md`)
- **Riesgo reportado**: R2 (múltiples componentes, comportamiento de usuario)
- **Estado**: Contexto histórico; no revalidado en 0.1.1

## Objetivo
Construir una vertical slice jugable en Godot 4.8.

## Validación Requerida (según framework S1)
### Escenas y Recursos
- Listado verificado de archivos .tscn, scripts y modelos.
- Licencias de recursos confirmadas.
- Organización de nodos y agrupaciones lógicas.

### Control del Personaje
- Comando de movimiento (w/a/s/d o gamepad) probado en runtime.
- Colisión con paredes y objetos comprobada.
- Sistema de daño y muerte probado.

### Animaciones y Transiciones de Estado
- Animación de idle, run, jump, fall confirmada visualmente.
- Transiciones suaves entre estados (idle → run → jump → fall).
- Validación de tiempos y FPS de cada animación.

### Armas y Comportamiento
- Arma equipable con disparo probado.
- Sistema de balas/balas restantes comprobado.
- Recarga funcional verificada.

### Enemigos e IA
- Patrulla o comportamiento de búsqueda probado.
- Detección de jugador dentro de rango configurable.
- Ruta de navegación con avoidance de obstáculos.

### Colisiones y Daño
- Colisión jugador-enemigo detectada.
- Sistema de reducción de salud probado.
- Efecto de daño (partículas, screen shake) verificado.

### HUD e Interacción
- Barra de vida visible y actualizada en tiempo real.
- Indicador de balas o munición.
- Mensajes de pickup o pick-up items recogidos.

### Rendimiento y Pruebas de Jugabilidad
- FPS mínimo garantizado (ej. 30 FPS en hardware de referencia).
- Sin lag grave en escenas con múltiples objetos.
- Tests de jugabilidad grabados o descripciones de escenarios probados.

## Evidencia Necesaria (no necesariamente presente)
- Gameplay footage o screenshots verificadas.
- Comandos de test de colisión y daño.
- Métricas de rendimiento (FPS, memoria).
- Listado de recursos .tscn, scripts y modelos con licencia verificada.

## Nota Crítica
La existencia de archivos .tscn, scripts o modelos no demuestra que exista una experiencia jugable. La aceptación debe incluir pruebas runtime y evidencia de interacción. Los informes previos de 12/12 pruebas cross-tenant y 87/87 pruebas generales no se aplican a este proyecto (son de PAEH CORE).

## Estado Actual
- **No revalidado**: No se han ejecutado pruebas runtime ni se ha verificado interacción de juego.
- **Lecciones aprendidas**: La documentación de proyectos debe incluir evidencia de ejecución real, no solo archivos fuente.
- **Próximos pasos**: Si se reactiva el proyecto, aplicar framework S1 con pruebas de Godot 4.8 y evidencia de gameplay.