$Console
$Resize:On
'$Dynamic
DefLng A-Z
Randomize Timer

Const LogLevel = 0

'$Include:'lib/fps.bi'
'$Include:'bi/vector.bi'
'$Include:'lib/queue.bi'
'$Include:'lib/hashtable.bi'
'$Include:'client/game.bi'
'$Include:'common/assets.bi'
'$Include:'client/chunk.bi'
'$Include:'client/player.bi'

Dim Shared As FpsType MainFps, GraphicsFps
T = MainScreen(640, 480)

Assets_Load "assets/assets.list"
For Tries = 1 To 3
  If Network_Host&("") Then Exit For
  If Tries = 3 Then System
  _Delay 1
Next Tries

Do
  _Limit 60
  CalculateFps MainFps
  Game.Tick = Game.Tick + 1
  If _Resize Then T = MainScreen(_ResizeWidth, _ResizeHeight)

  Network
  Chunk
  Render
Loop
System

'$Include:'client/network.bm'
'$Include:'client/assets.bm'

'$Include:'gl/gl.bm'
'$Include:'gl/screen.bm'
'$Include:'client/chunks.bm'
'$Include:'client/player.bm'

'$Include:'client/render.bm'

'$Include:'lib/fps.bm'
$Checking:Off
'$Include:'lib/vector.bm'
'$Include:'lib/queue.bm'
'$Include:'lib/hashtable.bm'
'$Include:'lib/fastcvl.bm'
'$Include:'lib/fastmkl.bm'
'$Include:'lib/tokenizer.bm'
'$Include:'lib/liststring.bm'
'$Include:'lib/printsize.bm'
'$Include:'lib/round.bm'
'$Include:'common/log.bm'
$Checking:On
