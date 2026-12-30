Const LodRenderData_ArraySize = 65536
Type LodChunk
  As _Unsigned _Byte State, Level
  As Long CX, CZ, PX, PZ
  As Single Time

  As _Unsigned _Byte MinHeight, MaxHeight

  As Single HeightMap(-16 To 31, -16 To 31)
  As Single BiomeMap(-16 To 31, -16 To 31)

  As _Mem ColorArray
  As _Mem TextureArray
  As _Mem VertexArray
  As _Unsigned Long Vertices
  As _Unsigned _Byte MemorySet
End Type

Const LODCHUNK_STATE_EMPTY = 0
Const LODCHUNK_STATE_HEIGHTMAP = 1
Const LODCHUNK_STATE_READY = 2

Const tmpMaxLodChunks = (2 * LodChunks_MaxLodDistance + 1) * (2 * LodChunks_MaxLodDistance + 1)
Dim Shared As LodChunk LodChunks(0 To tmpMaxLodChunks - 1)
Dim Shared As Vec2Long LodChunksStart, LodChunksEnd
Dim Shared As Queue LodChunkQueue: Queue_New LodChunkQueue, 9
Const Lod_MaxLevel = 3

LogDebug "LOD Chunk Data Size: " + _ToStr$(Len(LodChunks(0)))
