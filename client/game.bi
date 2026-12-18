Type Game
  As _Unsigned _Integer64 Tick
  As _Unsigned Integer Fps, RenderDistance
  As _Byte Fog, Fov, State
  As Single MouseSensitivityX, MouseSensitivityY
End Type
Dim Shared As Game Game
Game.Tick = 0
Game.RenderDistance = 8
Game.Fps = 90
Game.Fog = -1
Game.Fov = 70
Game.MouseSensitivityX = 0.5
Game.MouseSensitivityY = 0.25
Const GameState_Play = 1
Const GameState_Pause = 2
Const LoadFactor = 4

_GLRender _BEHIND
