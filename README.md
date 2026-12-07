# 🗡️ El Último Cazador

> *Plata para los muertos. Acero para los hombres.*

Juego de acción y aventura 3D con **desplazamiento lateral (2.5D)** y **batallas por turnos**, ambientado en un mundo de fantasía oscura y desarrollado en equipo con el motor gráfico **Godot 4**. Versión actual: **1.0.0**, con los tres niveles de la historia.

![Portada de El Último Cazador](docs/img/final/portada.png)

| | |
|---|---|
| 🌐 **Jugar en el navegador** | https://cazador.loopsoftware.com.mx |
| ⬇️ **Descargas (Windows y macOS)** | https://github.com/ElJavierB0/el-ultimo-cazador-ue5/releases/latest |
| 📦 **Repositorio** | https://github.com/ElJavierB0/el-ultimo-cazador-ue5 |
| 📋 **Proyecto (tarjetas)** | https://github.com/users/ElJavierB0/projects/3 |
| 🎮 **Caso práctico (prototipo jugable)** | https://ultimo.loopsoftware.com.mx · [código](https://github.com/ElJavierB0/el-ultimo-cazador) |
| 🚀 **Act 3 · Portafolio de evidencias** (liberación y distribución) | [docs/Act3-Portafolio-de-Evidencias.docx](docs/Act3-Portafolio-de-Evidencias.docx) |
| 📘 **Act 2 · Portafolio de evidencias** (beta, manual y reporte de pruebas) | [docs/Act2-Portafolio-de-Evidencias.docx](docs/Act2-Portafolio-de-Evidencias.docx) |
| 📄 **Act 1 · GDD** | [docs/GDD-El-Ultimo-Cazador-UE5.docx](docs/GDD-El-Ultimo-Cazador-UE5.docx) |
| 🖥️ **Act 1 · Documento técnico** | [docs/Documento-Tecnico-Hardware-Software.docx](docs/Documento-Tecnico-Hardware-Software.docx) |

> **Creación de Videojuegos.** Act 1, parte 2: planeación en equipo. Act 2: beta del videojuego con POO. **Act 3: liberación y distribución.**

---

## ⬇️ Descargar, instalar y jugar

No hace falta instalar Godot para jugar. Elige una opción:

