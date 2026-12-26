'$Include:'../common/chunk.bi'
'$Include:'../common/biome.bi'
'$Include:'../common/area.bi'
Const Areas_MaxCache = 16
Dim Shared As Chunk Chunks(0 To 15, 0 To 15)
Dim Shared As Area Areas(0 To Areas_MaxCache - 1)
Dim Shared As HashTable Chunks_Requested, Chunks_Loaded
Dim Shared As Queue Chunks_Requested_Queue: Queue_New Chunks_Requested_Queue, 8
