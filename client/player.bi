Type Player
  As String * 32 Name
  As Long Id, ClientId ' store the player id, network id
  As Vec3Float Position
  As Vec2Float Angle
  As Queue ChunksRequested
End Type
Type PlayerData
  As Vec2Long Chunk, oldChunk
End Type

Dim Shared As Player ThisPlayer
ThisPlayer.Position.Y = 320
ThisPlayer.Angle.Y = 90
Dim Shared As PlayerData ThisPlayerData
