Const RenderData_ArraySize = 16384
Const Blocks_TotalTypes = 2
Type Chunk
  As _Unsigned _Byte State
  As Long CX, CZ ' chunk position
  As Long PX, PZ ' block position
  As Single Time

  As Single BiomeMap(0 To 15, 0 To 15)
  As Single HeightMap(0 To 15, 0 To 15)
  As Single FeatureMap(0 To 15, 0 To 15)
  As Single FeatureMap2(0 To 15, 0 To 15)

  As _Unsigned _Byte Blocks(0 To 15, 0 To 255, 0 To 15) ' block data
  As _Unsigned _Byte DirtyBlocks(0 To 15, 0 To 255, 0 To 15) ' pending block data
  As _Unsigned _Byte Visibility(0 To 255) ' layer visibility data
  As _Unsigned _Byte MinHeight, MaxHeight

  As Vec3Byte ColorArray(0 To RenderData_ArraySize, 1 To Blocks_TotalTypes)
  As Vec2Float TextureArray(0 To RenderData_ArraySize, 1 To Blocks_TotalTypes)
  As Vec3Int VertexArray(0 To RenderData_ArraySize, 1 To Blocks_TotalTypes)
  As _Unsigned Long Vertices(1 To Blocks_TotalTypes)
End Type

Const CHUNK_STATE_EMPTY = 0
Const CHUNK_STATE_BIOME = 1
Const CHUNK_STATE_BLOCKS = 2
Const CHUNK_STATE_FEATURES = 3
Const CHUNK_STATE_READY = 4

Const tmpMaxChunks = (2 * Chunks_MaxRenderDistance + 1) * (2 * Chunks_MaxRenderDistance + 1)
Dim Shared As Chunk Chunks(0 To tmpMaxChunks - 1)
Dim Shared As Vec2Long ChunksStart, ChunksEnd
Dim Shared As Queue ChunkQueue: Queue_New ChunkQueue, 8

LogDebug "Chunk Data Size: " + _ToStr$(Len(Chunks(0)))
