# Contributing

Thanks for your interest in improving Coin Dash. Contributions of bug fixes, gameplay improvements, documentation, and art are welcome.

## Before you start

- Search existing issues and pull requests to avoid duplicating work.
- For a significant gameplay or design change, open an issue first to discuss the approach.
- Keep changes focused and explain any user-visible behavior change.

## Development setup

1. Install Godot 4.8.
2. Clone the repository and open the folder containing `project.godot`.
3. Make and test your changes in the Godot editor.

The project uses GDScript and has no external package dependencies.

## Project conventions

- Use tabs for GDScript indentation, matching the existing scripts.
- Keep scenes, scripts, and assets in their existing project structure.
- Preserve `.gd.uid` and `.import` files; they are part of Godot's resource metadata.
- Do not commit `.godot/` or other generated editor/import caches.
- Use clear names for nodes, scenes, scripts, and assets.

## Validation

Before opening a pull request, run the project in Godot and check that the changed behavior works. When available, run these headless checks from the project root:

```sh
godot --headless --path . --editor --quit
godot --headless --path . --quit-after 2
```

For visual or gameplay changes, include a screenshot or a short description of how to reproduce and verify the change.

## Pull requests

- Use a descriptive title and explain why the change is needed.
- Summarize the implementation and list the checks you ran.
- Link related issues.
- Keep unrelated formatting or refactoring out of the pull request.

By submitting a contribution, you agree that it may be distributed under the repository's MIT License.
