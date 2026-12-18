Sub PerlinFractal2DCache (OutputBuffer() As Single, dX As Integer, dY As Integer, O As _Unsigned _Byte, S As Single) Static
    Static As Single a, t, __dO, nX, nY, dS: Static As _Unsigned _Byte resetCache
    Static As _MEM M: Static As Integer x0, x1, y0, y1, d, c, i

    M = _Mem(OutputBuffer())
    _MemFill M, M.OFFSET, M.SIZE, 0 As Single
    _MemFree M

    Const dA = 0.5
    t = _IIf(dA = 1, (O + 1) * dA, _IIf(dA > 1, (dA ^ (O + 1)) / (dA - 1), (1 - dA ^ (O + 1)) / (1 - dA)))
    a = 1 / t
    S = 1 / S

    x0 = LBound(OutputBuffer, 1): x1 = UBound(OutputBuffer, 1)
    y0 = LBound(OutputBuffer, 2): y1 = UBound(OutputBuffer, 2)

    d = 1
    c = x1 - x0

    For __dO = 0 To O
        resetCache = -1

        nX = dX * S: nY = dY * S
        dS = S

        X = x0
        For Y = y0 To y1
            For i = 0 To c
                nX = nX + dS
                OutputBuffer(X, Y) = OutputBuffer(X, Y) + a * PerlinNoise2DCache(nX, nY, resetCache)

                X = X + d
            Next i

            nY = nY + S

            d = -d
            dS = -dS
            X = X + d
        Next Y

        a = a * dA
        S = S * 0.5
    Next __dO
End Sub

Function PerlinNoise2DCache! (X As Single, Y As Single, ResetCache As _Unsigned _Byte) Static
    Static As Vec2Float G00, G10, G01, G11
    Static As _Unsigned _Byte x0, y0, oldX, oldY, x1, y1
    Static As Integer old_tX, old_tY
    Static As Single D00, D10, D01, D11, old_X, old_Y
    Static As Single dX, dY, tX, tY, tX1, tY1, fX, fY, NX0, NX1

    Static As Vec2Float GradientCache(0 To 255)
    Static As Single ComputedFade(0 To 255), A
    Static As _Unsigned _Byte Perm(0 To 511), Init
    If Init = 0 Then
        For x0 = 0 To 255
            ' generate 256 gradients
            A = _D2R(x0 * 1.40625)
            GradientCache(x0).X = Cos(A)
            GradientCache(x0).Y = Sin(A)
            ' generate fade values
            tX = x0 / 256
            ComputedFade(x0) = tX * tX * tX * (tX * (tX * 6 - 15) + 10)
            ' generate perm table
            Perm(x0) = x0
        Next x0
        ' shuffle using Fisher-Yates
        For x0 = 255 To 1 Step -1
            y0 = Int(Rnd * (x0 + 1))
            Swap Perm(x0), Perm(y0)
        Next x0
        ' for out of bounds, and faster access
        For x0 = 0 To 255
            Perm(x0 + 256) = Perm(x0)
        Next x0
        Init = -1
    End If

    x0 = Int(X)
    y0 = Int(Y)

    tX = X - int(x)
    tY = Y - int(y)

    If oldX <> x0 _OrElse oldY <> y0 _OrElse ResetCache Then ' if the new point is in a new lattice cell
        tX1 = tX - 1
        tY1 = tY - 1

        x1 = x0 + 1
        y1 = y0 + 1
        ' calculate gradient values
        G00 = GradientCache(Perm(Perm(x0) + y0))
        G01 = GradientCache(Perm(Perm(x0) + y0 + 1))
        G10 = GradientCache(Perm(Perm(x0 + 1) + y0))
        G11 = GradientCache(Perm(Perm(x0 + 1) + y0 + 1))

        ' dot product
        D00 = G00.X * tX + G00.Y * tY
        D10 = G10.X * tX1 + G10.Y * tY
        D01 = G01.X * tX + G01.Y * tY1
        D11 = G11.X * tX1 + G11.Y * tY1

        ResetCache = 0

        oldX = x0
        oldY = y0
        old_X = X
        old_Y = Y
    Else ' if the new point is in the same lattice cell, perform cheap calculations
        dX = X - old_X
        dY = Y - old_Y

        ' shift the dot products
        D00 = D00 + G00.X * dX + G00.Y * dY
        D10 = D10 + G10.X * dX + G10.Y * dY
        D01 = D01 + G01.X * dX + G01.Y * dY
        D11 = D11 + G11.X * dX + G11.Y * dY

        old_X = X
        old_Y = Y
    End If

    ' calculate fade values if they are changed
    tX = Int(tX * 256)
    tY = Int(tY * 256)
    fX = _IIf(old_tX <> tX, ComputedFade(tX), fX)
    fY = _IIf(old_tY <> tY, ComputedFade(tY), fY)
    old_tX = tX
    old_tY = tY

    ' calculate noise samples with respect to x-axis
    NX0 = D00 + (D10 - D00) * fX
    NX1 = D01 + (D11 - D01) * fX

    ' calculate noise sample with respect to y-axis
    PerlinNoise2DCache = NX0 + (NX1 - NX0) * fY
End Function
