
#include "blitz3d_sdk.bi"
#include "tokamak.bi"


' esto es para freebasic
bbBeginBlitz3D()
'bbSetBlitz3DDebugMode(0)

' =========================================================================
' EJEMPLO DE SUELO FIJO CON TOKAMAK EN BLITZ3D
' =========================================================================

bbGraphics3D 800, 600, 0, 2
bbSetBuffer bbBackBuffer()

' 1. Crear Cámara y Luz
Dim as Long camera = bbCreateCamera()
bbPositionEntity camera, 0, 15, -30
bbRotateEntity camera, 20, 0, 0

Dim as Long light = bbCreateLight()
bbRotateEntity light, 45, 45, 0

' 2. Inicializar el simulador de Tokamak
' TOK_Create(gravedad_y, max_objetos) -> Ajusta según tus necesidades
'TOK_Create(0, -9.81, 0, 100) 
TOKSIM_CreateSimulator(0,-9.8,0)
TOKSIM_SetMaterial 0,0.0,0.6 

' =========================================================================
' 3. CREAR EL SUELO FIJO (Cuerpo Animado / Estático)
' =========================================================================
' Dimensiones físicas del suelo
Dim floor_w As Single = 40.0
Dim floor_h As Single = 2.0
Dim floor_d As Single = 40.0

' Crear el cuerpo estático en Tokamak
Dim as long floor_ab = TOKAB_Create()
TOKAB_AddBox(floor_ab, floor_w, floor_h, floor_d)
TOKAB_SetPosition(floor_ab, 0, -1.0, 0) ' Lo bajamos un poco en el eje Y

' Crear la malla visual en Blitz3D que coincida con el tamaño físico
' Nota: CreateCube() mide 2x2x2 por defecto, ScaleEntity escala por radio (multiplica)
Dim as Long floor_mesh = bbCreateCube()
bbScaleEntity floor_mesh, floor_w / 2.0, floor_h / 2.0, floor_d / 2.0
bbPositionEntity floor_mesh, 0, -1.0, 0
bbEntityColor floor_mesh, 100, 150, 100 ' Color verde para identificarlo

' =========================================================================
' 4. CREAR UN OBJETO DINÁMICO (Para probar que el suelo funciona)
' =========================================================================
Dim as long box_rb = TOKRB_Create()
TOKRB_AddBox(box_rb, 6.0, 6.0, 6.0)
TOKRB_SetPosition(box_rb, 0, 20, 0) ' Lo posicionamos alto para que caiga
TOKRB_SetMass(box_rb, 0.1) ' la masa es MUY importante, si no coincide con las medidas del cubo, falla

Dim as Long box_mesh = bbCreateCube() ' Malla de 2x2x2 por defecto 
bbScaleEntity (box_mesh,3,3,3) ' escalamos para que coincida con los 6x6x6 de la fisica
bbEntityColor box_mesh, 200, 50, 50 ' Color rojo

' =========================================================================
' 5. BUCLE PRINCIPAL
' =========================================================================
While bbKeyHit(1)=0

    ' Actualizar el motor de física Tokamak (Paso de tiempo fijo)
    TOKSIM_Advance(1.0 / 60.0, 1)
    
    ' Sincronizar la malla visual del cubo con su posición física de Tokamak
    bbPositionEntity box_mesh, TOKRB_GetX(box_rb), TOKRB_GetY(box_rb), TOKRB_GetZ(box_rb)
    bbRotateEntity   box_mesh, TOKRB_GetPitch(box_rb), TOKRB_GetYaw(box_rb), TOKRB_GetRoll(box_rb)

    ' Renderizar la escena
    bbUpdateWorld
    bbRenderWorld
    
    bbText 10, 10, "Suelo fijo creado con TOKAB_AddBox."
    bbText 10, 25, "Presiona ESC para salir."
    
    bbFlip
Wend

' Limpiar Tokamak de la memoria al cerrar
TOKSIM_DestroySimulator()

