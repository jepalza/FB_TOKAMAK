
#include "blitz3d_sdk.bi"
#include "tokamak.bi"


' ejemplo encontrado en el foro de blitzbasic

function bbRnd(min as single, max as single) as single
	dim as single total=abs(min)+abs(max)
	return rnd(1)*total+min
end function

Const FPS=90

bbBeginBlitz3D()

bbGraphics3D 800,600,0,2
bbSetBuffer bbBackBuffer()

dim shared as long camera 
	camera = bbCreateCamera()
bbPositionEntity camera,0,0,-100

var ENTS=100
var GRAVITY =-9.8
var SPHEREMASS =1.0	 

TOKSIM_SetRigidBodiesCount ENTS
TOKSIM_SetGeometriesCount ENTS
TOKSIM_SetOverlappedPairsCount (ENTS*(ENTS-1))/2 

TOKSIM_CreateSimulator(0,0,0)




Sub UpdateFreeCamera()
	dim cam_speed as single = 1
	' Mouse x and y speed
	var mxs=bbMouseXSpeed()/2
	var mys=bbMouseYSpeed()/2
	
	' Mouse shake (total mouse movement)
	var mouse_shake=Abs(((mxs+mys)/2)/1000.0)

	' Destination camera angle x and y values
	dim as single dest_cam_yaw=dest_cam_yaw-mxs
	dim as single dest_cam_pitch=dest_cam_pitch+mys

	' Current camera angle x and y values
	dim as single cam_yaw  =bbEntityYaw(camera)+((dest_cam_yaw-cam_yaw)/5)
	dim as single cam_pitch=bbEntityPitch(camera)+((dest_cam_pitch-cam_pitch)/5)
	
	bbRotateEntity camera,cam_pitch,cam_yaw,0
	
	' Rest mouse position to centre of screen
	bbMoveMouse bbGraphicsWidth()/2,bbGraphicsHeight()/2
	
	' Camera move
	' Forward/backwards - destination camera move z values
	If bbKeyDown(KEY_UP)=BBTRUE Then end:bbMoveEntity camera,0,0,cam_speed
	If bbKeyDown(KEY_DOWN)=BBTRUE Then bbMoveEntity camera,0,0,-cam_speed

	' Strafe - destination camera move x values
	If bbKeyDown(KEY_RIGHT)=BBTRUE Then bbMoveEntity camera,cam_speed,0,0
	If bbKeyDown(KEY_LEFT)=BBTRUE Then bbMoveEntity camera,-cam_speed,0,0

	' Press A to speed up or Z to slow down
	If bbKeyDown(KEY_A)=BBTRUE Then cam_speed=cam_speed+0.2
	If bbKeyDown(KEY_Z)=BBTRUE Then cam_speed=cam_speed-0.2
End sub


randomize timer

' Visualise the gravi-sphere
var sphere=bbCreateSphere(32)
bbScaleMesh sphere,50,50,50
bbEntityAlpha sphere,0.3
bbEntityColor sphere,150,150,250

Dim Shared as integer obj_mesh(ENTS)
Dim Shared as long ptr obj_rb(ENTS)

For i as integer=1 To ENTS
 obj_mesh(i) = bbCreateSphere()
 obj_rb(i) = TOKRB_Create()
 TOKRB_AddSphere obj_rb(i),2.0
 TOKRB_SetLinearDamping obj_rb(i),0.001
 TOKRB_SetAngularDamping obj_rb(i),0.02
 TOKRB_SetMass obj_rb(i),SPHEREMASS 
 TOKRB_SetSphereInertiaTensor obj_rb(i),2.0,SPHEREMASS   
 TOKRB_SetPosition obj_rb(i),bbRnd(-5.0,5.0),bbRnd(-5.0,5.0),bbRnd(-5.0,5.0)
 bbEntityColor obj_mesh(i),bbRnd(100,230),bbRnd(100,230),bbRnd(100,230) 
Next

var Centerpivot = bbCreatePivot()

var light=bbCreateLight()
bbLightColor light,128,128,128 
bbPositionEntity light,255,255,-255
bbPointEntity light,Centerpivot

' control de cuadros
dim as long period=1000/FPS
dim as long times=(CInt(Timer * 1000) )-period
Dim Shared timestep As Single=1.5/FPS
dim as long elapsed
dim as long ticks
dim as single tween

' invertir gravedad
dim as integer switch=1

' MainLoop
While bbKeyHit(KEY_ESCAPE)=0
	do
		elapsed=(CInt(Timer * 1000))-times
	loop Until elapsed

	ticks=elapsed/period
	tween=(elapsed Mod period)/period

	For k as integer=1 To ticks
		times=times+period
		If k=ticks Then bbCaptureWorld

		TOKSIM_Advance(timestep,1)

		For i as integer=1 To ENTS
			 'Get the directionvector
			 var diffx =0.0-TOKRB_GetX (obj_rb(i))
			 var diffy =0.0-TOKRB_GetY (obj_rb(i))
			 var diffz =0.0-TOKRB_GetZ (obj_rb(i))
			 var Length =Sqr(diffx *diffx +diffy *diffy +diffz *diffz )	' distance from center

			 If Length =0 Then Length =0.001 ' To prevent divizion by zero
			
			 var normx =diffx /Length 	' Normalize the directionvector
			 var normy =diffy /Length 
			 var normz =diffz /Length 
			
			 'Prevent bodies to leave the sphere by moving them inside the sphere
			 'and then invert their velocityvector with a little damping(0.7) to make them bounce
			 If Length >50.0 Then
			  TOKRB_SetPosition obj_rb(i),-normx *49.9,-normy *49.9,-normz *49.9
			  TOKRB_SetVelocity obj_rb(i),-TOKRB_GetVelocityX (obj_rb(i))*0.7,-TOKRB_GetVelocityY (obj_rb(i))*0.7,-TOKRB_GetVelocityZ (obj_rb(i))*0.7
			 EndIf

			 'Apply gravital force
			 TOKRB_SetForce obj_rb(i),normx *GRAVITY *SPHEREMASS ,normy *GRAVITY *SPHEREMASS ,normz *GRAVITY *SPHEREMASS 
			
			 'Update visible meshes
			 bbPositionEntity obj_mesh(i),TOKRB_GetX(obj_rb(i)),TOKRB_GetY(obj_rb(i)),TOKRB_GetZ(obj_rb(i)) 
			 bbRotateEntity obj_mesh(i),TOKRB_GetPitch(obj_rb(i)),TOKRB_GetYaw(obj_rb(i)),TOKRB_GetRoll(obj_rb(i)),BBFALSE
		Next

		bbUpdateWorld
	Next

	' Press space to invert gravity
	If bbKeyHit(KEY_SPACE) Then 
	 Switch=1-Switch
	 If Switch=0 Then GRAVITY =-9.8
	 If Switch=1 Then GRAVITY =9.8
	EndIf

	bbRenderWorld tween
	bbText 0,10,"Press SPACE to invert gravity"
	bbFlip BBFALSE
	
	UpdateFreeCamera()
Wend

TOKSIM_DestroySimulator()


