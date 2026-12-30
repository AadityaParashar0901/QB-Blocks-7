$Console
$Resize:On
'$Dynamic
DefLng A-Z
Randomize Timer
$ErrorLocation:On

Const LogLevel = 1

'$Include:'bi/fps.bi'
'$Include:'bi/vector.bi'
'$Include:'lib/queue.bi'
'$Include:'lib/hashtable.bi'
'$Include:'bi/game.bi'
'$Include:'bi/settings.bi'

'$Include:'bi/assets.bi'
'$Include:'bi/chunk.bi'
'$Include:'bi/lodchunk.bi'
'$Include:'assets/models/cube.bi'
'$Include:'bi/player.bi'

Dim Shared As FpsType MainFps, GraphicsFps
T = MainScreen(1600, 900)
_GLRender _BEHIND

Assets_Load "assets/assets.list"
Do
  _Limit 60
  CalculateFps MainFps
  Game.Tick = Game.Tick + 1
  If _Resize Then T = MainScreen(_ResizeWidth, _ResizeHeight)

  If Game_GenerateChunks = 0 Then _Continue
  Chunk
  LodChunk
Loop
System

'$Include:'bi/assets.bm'
'$Include:'lib/gl_generate_texture.bm'

'$Include:'bi/gl.bm'
'$Include:'bi/screen.bm'
'$Include:'bi/chunk.bm'
'$Include:'bi/lodchunk.bm'

'$Include:'bi/player.bm'

'$Include:'lib/fps.bm'
$Checking:Off
Sub Memory_Clear (Offset As _Offset, Size As _Unsigned Long) Static
  Static As _Mem M
  M = _Mem(Offset, Size)
  _MemFill M, M.Offset, M.Size, 0 As _Unsigned _Byte
  _MemFree M
End Sub
'$Include:'bi/vector.bm'
'$Include:'lib/queue.bm'
'$Include:'lib/hashtable.bm'
'$Include:'lib/fastcvl.bm'
'$Include:'lib/fastmkl.bm'
'$Include:'lib/tokenizer.bm'
'$Include:'lib/liststring.bm'
'$Include:'lib/perlin.bm'
'$Include:'lib/printsize.bm'
'$Include:'lib/round.bm'
'$Include:'bi/log.bm'
$Checking:On
