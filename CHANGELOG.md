# Cambios

Todos los cambios importantes de **El Último Cazador**. Las versiones siguen el formato `mayor.menor.parche`.

## [Sin publicar] · rumbo a la 1.0.0 (Act 3)

### Agregado
- **Nivel 2: Pantano de Bruma**, con Esqueleto Errante, Asesino Óseo y la guardiana Bruja del Pantano, más su escenografía y su música (Guadalupe, #27).
- **Guardado de partida y récord:** se guarda al encender una hoguera y al pasar de nivel; botón **Continuar** y récord en el título (Guadalupe, #28).
- **Créditos con foto y nombre** de cada integrante.
- **Empaque:** portada del juego, pantalla de arranque con la portada y página web propia con barra de carga y links de descarga. La herramienta `tools/keyart.gd` renderiza escenas del juego sin interfaz.
- **Versión web publicada** en https://cazador.loopsoftware.com.mx, con despliegue automático desde la rama `web`.
- Instrucciones de descarga e instalación para navegador, Windows y macOS en el README.
- El recorrido automático acepta `--level` para probar cualquier nivel.
- Pruebas nuevas: grupo S (pantano), grupo G (guardado), I-10 e I-11 (créditos). En total, 84.

### Cambiado
- La pantalla de título muestra «Versión 0.2.0-beta» (antes repetía «beta»).

### Corregido
- El recorrido automático ya no escribe en la partida guardada ni en el récord del jugador.

### Pendiente para la 1.0.0
- Nivel 3: Castillo de Ceniza y el jefe final, el Señor de la Ceniza (Guadalupe, #32).
- Release `v1.0.0` con los ejecutables de Windows y macOS.

## [0.2.0-beta] · 22 de noviembre de 2026 (Act 2)

Primera beta en Godot 4 (#25 y #26).

- Nivel 1: Bosque de Velmora, con Bandido, Saqueador y el guardián Caballero Caído.
- Movimiento 2.5D con salto variable, *coyote time* y *jump buffer*.
- Batalla por turnos con seis acciones (patrón Comando): espada de acero, espada de plata, Ascua, Égida, poción y huir.
- Trueque en las hogueras con validación, comprobante e historial.
- Puntaje por eventos con desglose, 3 vidas, puntos de control y fin de la partida.
- HUD, pausa, pantallas de historia, música y efectos de sonido.
- 72 pruebas automáticas y un recorrido completo con bot.
- Portafolio de evidencias con el manual de usuario y el reporte de pruebas.
