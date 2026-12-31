Type Player
  As String * 32 Name
  As Long Id, ClientId ' store the player id, network id
  As Vec3Float Position
  As Vec2Float Angle
  As Vec2Long Chunk
End Type

Dim Shared As Player ThisPlayer
ThisPlayer.Position.X = 0.5
ThisPlayer.Position.Y = 320
ThisPlayer.Position.Z = 0.5
ThisPlayer.Angle.Y = 90
