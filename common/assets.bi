Type Texture
  As String Name
  As Long Handle
  As _Unsigned _Byte AnimationFrames
  As Single X, Y
End Type
Type Model
  As String Name
  As Vec3Float Vertices(0 To 255)
  As Vec2Float TextureCoords(0 To 255)
  As _Unsigned _Byte Count
End Type
Type Block
  As String Name, ModelName
  As _Unsigned _Byte Faces(0 To 5), Flora, Omit, Transparent, ModelId
End Type
Type BlockHashTable
  As String Names(0 To 255)
  As _Unsigned Integer Values(0 To 255)
  As _Unsigned Integer Size
End Type
Dim Shared As Texture Assets_Textures(0)
Dim Shared As Model Assets_Models(0)
Dim Shared As Block Assets_Blocks(0)
Dim Shared As BlockHashTable Assets_Blocks_HashTable(0 To 255)
Dim Shared As _Unsigned Integer VARIABLE_TEXTURE_SIZE: VARIABLE_TEXTURE_SIZE = 16
