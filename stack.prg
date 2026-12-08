Double PartHeight
Double PickClearance
Double TowerClearance
Double TowerHeight

Function main
    Integer PairID
    Integer ReadyToRun

    ' Set to 1 only after path validation
    ReadyToRun = 1

    If ReadyToRun = 0 Then
        Print "Teach Tower_Base and verify all paths before enabling."
    Else
        PartHeight = 6.0
        PickClearance = 80.0
        TowerClearance = 100.0
        TowerHeight = 0.0


        Power High
        Speed 100
        Accel 30, 30
        SpeedS 200
        AccelS 500
        CP Off
        Tool 1

        For PairID = 0 To 9

            ' Pick and place Block
            Pick_Infeed_Block(4 - PairID)
            Place_Tower()
            TowerHeight = TowerHeight + PartHeight

            ' Pick and place Token
            Pick_Infeed_Token(4 - PairID)
            Place_Tower()
            TowerHeight = TowerHeight + PartHeight

        Next PairID

        Print "Tower complete. Nominal height = ", TowerHeight
    EndIf
Fend


Function Pick_Infeed_Block(ByVal StackID As Integer)

    Go Infeed_Block +Z(25 + PickClearance)
    Move Infeed_Block +Z(25 + StackID * PartHeight)

    On 8
    Wait .5

    Move Infeed_Block +Z(25 + PickClearance)
    Go Infeed_Block +Z(30 + PickClearance)

Fend


Function Pick_Infeed_Token(ByVal StackID As Integer)

    Go Infeed_Token +Z(25 + PickClearance)
    Move Infeed_Token +Z(25 + StackID * PartHeight)

    On 8
    Wait .5

    Move Infeed_Token +Z(25 + PickClearance)
    Go Infeed_Token +Z(30 + PickClearance)

Fend


Function Place_Tower

    Go Tray_Token +Z(10 + TowerClearance)
    Move Tray_Token +Z(10 + TowerHeight)

    Off 8
    Wait .5

    Move Tray_Token +Z(10 + TowerClearance)

Fend