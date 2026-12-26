Type Area
  As _Unsigned _Byte State
  As Long X, Z
  As Single HillMap(0 To 255, 0 To 255)
  As Single BiomeMap(0 To 255, 0 To 255)
  As Single HeightMap(0 To 255, 0 To 255)
  As Single FeatureMap(0 To 255, 0 To 255)
  As _Unsigned _Byte Blocks(0 To 255, 0 To 255, 0 To 255)
  As _Unsigned _Byte UpdateBlocks(0 To 255, 0 To 255, 0 To 255)
  As _Unsigned Integer Dirty(0 To 15)
  As _Unsigned _Integer64 LastUsedTick
End Type
Const AREA_STATE_EMPTY = 0
Const AREA_STATE_BIOME = 1
Const AREA_STATE_BLOCKS = 2
Const AREA_STATE_FEATURES = 3
Const AREA_STATE_FINISHED = 4