| Opción | Pasos |
|---|---|
| 🌐 **Navegador** (Chrome, Edge, Firefox o Safari recientes) | 1. Abrir https://cazador.loopsoftware.com.mx · 2. Esperar a que cargue (unos 15 MB la primera vez) · 3. Hacer clic en el juego para activar el sonido |
| 🪟 **Windows 10 / 11 (64 bits)** | 1. Descargar [`ElUltimoCazador-Windows.exe`](https://github.com/ElJavierB0/el-ultimo-cazador-ue5/releases/latest/download/ElUltimoCazador-Windows.exe) (también con el botón **⬇ Windows** de la página del juego o desde [Releases](https://github.com/ElJavierB0/el-ultimo-cazador-ue5/releases/latest)) · 2. Abrirlo con doble clic: no se instala, es un solo archivo · 3. Si aparece «Windows protegió su PC», elegir **Más información → Ejecutar de todas formas** (el juego no está firmado digitalmente) |
| 🍎 **macOS 11 o posterior** (Intel o Apple Silicon) | 1. Descargar [`ElUltimoCazador-macOS.zip`](https://github.com/ElJavierB0/el-ultimo-cazador-ue5/releases/latest/download/ElUltimoCazador-macOS.zip) (también con el botón **⬇ macOS** de la página del juego o desde [Releases](https://github.com/ElJavierB0/el-ultimo-cazador-ue5/releases/latest)) · 2. Abrir el `.zip` y mover **El Último Cazador** a **Aplicaciones** · 3. La primera vez: clic derecho sobre la app → **Abrir** → **Abrir** (no está firmada por Apple). Si macOS no deja abrirla: **Ajustes del Sistema → Privacidad y seguridad → Abrir de todas formas** |

**Requisitos mínimos:** procesador de 4 núcleos, 4 GB de RAM y una gráfica compatible con Vulkan, Metal o DirectX 12 (en el navegador, WebGL 2). El avance se guarda solo al encender cada hoguera; desde el título, **Continuar** retoma la partida.

Los cambios de cada versión están en [CHANGELOG.md](CHANGELOG.md).

### Empaque
- **Portada** ([`docs/img/final/portada.png`](docs/img/final/portada.png)): escena del propio juego, renderizada sin interfaz con [`juego/tools/keyart.gd`](juego/tools/keyart.gd), más el título y los créditos.
- **Pantalla de arranque:** la misma portada aparece al abrir el juego en Windows y macOS mientras carga.
- **Página web** ([`juego/web/shell.html`](juego/web/shell.html)): en lugar de la pantalla negra de Godot, la portada con barra de carga y controles. Al terminar de cargar muestra **Jugar** y no entra sola al juego. Tiene botones para descargar directo la versión de Windows o macOS, o ir a todas las versiones. Se adapta a pantallas angostas.
- **Ícono** de la app: [`juego/assets/icon.svg`](juego/assets/icon.svg).
- **Portada alternativa** del Castillo de Ceniza, de Guadalupe ([`docs/img/final/portada_castillo.png`](docs/img/final/portada_castillo.png)).

| | |
|---|---|
| ![](docs/img/final/web_carga.png) Página web mientras carga | ![](docs/img/final/creditos.png) Créditos con foto y nombre de cada integrante |
| ![](docs/img/final/titulo.png) Pantalla de título | ![](docs/img/final/portada_castillo.png) Portada alternativa |

### Escenas de la versión final
| | |
|---|---|
| ![](docs/img/beta/07_exploracion.png) Nivel 1: Bosque de Velmora | ![](docs/img/beta/11_guardian_accion.png) Caballero Caído, guardián del bosque |
| ![](docs/img/beta/14_pantano_exploracion.png) Nivel 2: Pantano de Bruma | ![](docs/img/beta/15_pantano_guardian.png) Bruja del Pantano |
| ![](docs/img/final/castillo_exploracion.png) Nivel 3: Castillo de Ceniza | ![](docs/img/final/castillo_guardian.png) Señor de la Ceniza, jefe final |
| ![](docs/img/beta/09_trueque.png) Trueque en la hoguera | ![](docs/img/final/victoria.png) Victoria |

---

## 🎮 Actividad 2: versión beta

La beta incluye **dos niveles completos**: el Bosque de Velmora y el Pantano de Bruma, cada uno con sus enemigos, su guardián, hogueras y trueque. También tiene puntaje, vidas, guardado de partida con récord y las pantallas de inicio a fin.

| Elemento solicitado | Cómo se integra | Código |
|---|---|---|
| **Eventos** | Bus de señales: quien provoca algo solo avisa; puntaje, interfaz y audio reaccionan | [`events.gd`](juego/scripts/autoload/events.gd) |
| **Comportamientos** | Patrulla, giro en orillas y paredes; el guardián vigila al jugador | [`enemy.gd`](juego/scripts/entities/enemy.gd), [`guardian.gd`](juego/scripts/entities/guardian.gd) |
| **Transacciones** | Trueque de monedas con validación, comprobante e historial | [`shop.gd`](juego/scripts/core/shop.gd), [`transaction.gd`](juego/scripts/core/transaction.gd) |
| **Acciones** | Correr, saltar y seis acciones de batalla | [`player.gd`](juego/scripts/entities/player.gd), [`battle/actions/`](juego/scripts/battle/actions) |
| **Colisiones** | Suelo, paredes, objetos, enemigos, vacíos y agua | [`entity.gd`](juego/scripts/entities/entity.gd), [`trigger.gd`](juego/scripts/items/trigger.gd) |
| **Puntaje** | Cálculo por eventos con desglose por nivel y récord guardado | [`score_system.gd`](juego/scripts/core/score_system.gd), [`save_system.gd`](juego/scripts/core/save_system.gd) |
| **Oportunidades (vidas)** | 3 vidas, puntos de control, reaparición y fin de la partida | [`game.gd`](juego/scripts/autoload/game.gd), [`bonfire.gd`](juego/scripts/items/bonfire.gd) |

### Capturas
| | |
|---|---|
| ![](docs/img/beta/07_exploracion.png) Exploración | ![](docs/img/beta/08_hoguera.png) Hoguera (punto de control) |
| ![](docs/img/beta/09_trueque.png) Transacción rechazada por falta de monedas | ![](docs/img/beta/05_batalla_menu.png) Menú de batalla |
| ![](docs/img/beta/06_batalla_accion.png) Señal Ascua | ![](docs/img/beta/11_guardian_accion.png) Guardián del nivel |
| ![](docs/img/beta/12_nivel_completado.png) Desglose del puntaje | ![](docs/img/beta/13_fin_beta.png) Fin de la beta |
| ![](docs/img/beta/14_pantano_exploracion.png) Nivel 2: Pantano de Bruma | ![](docs/img/beta/15_pantano_guardian.png) Bruja del Pantano |

### Ejecutar
1. Instalar [Godot 4.7](https://godotengine.org/download) (versión estándar).
2. Clonar este repositorio e importar `juego/project.godot`.
3. Presionar **F5**.

```bash
godot --headless --path juego --import                      # primera vez
godot --path juego                                          # jugar
godot --headless --path juego res://tests/tests.tscn        # 90 pruebas automáticas
```

### Controles
| Acción | Tecla |
|---|---|
| Moverse / saltar | ← → o A D / Espacio, ↑ o W |
| Trueque en la hoguera | E |
| Menús y batalla | Flechas + Enter, o el mouse |
| Volver / pausa · sonido | Esc o P · M |

### Programación orientada a objetos

```mermaid
classDiagram
    CharacterBody3D <|-- Entity
    Entity <|-- Player
    Entity <|-- Enemy
    Enemy <|-- Guardian
    Entity *-- Actor : modelo animado
    Area3D <|-- Trigger
    Trigger <|-- Pickup
    Pickup <|-- Coin
    Pickup <|-- Potion
    Trigger <|-- Bonfire
    Trigger <|-- Hazard
    Trigger <|-- ExitDoor
    Node3D <|-- LevelBase
    LevelBase <|-- LevelForest
    LevelBase o-- Entity
    LevelBase o-- Trigger
    Combatant <|-- HeroCombatant
    Combatant <|-- FoeCombatant
    HeroCombatant --> Hunter
    BattleAction <|-- SwordAction
    BattleAction <|-- EmberAction
    BattleAction <|-- AegisAction
    BattleAction <|-- PotionAction
    BattleAction <|-- FleeAction
    Battle o-- Combatant
    Battle o-- BattleAction
    Shop --> Transaction
```

| Concepto | Dónde se aplica |
|---|---|
| **Abstracción** | `Entity`, `Trigger`, `Combatant`, `BattleAction` y `LevelBase` definen lo común y dejan los detalles a sus hijas |
| **Encapsulamiento** | La vida y las monedas de `Hunter` se manejan con métodos (`take_damage`, `spend_coins`) que validan; `Shop` no deja compras a medias |
| **Herencia** | `Entity → Enemy → Guardian`, `Trigger → Pickup → Coin`, `LevelBase → LevelForest` |
| **Polimorfismo** | `_behave()`, `_touch()`, `_collect()`, `execute()` e `is_boss()` responden según la clase |
| **Composición** | Cada `Entity` tiene un `Actor`; cada `Battle` reúne combatientes y acciones |
| **Patrones** | Observador (`Events`), Comando (`BattleAction`), Método plantilla (`LevelBase`, `Entity`), Fábrica (`Enemy.create`) |

### Cambio de motor: de Unreal Engine 5 a Godot 4
La planeación de la Act 1 proponía Unreal Engine 5. Al iniciar el desarrollo se cambió a **Godot 4.7** por estas razones:

- **Equipo disponible:** Unreal con C++ en macOS necesita Xcode y decenas de GB; Godot se descarga en menos de 200 MB y no pide herramientas adicionales.
- **Trabajo en equipo:** las escenas y el código de Godot son texto, así que los Pull Requests se pueden revisar línea por línea. Los mapas y Blueprints de Unreal son binarios.
- **Alcance:** permite una beta jugable en el tiempo de la actividad y exportar a web, Windows y macOS.

El diseño del juego (historia, personajes, mecánicas, niveles y puntaje) no cambia. El GDD y el documento técnico se conservan como se entregaron en la Act 1.

| Planeado en UE5 | Equivalente en Godot |
|---|---|
| Character Movement Component | `CharacterBody3D` (`Entity`) |
| Data Assets | `Bestiary` |
| BattleManager + Sequencer | `Battle` + cámara del nivel |
| ScoreSubsystem | `ScoreSystem` (autoload `Game`) |
| UMG | Nodos `Control` (`UiKit`, `Hud`, `BattleUi`) |
| Niagara | `CPUParticles3D` (`Fx`) |
| MetaSounds | Síntesis propia (`tools/generate_audio.gd`) |

---

## 👥 Equipo

| Integrante | Rol | GitHub |
|---|---|---|
| **Guadalupe Amavizca Quintero** | Arte, niveles, audio y documentación | [@Guadalupe-16](https://github.com/Guadalupe-16) |
| **Javier Antonio Romo Bernal** | Programación, animación y efectos | [@ElJavierB0](https://github.com/ElJavierB0) |

**Profesor:** Ivan Rogelio Chenoweth Chenoweth · **Materia:** Creación de Videojuegos · Universidad Tecnológica de Hermosillo

---

## 📌 Propuesta (resumen del GDD)

### Ficha
| Elemento | Descripción |
|---|---|
| **Motor** | Godot 4.7 (planeado originalmente en Unreal Engine 5) |
| **Plataforma** | Navegador (cazador.loopsoftware.com.mx), Windows y macOS (Releases de GitHub) |
| **Género** | Plataformas de acción 2.5D + RPG por turnos |
| **Público objetivo** | 13 años en adelante (ESRB T), jugadores de PC que disfrutan los indie de fantasía oscura |
| **Duración** | 45 a 60 minutos · 1 jugador |
| **Estilo** | 3D estilizado oscuro: luz de luna con sombras, niebla, resplandor y partículas |

### Historia
Hace un siglo, la **Orden del Cuervo** protegía el reino de Velmora de las bestias que nacen de la niebla. Traicionada por el reino, la Orden cayó y solo queda uno: **Kaelen, el último cazador**. Una ceniza negra cae desde el castillo del norte: donde toca, los muertos se levantan y los hombres se corrompen. Kaelen recorre el Bosque de Velmora, el Pantano de Bruma y el Castillo de Ceniza para enfrentar al **Señor de la Ceniza**.

### Personajes
![Personajes](docs/img/personajes.png)

- **Kaelen** (protagonista): encapuchado, capa raída y espada de plata. PV 40, ATK 6, DEF según vestimenta.
- **Enemigos (ninguno se repite):** Bandido, Saqueador (humanos) · Esqueleto Errante, Asesino Óseo, Hechicero Esquelético (no-muertos).
- **Guardianes:** Caballero Caído (bosque), Bruja del Pantano (pantano), Señor de la Ceniza (castillo).

### Mecánicas
1. **Exploración lateral:** correr, salto variable con *coyote time* y *jump buffer*, monedas, pociones y hogueras (guardan la partida y curan).
2. **Batalla por turnos** con cámara cinematográfica: **ESPADA** (Acero o Plata), **SEÑAL** (Ascua o Égida, gastan vigor), **POCIÓN** o **HUIR**.
3. **Progresión:** experiencia → nivel (+PV, +ATK) y una vestimenta nueva por nivel completado.

### Niveles
| # | Nivel | Enemigos | Guardián |
|---|---|---|---|
| 1 | Bosque de Velmora | Bandido, Saqueador | Caballero Caído |
| 2 | Pantano de Bruma | Esqueleto Errante, Asesino Óseo | Bruja del Pantano |
| 3 | Castillo de Ceniza | Hechicero Esquelético | Señor de la Ceniza |

**Boceto del mapa del nivel 1** (comportamiento general en el GDD, sección 7):

![Mapa del nivel 1](docs/img/mapa_nivel1.png)

### Armas y vestimenta
| Arma / señal | Efecto |
|---|---|
| Espada de acero | ×1.5 contra humanos, ×0.5 contra no-muertos |
| Espada de plata | ×1.5 contra no-muertos, ×0.5 contra humanos |
| Señal Ascua | Fuego: ignora la defensa y quema 2 turnos (2 de vigor) |
| Señal Égida | Escudo: reduce a la mitad el siguiente golpe (1 de vigor) |

Vestimentas: **Jubón de cuero** (+2 DEF) → **Cota de malla** (+4) → **Armadura de la Orden** (+6).

### Objetos especiales
Monedas, pociones, hogueras, puerta sellada del guardián y medallón (detecta enemigos). Fondos con profundidad real: bosque nocturno con luna, pantano con niebla verde y castillo con cielo rojo y brasas.

### Storyboard
| | |
|---|---|
| ![](docs/img/01_titulo.png) Título | ![](docs/img/02_prologo.png) Prólogo |
| ![](docs/img/03_nivel.png) Exploración | ![](docs/img/04_batalla_inicio.png) Inicio de batalla |
| ![](docs/img/05_batalla_menu.png) Menú de batalla | ![](docs/img/06_batalla_ataque.png) Ataque |
| ![](docs/img/07_nivel_completado.png) Nivel completado | |

El guion completo (prólogo, diálogos de batalla, escenas entre niveles y epílogo) está en el GDD, sección 12.

### Música y efectos de audio
- **Música original** (título, bosque, pantano, castillo, batalla y jefe), sintetizada por código a partir de partituras propias.
- **Efectos:** salto, moneda, poción, hoguera, cortes de acero y plata, fuego, escudo, golpes, victoria, derrota, menú y medallón.

### Score (cálculo sobre los eventos)
| Evento | Puntos |
|---|---|
| Moneda / poción / hoguera | +10 / +25 / +50 |
| Golpe certero / crítico | +10 / +15 |
| Enemigo derrotado | +100 a +220 (guardianes +1000 / +1500 / +2500) |
| Batalla sin daño / nivel completado | +50 / +500 |
| Bono de tiempo | (240 − segundos) × 5 |
| Vidas al terminar | +1000 por vida |
| Huir / perder una vida | −25 / −200 |

```
puntaje = Σ(puntos de eventos) + Σ(bonos de tiempo) + vidas × 1000
```

---

## 🗺️ Plan de trabajo

### Fases
| Fase | Entregables | Responsable |
|---|---|---|
| 1. Planeación (Act 1) | GDD, documento técnico, README y tablero | Ambos |
| 2. Preproducción | Concept art con IA, proyecto base en Godot, mapa del nivel 1 | Guadalupe: arte · Javier: proyecto |
| 3. Producción | Personajes, animaciones, niveles, batalla, interfaz, música y efectos | Ambos |
| 4. Pruebas y liberación | Pruebas beta, balance, empaque, publicación web y Release para Windows y macOS | Ambos |

### Quién va a trabajar en qué
| Área | Javier | Guadalupe |
|---|---|---|
| Programación | Proyecto base, movimiento 2.5D, batalla por turnos, enemigos y cámara | Puntaje, guardado e inventario |
| Arte | Animaciones, paletas y efectos de partículas | Concept art con IA, materiales, escenografía y props |
| Niveles | Sistema de niveles y nivel 1 | Nivel 2 y decoración |
| Interfaz | Programación del HUD y menú de batalla | Diseño visual de la interfaz |
| Audio | Generador de audio y efectos | Música de los niveles siguientes |
| Documentación | README técnico, manual y pruebas automáticas | GDD y pruebas con personas |

### Plan técnico Git
- **Archivos de texto:** escenas, scripts y configuración de Godot se versionan como texto; los modelos, audio y tipografías son binarios ligeros (ver [`.gitattributes`](.gitattributes)).
- **`.gitignore`:** se excluyen la caché `.godot/` y las exportaciones `builds/` (ver [`.gitignore`](.gitignore)).
- **Ramas:** `main` (estable) + `feature/<tarea>` por tarjeta (ej. `feature/beta-godot`, `feature/nivel-2-pantano`).
- **Commits** en español con prefijo (`feat:`, `fix:`, `art:`, `docs:`) y **Pull Request** revisado por el otro integrante.
- **Tablero:** Pendiente → En progreso → En revisión → Hecho, con campos **Responsable** y **Fase**, e issues de programación y de **elaboración artística**.

### Arte
La versión final usa modelos y animaciones KayKit (CC0) recoloreados con un shader propio de paletas ([`palette.gdshader`](juego/shaders/palette.gdshader)), una paleta distinta por enemigo y por vestimenta. El arte propio con IA que se planeó en la Act 1 (concept art, modelos y rigging) quedó fuera del alcance de la entrega.

---

## 🙏 Créditos
- **Programación, animación y efectos:** Javier Antonio Romo Bernal
- **Arte, niveles, audio y documentación:** Guadalupe Amavizca Quintero
- **Motor:** Godot Engine 4 (licencia MIT)
- **Modelos 3D y animaciones:** [KayKit](https://kaylousberg.com) por Kay Lousberg ([CC0](https://creativecommons.org/publicdomain/zero/1.0/))
- **Tipografías:** Cinzel y Nunito (SIL Open Font License, licencias en `juego/assets/fonts`)
- **Caso práctico:** prototipo web El Último Cazador (JavaScript, Three.js)
