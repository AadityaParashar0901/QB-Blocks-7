'$Include:'../common/chunk.bi'
Const RenderData_ArraySize = 16384
Const Blocks_TotalTypes = 2
Type RenderData
  As _Unsigned _Byte Ready
  As Long X, Z
  As Long TX, TZ
  As Vec3Byte ColorArray(0 To RenderData_ArraySize, 1 To Blocks_TotalTypes)
  As Vec2Float TextureArray(0 To RenderData_ArraySize, 1 To Blocks_TotalTypes)
  As Vec3Int VertexArray(0 To RenderData_ArraySize, 1 To Blocks_TotalTypes)
  As _Unsigned Long Vertices(1 To Blocks_TotalTypes)
End Type
Const Chunks_MaxRenderDistance = 13
Dim Shared As Chunk Chunks(0, 0)
Dim Shared As RenderData Renders(0, 0)
Dim Shared As Queue Chunks_Queue, Render_Queue: Queue_New Chunks_Queue, 8: Queue_New Render_Queue, 8
LogDebug "Chunk Data Size: " + _ToStr$(Len(Chunks(0, 0)))
LogDebug "Render Data Size: " + _ToStr$(Len(Renders(0, 0)))
LogDebug "Total Data Size: " + _ToStr$(Len(Chunks(0, 0)) + Len(Renders(0, 0)))
'$Include:'../assets/models/cube.bi'
