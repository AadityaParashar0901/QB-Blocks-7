Type Network_Client
  As _Unsigned _Byte Connected
  As Long Id, PlayerId ' store the handle, player id
  As String InputBuffer, OutputBuffer
End Type

Dim Shared As Network_Client Network_Clients(0)
