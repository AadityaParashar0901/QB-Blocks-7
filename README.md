# QB Blocks 7 - The Multiplayer Update

## Server Architecture:
- 1. Network layer: will manage clients, connections, requests, updates; input & output.
  - 2a. Player list: will store the player position, angle, inventory, other stats, chunks_requested.
  - 2b. Chunk layer: will manage chunk loading & saving, distribute chunks to players.
    - 3. Simulation layer: Simulate world updates - chunks, entities.

## Client Architecture:
- 1a. Network layer: will manage host, connection, requests, updates.
  - 2. Player List: will store the player position, angle, health, maxHealth only if nearby.
    - 3a. Chunk layer: will manage chunk's render data.
    - 3b. World Layer: will manage the world, and allow block / chunk queries.
- 1b. Graphics layer: will draw chunks, entities.

This forms a tree now, which means the graphics layer is a whole another thing, and running seperately.

## Notes
### S2a3
Chunks will be stored both original & differences, compressed.
### S2a
Server will manage which chunks to prioritize - the near ones.
New requests will be added to the list, common will be joined.
Queues: \[
queue_nearest,
queue_mid,
queue_far
\]

### C1
Client-side chunk-request cooldown.
### C3b
Will generate LOD chunks.


## Network Formats
1. Chunk Packet
- Code for chunk packet
- Game version
- Chunk position X, Z
- Chunk type - original, differences
- Chunk lod - 0, 1, 2, 3
- Chunk compressed data
- Packet checksum

## Storage Formats
1. Folders for each world. Info file:
- name
- seed
- game version
- options
2. Chunk
- Game version
- Chunk position X, Z
- Chunk type - original, differences (whichever is smaller)
- Chunk compressed data {
  - full block data
  - visible layers -> will also be sent to the client for faster render data loading.
}
- Chunk checksum -> only to see if the chunk data isn't corrupted. the chunk data will be used regardless.

## Generation Formats
1. Chunk
- Empty
- Block data loaded -> { X, Z, Y } -> column based, rather than layer based.
- Render data preprocessing -> layer visibility
- Compressing -> pre-defined dictionary based
- Ready to share
