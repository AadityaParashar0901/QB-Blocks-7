Type Chunk
  As Long X, Z ' chunk position
  As _Unsigned _Byte Blocks(0 To 15, 0 To 255, 0 To 15) ' block data
  As _Unsigned _Byte Visibility(0 To 255) ' layer visibility data
  As _Unsigned _Byte Generated, Queued
End Type
