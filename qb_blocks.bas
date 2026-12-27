$Console
$Resize:On
'$Dynamic
DefLng A-Z
Randomize Timer
$ErrorLocation:On

Const LogLevel = 0

'$Include:'bi/fps.bi'
'$Include:'bi/vector.bi'
'$Include:'lib/queue.bi'
'$Include:'lib/hashtable.bi'
'$Include:'bi/game.bi'
'$Include:'bi/settings.bi'

'$Include:'bi/assets.bi'
'$Include:'bi/chunk.bi'
'$Include:'assets/models/cube.bi'
'$Include:'bi/player.bi'

Dim Shared As FpsType MainFps, GraphicsFps
T = MainScreen(640, 480)
_GLRender _BEHIND

Assets_Load "assets/assets.list"
Do
  _Limit 60
  CalculateFps MainFps
  Game.Tick = Game.Tick + 1
  If _Resize Then T = MainScreen(_ResizeWidth, _ResizeHeight)

  Chunk
Loop
System

'$Include:'bi/assets.bm'
'$Include:'lib/gl_generate_texture.bm'

'$Include:'lib/gl.bm'
'$Include:'bi/screen.bm'
'$Include:'bi/chunk.bm'

'$Include:'lib/perlin.bm'
'$Include:'bi/player.bm'
'$Include:'bi/render.bm'

'$Include:'lib/fps.bm'
$Checking:Off
'$Include:'bi/vector.bm'
'$Include:'lib/queue.bm'
'$Include:'bi/hashtable.bm'
'$Include:'lib/fastcvl.bm'
'$Include:'lib/fastmkl.bm'
'$Include:'lib/tokenizer.bm'
Sub Array_Clear (ArrayOffset As _Offset, ArraySize As _Unsigned Long) Static
  Static M As _Mem
  M = _Mem(ArrayOffset, ArraySize)
  _MemFill M, M.Offset, M.Size, 0 As _Unsigned _Byte
  _MemFree M
End Sub
'$Include:'lib/liststring.bm'
'$Include:'lib/printsize.bm'
'$Include:'lib/round.bm'
'$Include:'bi/log.bm'
$Checking:On
