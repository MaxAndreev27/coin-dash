# Coin Dash

<img src="docs/images/coin-dash.png" alt="Coin Dash gameplay" width="360">

Coin Dash is a small 2D arcade game built with Godot 4.8 and GDScript. Move the player around the arena, collect coins, avoid cacti, and keep the countdown going for as long as possible.

This is a learning project based on the Coin Dash chapter in [Godot 4 Game Development Projects, Second Edition](https://github.com/PacktPublishing/Godot-4-Game-Development-Projects-Second-Edition). It has been adapted with additional gameplay behavior and assets.

## Features

- Keyboard movement in four directions, with diagonal movement supported.
- Animated player sprites for idle, horizontal movement, running up, running down, and taking damage.
- Coins to collect and cacti to avoid.
- Three lives, shown as hearts in the HUD.
- A countdown timer, with extra time for clearing a wave and collecting a power-up.
- Power-ups that appear during a wave after a randomized delay and disappear if not collected.
- Randomized item placement that avoids cactus collision areas.

## Requirements

- [Godot Engine 4.8](https://godotengine.org/download/) or a compatible Godot 4 release.
- No external packages or build tools are required.

This project currently uses GDScript. It does not require the .NET-enabled Godot build or the .NET SDK.

## Run the game

1. Clone or download this repository.
2. Open Godot and import the folder containing `project.godot`.
3. Open the project and press **F6** to run the current scene, or **F5** to run the main project.

You can also launch it from a terminal if the Godot executable is on your `PATH`:

```sh
godot --path . --editor
```

## Controls

| Action | Default keys |
| --- | --- |
| Move | Arrow keys |

The project uses Godot's built-in `ui_left`, `ui_right`, `ui_up`, and `ui_down` input actions. Change their bindings in **Project > Project Settings > Input Map**.

## Gameplay

- Collect coins to increase your score.
- Avoid cacti. A collision costs one of your three lives; losing the last life ends the game.
- Collect a power-up to add 5 seconds to the timer.
- Clear the current wave of coins to start the next wave and receive 5 extra seconds.
- After a wave is cleared, the next wave begins and a power-up is scheduled to appear 5–10 seconds later.
- A power-up remains on screen for 4 seconds, then disappears if not collected.

## Project layout

```text
assets/       Sprites, sound effects, font, and HUD heart icon
*.tscn        Godot scenes
*.gd          GDScript gameplay and UI logic
project.godot Godot project settings and main-scene entry point
docs/         Additional project documentation
```

For a scene-by-scene overview, see [docs/PROJECT_OVERVIEW.md](docs/PROJECT_OVERVIEW.md).

## Development and validation

Open the project in Godot 4.8 to edit scenes and scripts. A headless editor scan and startup check can be run with:

```sh
godot --headless --path . --editor --quit
godot --headless --path . --quit-after 2
```

The `.godot/` directory contains generated editor and import data and should not be committed. Keep `.gd.uid` and `.import` files with their corresponding project resources.

## Contributing and support

Bug reports, ideas, and pull requests are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting changes. For help, see [SUPPORT.md](SUPPORT.md); for vulnerability reports, see [SECURITY.md](SECURITY.md).

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
