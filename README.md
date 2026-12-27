# Sky Racer - flying Tesla racing game (Android)

An Android racing game I built in Godot. You drive a flying Tesla against AI cars on a road that runs from a city into a village, collect coins to unlock the boost that lets the car fly, and race to the finish line. The app on my phone is called **Sky Racer**.

This repository holds the game script (the whole game logic is in one GDScript file) and the Android export preset. The 3D car, tree and building assets are third-party models and are not included here.

## What the game does

- **Race** against 4-5 AI cars on a curving road, with a minimap in the corner.
- **Car showroom and selection** before the start: the car can be rotated and its colour changed, and every car starts together after a 3-2-1 countdown.
- **Two control schemes**: a joystick mode (one large stick, moved in from the screen edge) and a gyro mode (tilt the phone like a steering wheel in landscape, with separate accelerator and brake pedals). Steering direction can be inverted in the settings.
- **Boost coin**: collecting it unlocks flying, so the car can lift over the other cars.
- **Pause menu** behind the settings icon (Resume / Restart Race / Main Menu).
- **Customize Controls**: every on-screen button can be dragged to a new position and saved, with a reset.
- **Quality settings** (Low / Medium / High) because the test phone is a Galaxy M31 and the game had to stay playable.
- **Damage and physics touches**: cars are thrown forward when hit, wheels spin with speed, the front wheels steer, brake lights come on.

## How it is built

- Godot 4, GDScript, Android export. Everything is procedural in `scripts/main.gd`: the road, terrain, buildings, trees, traffic, the HUD and the menus are generated from code rather than hand-placed scenes.
- Cars load lazily from `res://assets/cars/...` on first use and the cache entry is dropped when the car changes, to keep startup time and memory down on a mid-range phone.
- The player's car is a shell model plus measured wheel positions; `shell_defs` in the script holds the normalisation numbers (yaw, scale, position, wheel radius) for each car model so that every model drives the same way.
- Car models are CC0 or CC BY from grab3d.com and the "Generic passenger car pack" by Comrade1280; the licence for each is noted in the script next to its path.

## Controls

| | Joystick mode | Gyro mode |
| --- | --- | --- |
| Steer | joystick left/right | tilt the phone |
| Accelerate | joystick up | right pedal button |
| Brake | joystick down | left pedal button |
| Fly | boost button (after collecting the boost coin) | same |

## Building it

1. Create a Godot 4 project, copy `scripts/main.gd` into `scripts/` and `export_presets.cfg` into the project root.
2. Add the car models under `assets/cars/` using the paths listed at the top of `main.gd` (or edit `shell_paths` to match your own models).
3. Install the Android export templates, set your own keystore in the export preset, and export the APK.

## Status

Paused. The game reached version 1.5.42-dev as a test build and installs and runs on my phone, but:

- The signing key and the build machine were lost on 16 December 2026, so a new build cannot install over the copy on my phone without uninstalling it first.
- Race smoothness on the M31 was the open problem when I stopped: the car selection screen was fixed, but the frame rate drops once the race starts. The graphics work (3D trees, terrain, buildings) was done before that and is in this script.
- The source here is the last saved full script, from the 1.5.24-dev build. Later builds changed mostly graphics detail.

## Repo layout

```
scripts/main.gd        the whole game (Godot 4 GDScript, ~3,800 lines)
export_presets.cfg     Android export preset (keystore fields cleared)
```
