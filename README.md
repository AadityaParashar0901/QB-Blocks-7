# Voxel Terrain Engine

A small 3D voxel-world engine prototype written in **QB64**. It generates terrain procedurally, streams chunks around the player, and renders the world with OpenGL.

## Features

- **Procedural terrain:** 2D fractal Perlin noise is used to generate terrain height and biome maps.
- **Biome-based surfaces:** terrain selects sand, grass, or snow based on the generated biome.
- **Water and underground layers:** the world includes a configurable water level, dirt, and stone.
- **Procedural trees:** oak trunks and leaf canopies are placed during the feature-generation stage.
- **Chunk streaming:** chunks are queued and generated in stages as the player moves.
- **Level of detail (LOD):** distant terrain uses lower-resolution height-map meshes.
- **OpenGL rendering:** textured geometry is rendered using a texture atlas, frustum culling, and ambient occlusion.
- **Debug information:** FPS, player position, chunk queues, visible geometry, and chunk-generation timings can be displayed.

## Requirements

- **QB64** with support for the OpenGL and `_GL` features used by the source.
- The project's asset files, including `assets/assets.list` and the texture images referenced by that file.

The source uses QB64-specific functionality such as `_MEM`, `_GLRender`, OpenGL calls, and QB64 image and input routines. A standard C/C++ compiler cannot build it directly.

## Project layout

The code is organized into logical sections using include-style comments:

| Section | Responsibility |
| --- | --- |
| `bi/game` | Game state and rendering settings |
| `bi/player` | Player state and movement |
| `bi/chunk` | Chunk data, generation, block access, and mesh creation |
| `bi/lodchunk` | Distant terrain data and LOD mesh generation |
| `bi/assets` | Texture, model, and block definitions |
| `bi/gl` | OpenGL rendering, input, and debug display |
| `lib/perlin` | Cached 2D Perlin noise and fractal noise |
| `lib/queue` | String-backed queue used for chunk work |
| `lib/hashtable` | Hash table for chunk-coordinate data |
| `lib/liststring` | Compact string-list utilities |
| `lib/tokenizer` | Tokenization of the asset definition file |
| `lib/memory` | Memory clearing and copying helpers |

These sections are currently contained in the main source file; the include-style comments indicate their intended module boundaries.

## Assets

At startup, the program loads:

```text
assets/
├── assets.list
├── blocks/
│   └── *.png
└── flowers/
    └── *.png
```

`assets/assets.list` defines the texture size, texture names, and block definitions. Texture images are searched for in the `blocks` and `flowers` directories.

Each block can define:
- A name.
- One texture for all faces, or separate textures for its six faces.
- Optional `flora`, `transparent`, and `omit` flags.
- An optional model name.

The built-in `air` block is transparent and uses block ID `0`. Terrain generation also expects block names including `sand`, `grass`, `snow`, `water`, `dirt`, `stone`, `oak_log`, and `oak_leaves`.

## Building and running

1. Install a QB64 version that supports the QB64 and OpenGL features used by this project.
2. Keep the source file and the `assets` directory in the expected relative layout.
3. Open the main `.bas` source file in the QB64 IDE.
4. Compile and run it from QB64.

The program loads `assets/assets.list` using a relative path, so launch it with the project directory as the working directory. The source provided with this README does not specify a separate build script or command-line build configuration.

## Controls

| Input | Action |
| --- | --- |
| `W` | Move forward |
| `S` | Move backward |
| `A` | Move left |
| `D` | Move right |
| Mouse | Look around |
| `Space` | Move upward |
| Left Shift | Move downward |
| `Left Ctrl` | Move faster |
| `Esc` | Pause / resume |

The source also contains keyboard toggles for the debug display and chunk generation. Their key codes are handled directly in `GLKeyboard`; the source does not document their key names.

## World and chunk generation

The world is divided into **16 × 16 horizontal chunks**, with a vertical block range of **0–255**. The water level is configured as `128`.

A regular chunk moves through these states:

1. `EMPTY`
2. `BIOME`
3. `BLOCKS`
4. `FEATURES`
5. `READY`

The stages calculate biome data, create terrain blocks, place features, and build render geometry. Chunk work is queued around the player's current chunk, and each update processes a limited number of queued entries.

Distant terrain uses a separate LOD chunk pipeline. Its mesh sampling step increases with LOD level, reducing geometric detail farther from the player.

## Rendering notes

- Textures are combined into a texture atlas at startup.
- Opaque and transparent block geometry are collected separately.
- Frustum/AABB checks skip chunks outside the camera view.
- Ambient occlusion is calculated per generated vertex using nearby block occupancy.
- Distant LOD terrain is rendered when a regular chunk is not ready.

The engine currently uses fixed-function-style OpenGL calls through QB64's OpenGL interface.

## Current scope and limitations

This repository snapshot is a prototype rather than a finished game. The provided source includes terrain generation, chunk/LOD processing, rendering, and basic free-fly movement. It does not show a complete gameplay loop, collision or gravity system, block-editing interface, save/load system, or multiplayer implementation.

Some values are configured directly in the source, including render distance, LOD distance, FPS limit, field of view, mouse sensitivity, mipmap mode, and water level.

## Configuration

Important defaults in the source:

| Setting | Default |
| --- | ---: |
| Main FPS limit | 90 |
| Main chunk render distance | 8 chunks |
| Maximum chunk render distance constant | 10 chunks |
| LOD distance | 16 chunks |
| Water level | 128 |
| Field of view | 90° |
| Mouse sensitivity X/Y | 0.25 / 0.25 |
| Texture size | 16 × 16 |
| Mipmap mode | 4 |

## License

No license is specified in the supplied source. Add a `LICENSE` file before distributing the project if you want to grant others explicit reuse rights.
