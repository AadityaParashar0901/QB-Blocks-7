Type Player
  As String * 32 Name
  As Long Id, ClientId ' store the player id, network id
  As Vec3Float Position
  As Vec2Float Angle
  As _Unsigned _Byte RenderDistance, LongRenderDistance
  As Queue ChunksRequested
End Type

Dim Shared As Player Players(0)
