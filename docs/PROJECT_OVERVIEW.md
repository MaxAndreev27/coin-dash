# Project Overview

Coin Dash is a single-screen 2D game. `project.godot` sets `main.tscn` as the project entry scene and configures a 480 × 720 viewport.

## Gameplay loop

1. The player starts with 30 seconds, three lives, and an initial wave of coins.
2. Collecting a coin increases the score by one.
3. Touching a cactus removes one life. The player plays the hurt animation and returns to the center while lives remain.
4. Collecting a power-up adds 5 seconds to the remaining time.
5. Clearing all coins starts a new, larger wave, adds 5 seconds, and schedules a power-up to appear 5–10 seconds later.
6. The game ends when the timer reaches zero or the player loses all lives.

Items use the cactus collision bounds plus a safety margin when choosing spawn positions.

## Scene tree

```text
main.tscn
└── Main (Node, main.gd)
    ├── Background (TextureRect)
    ├── Player (instance of player.tscn)
    │   ├── AnimatedSprite2D
    │   └── CollisionShape2D
    ├── GameTimer (Timer)
    ├── HUD (instance of hud.tscn)
    ├── CoinSound / LevelSound / EndSound / PowerupSound
    ├── PowerupTimer (Timer)
    └── Cactus instances (instances of cactus.tscn)
```

The coin and power-up scenes are instantiated by `main.gd` during gameplay, rather than being placed in `main.tscn` ahead of time.

## Scene and script responsibilities

| File | Responsibility |
| --- | --- |
| `main.tscn`, `main.gd` | Main game state, wave progression, item spawning, score, timer, lives, and audio. |
| `player.tscn`, `player.gd` | Player appearance, movement, directional animations, collision, and pickup/hurt signals. |
| `hud.tscn`, `hud.gd` | Score, countdown, hearts, start button, and game-over messages. |
| `coin.tscn`, `coin.gd` | Collectible coin scene, animation, and obstacle-aware repositioning. |
| `powerup.tscn`, `powerup.gd` | Timed power-up scene, pickup effect, and obstacle-aware repositioning. |
| `cactus.tscn` | Obstacle scene and collision shape. |
| `assets/` | Player, coin, power-up, and cactus sprites; audio; font; and HUD icon. |

## Input

Player movement reads Godot's built-in `ui_left`, `ui_right`, `ui_up`, and `ui_down` actions. Their default keyboard bindings can be changed in **Project > Project Settings > Input Map**.
