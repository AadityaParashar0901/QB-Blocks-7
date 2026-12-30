Type Game
  As _Unsigned _Integer64 Tick
  As _Unsigned Integer Fps, RenderDistance, LodDistance
  As _Byte MipMap, Fog, Fov, State
  As Single MouseSensitivityX, MouseSensitivityY
End Type
Dim Shared As Game Game
Game.Tick = 0
Game.RenderDistance = 8
Game.LodDistance = 16
Game.Fps = 90
Game.Fog = -1
Game.Fov = 90
Game.MipMap = 4
Game.MouseSensitivityX = 0.25
Game.MouseSensitivityY = 0.25
Const GameState_Play = 1
Const GameState_Pause = 2
