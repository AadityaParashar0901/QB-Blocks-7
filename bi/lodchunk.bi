Const LodRenderData_ArraySize = 16384
Type LodChunk
  As _Unsigned _Byte State, Level
  As Long CX, CZ, PX, PZ
  As Single Time

  As _Unsigned _Byte MinHeight, MaxHeight

  As Single HeightMap(-16 To 31, -16 To 31)
  As Single BiomeMap(-16 To 31, -16 To 31)

  As Vec3Byte ColorArray(0 To LodRenderData_ArraySize)
  As Vec2Float TextureArray(0 To LodRenderData_ArraySize)
  As Vec3Int VertexArray(0 To LodRenderData_ArraySize)
  As _Unsigned Long Vertices
End Type

Const LODCHUNK_STATE_EMPTY = 0
Const LODCHUNK_STATE_HEIGHTMAP = 1
Const LODCHUNK_STATE_READY = 2

Dim Shared As LodChunk LodChunks(0 To 0, 0 To 0)
Dim Shared As Queue LodChunkQueue: Queue_New LodChunkQueue, 9
Const Lod_MaxLevel = 3

LogDebug "LOD Chunk Data Size: " + _ToStr$(Len(LodChunks(0, 0)))
