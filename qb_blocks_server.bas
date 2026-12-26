$Console:Only
'$Dynamic
DefLng A-Z
$ErrorLocation:On

Const LogLevel = 0

'$Include:'bi/vector.bi'
'$Include:'lib/queue.bi'
'$Include:'lib/hashtable.bi'
'$Include:'server/network.bi'
'$Include:'server/player.bi'
'$Include:'common/assets.bi'
'$Include:'server/chunk.bi'

Const Network_NewConnection_WaitTime = 3 ' seconds
Type Game
  As _Unsigned _Integer64 Tick
End Type
Dim Shared As Game Game

Assets_Load "assets/assets.list"
Biomes_Load "common/biomes.list"
Do
  _Limit 60
  Game.Tick = Game.Tick + 1
  Network

  Player
'  For I = 1 To UBound(Players)
'      Print _Trim$(Players(I).Name)
'      Print "    Position: "; _ToStr$(Players(I).Position.X) + "," + _ToStr$(Players(I).Position.Y) + "," + _ToStr$(Players(I).Position.Z)
'      Print "    Angle: "; _ToStr$(Players(I).Angle.X) + "," + _ToStr$(Players(I).Angle.Y)
'  Next I
Loop
System

'$Include:'server/network.bm'
'$Include:'server/player.bm'
'$Include:'common/assets.bm'
'$Include:'common/biomes.bm'
'$Include:'server/chunk.bm'
'$Include:'server/area.bm'
'$Include:'common/chunk.bm'

$Checking:Off
'$Include:'lib/vector.bm'
'$Include:'lib/queue.bm'
'$Include:'lib/hashtable.bm'
'$Include:'lib/fastcvl.bm'
'$Include:'lib/fastmkl.bm'
'$Include:'lib/tokenizer.bm'
'$Include:'lib/array.bm'

'$Include:'common/log.bm'
'$Include:'lib/liststring.bm'
$Checking:On
