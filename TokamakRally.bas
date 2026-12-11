
#include "blitz3d_sdk.bi"
#include "tokamak.bi"


declare sub UpdateFreeCamera()
declare Sub UpdateSpring(px As Single,py As Single,pz As Single,Wheel_RB As Long ptr ,Stiffness As Single,Damping As Single,SpringLength As Single)
declare Sub PlaceMesh(Mesh As Long ,RB as Long ptr)
declare Function DotProduct(x1 As Single,y1 As Single,z1 As Single,x2 As Single,y2 As Single,z2 As Single) As Single 
declare Sub CrossProduct(x1 As Single,y1 As Single,z1 As Single,x2 As Single,y2 As Single,z2 As Single)
declare Sub GetPointVel(RB As Long ptr,px As Single,py As Single,pz As Single)
declare Sub MakeTokCollider(mesh as Long)
declare Sub RemoveComponent(x1 As Single,y1 As Single,z1 As Single,x2 As Single,y2 As Single,z2 As Single)
declare Function GripFactor(Vel As Single) As Single 
declare Sub UpdateCamera(Camera As Long ,Target As Long ,Rate As Single)


function PeekInt(array as byte ptr, zona as long) as long
	return (array[zona+3] shl 24) or (array[zona+2] shl 16) or (array[zona+1] shl 8) or (array[zona])
end function

function PeekFloat(array as byte ptr, zona as long) as single
	dim as string dato
	dato=chr(array[zona])+chr(array[zona+1])+chr(array[zona+2])+chr(array[zona+3])
	return cvs(dato)
end function

Sub PokeFloat(array as byte ptr, zona as long, valor as single)
	dim as string dato=mks(valor)
	array[zona+3] = asc(mid(dato,4,1))
	array[zona+2] = asc(mid(dato,3,1))
	array[zona+1] = asc(mid(dato,2,1))
	array[zona+0] = asc(mid(dato,1,1))
end Sub

Sub PokeInt(array as byte ptr, zona as long, valor as long)
	array[zona+3] = (valor shr 24) and 255
	array[zona+2] = (valor shr 16) and 255
	array[zona+1] = (valor shr 8) and 255
	array[zona+0] = valor and 255
end Sub

Const FPS=90

Type vector
	as single x 
	as single y 
	as single z 
End Type
dim shared as vector CProd

Type csys
	as single cx ,cy ,cz 
	as single mx ,my 
	as Long sps
End Type

bbBeginBlitz3D()

'bbSetBlitz3DDebugMode(1)

bbGraphics3D(800,600,0,2)
bbSetBuffer(bbBackBuffer())


dim shared as Long camera 
	camera = bbCreateCamera()
bbPositionEntity camera,10,8,-5

bbWireframe BBFALSE

TOKSIM_CreateSimulator(0, -9.0, 0)
TOKSIM_SetMaterial(0, 0.0, 0.6)

' esto creo que es para recuperar info de la simulacion mediante PEEK
'dim as byte ptr ColBank=callocate(104*10*4)'=CreateBank(104*10)
dim as long ColBank(104*10)
TOKSIM_SetCInfoBank @ColBank(0)

TOKSIM_SetCollisionResponse -1,1,3 ' Impulse & Feedback 
TOKSIM_SetCollisionResponse -1,2,0 ' No Impulse Or Feedback 

' terreno
dim as Long tex  = bbLoadTexture("media/track.bmp")
dim as Long Terrain = bbLoadMesh("media/track.3ds")
bbScaleMesh Terrain,25.0,25.0,25.0 
bbRotateMesh Terrain,-90,90,0
bbEntityTexture terrain,tex
MakeTokCollider(Terrain)

randomize timer

Dim Shared Body_Mesh as Long
	Body_Mesh = bbLoadMesh("media/truck_body.b3d")
bbScaleMesh Body_Mesh,0.3,0.3,0.3
bbPositionMesh Body_Mesh,0.0,-2.1,0.0
bbRotateMesh Body_Mesh,0,180,0

Dim Shared Body_RB as Long ptr
	Body_RB = TOKRB_Create()
	TOKRB_AddBox Body_RB,2.0,1.0,3.0
	TOKRB_SetPosition Body_RB,0.0,5.0,0.0
	TOKRB_SetMass Body_RB,1.0
	TOKRB_SetBoxInertiaTensor Body_RB,2.0,1.0,3.0,1.0
	dim as any ptr ExtraWeight = TOKRB_Create()
	TOKRB_SetCollisionID ExtraWeight,2
	TOKRB_SetMass ExtraWeight,0.4
	TOKRB_SetSphereInertiaTensor ExtraWeight,0.5,0.4 
	TOKRB_SetPosition ExtraWeight,0.4,5.0,1.5
	dim as any ptr ConnJoint = TOKJOINT_Create(2,ExtraWeight,Body_RB)
	TOKJOINT_SetType ConnJoint,1
	TOKJOINT_SetPositionWorld ConnJoint,0,5.0,1.5,0,0,0
	TOKJOINT_Enable ConnJoint,BBTRUE

Dim Shared RR_Spr_RB as Long ptr
	RR_Spr_RB = TOKRB_Create()
	TOKRB_AddSphere RR_Spr_RB,1.0
	TOKRB_SetPosition RR_Spr_RB,1.2,3.0,-1.50
	TOKRB_SetMass RR_Spr_RB,1.0
	TOKRB_SetSphereInertiaTensor RR_Spr_RB,1.0,1.0
	TOKRB_SetCollisionID RR_Spr_RB,1 
	dim as long ptr RR_SprJoint = TOKJOINT_Create(2,RR_Spr_RB,Body_RB)
	TOKJOINT_SetType RR_SprJoint,4 ' Slidejoint
	TOKJOINT_SetPositionWorld RR_SprJoint,1.2,3.0,-1.50,0,0,0
	TOKJOINT_Enable RR_SprJoint,BBTRUE

Dim Shared RL_Spr_RB as Long ptr
	RL_Spr_RB = TOKRB_Create()
	TOKRB_AddSphere RL_Spr_RB,1.0
	TOKRB_SetPosition RL_Spr_RB,-1.2,3.0,-1.5
	TOKRB_SetMass RL_Spr_RB,1.0
	TOKRB_SetSphereInertiaTensor RL_Spr_RB,1.0,1.0
	TOKRB_SetCollisionID RL_Spr_RB,1 
	dim as long ptr RL_SprJoint = TOKJOINT_Create(2,RL_Spr_RB,Body_RB)
	TOKJOINT_SetType RL_SprJoint,4 ' Slidejoint
	TOKJOINT_SetPositionWorld RL_SprJoint,-1.2,3.0,-1.5,0,0,0 
	TOKJOINT_Enable RL_SprJoint,BBTRUE

Dim Shared FR_Spr_RB as Long ptr
	FR_Spr_RB = TOKRB_Create()
	TOKRB_AddSphere FR_Spr_RB,1.0
	TOKRB_SetPosition FR_Spr_RB,1.2,3.0,1.65
	TOKRB_SetMass FR_Spr_RB,1.0
	TOKRB_SetSphereInertiaTensor FR_Spr_RB,1.0,1.0
	TOKRB_SetCollisionID FR_Spr_RB,1 
	dim as long ptr FR_SprJoint = TOKJOINT_Create(2,FR_Spr_RB,Body_RB)
	TOKJOINT_SetType FR_SprJoint,4 ' Slidejoint
	TOKJOINT_SetPositionWorld FR_SprJoint,1.2,3.0,1.65,0,0,0 
	TOKJOINT_Enable FR_SprJoint,BBTRUE

Dim Shared FL_Spr_RB as Long ptr
	FL_Spr_RB = TOKRB_Create()
	TOKRB_AddSphere FL_Spr_RB,1.0
	TOKRB_SetPosition FL_Spr_RB,-1.2,3.0,1.65
	TOKRB_SetMass FL_Spr_RB,1.0
	TOKRB_SetSphereInertiaTensor FL_Spr_RB,1.0,1.0
	TOKRB_SetCollisionID FL_Spr_RB,1 
	dim as long ptr FL_SprJoint = TOKJOINT_Create(2,FL_Spr_RB,Body_RB)
	TOKJOINT_SetType FL_SprJoint,4 ' Slidejoint
	TOKJOINT_SetPositionWorld FL_SprJoint,-1.2,3.0,1.65,0,0,0 
	TOKJOINT_Enable FL_SprJoint,BBTRUE


dim as Long FR_Wheel=bbLoadMesh("media/truck_wheel.b3d")
	bbScaleMesh FR_Wheel,0.3,0.3,0.3
dim as Long FL_Wheel=bbLoadMesh("media/truck_wheel.b3d")
	bbScaleMesh FL_Wheel,0.3,0.3,0.3
dim as Long RR_Wheel=bbLoadMesh("media/truck_wheel.b3d")
	bbScaleMesh RR_Wheel,0.3,0.3,0.3
dim as Long RL_Wheel=bbLoadMesh("media/truck_wheel.b3d")
	bbScaleMesh RL_Wheel,0.3,0.3,0.3

dim as Long ptr CamPoint = TOKRB_Create()
	TOKRB_SetMass CamPoint,1.0
	TOKRB_SetSphereInertiaTensor FR_Spr_RB,1.0,1.0
	TOKRB_SetLinearDamping CamPoint,0.01

dim as Long Centerpivot   = bbCreatePivot()
dim as Long CamTargetPivot= bbCreatePivot()

Dim Shared speed As Single=0

Dim Shared as Single GripFactorVal 
	GripFactorVal = GripFactor(0.2)

dim as Long light=bbCreateLight()
	bbLightColor light,128,128,128 
	bbPositionEntity light,255,255,-255
	bbPointEntity light,Centerpivot



' geometria vehiculo
dim as single acc
dim as single vx,vy,vz
dim as single CarVelx,CarVely,CarVelz
dim as single CarVel,TurnFactor,MaxTurn
dim as single turn ' giro de ruedas
dim as single CurrTurn ' giro de ruedas
dim as single AngVelx,AngVely,AngVelz
dim as single velX,velY,velZ
dim as single AngVel
' control de colisiones de ruedas
dim as BBBOOL RRColl=BBFALSE
dim as BBBOOL RLColl=BBFALSE
dim as BBBOOL FRColl=BBFALSE
dim as BBBOOL FLColl=BBFALSE

dim as BBBOOL Slip


' control de cuadros
dim as long period=1000/FPS
dim as longint times=(CInt(Timer * 1000) )-period
Dim Shared timestep As Single=1.5/FPS
dim as long elapsed
dim as long ticks
dim as single tween


' MainLoop
While bbKeyHit(KEY_ESCAPE)=0
	do
		elapsed=(CInt(Timer * 1000))-times
	loop Until elapsed

	ticks=elapsed/period
	tween=(elapsed Mod period)/period

	For k as long=1 To ticks 'step .01
		times=times+period
		If k=ticks Then bbCaptureWorld()

		TOKSIM_Advance(timestep,1)

		bbUpdateWorld()

		' carroceria : en la subrutina podemos elevarla o bajarla ;-)
		PlaceMesh Body_Mesh,Body_RB

		' front right wheel
		bbPositionEntity FR_Wheel,TOKRB_GetX (FR_Spr_RB),TOKRB_GetY (FR_Spr_RB),TOKRB_GetZ (FR_Spr_RB)
		bbRotateEntity FR_Wheel,bbEntityPitch (Body_Mesh),bbEntityYaw (Body_Mesh),bbEntityRoll (Body_Mesh)
		bbTurnEntity FR_Wheel,0,Turn ,0 ' angulo de giro
		' front left wheel
		bbPositionEntity FL_Wheel,TOKRB_GetX (FL_Spr_RB),TOKRB_GetY (FL_Spr_RB),TOKRB_GetZ (FL_Spr_RB)
		bbRotateEntity FL_Wheel,bbEntityPitch (Body_Mesh),bbEntityYaw (Body_Mesh),bbEntityRoll (Body_Mesh)
		bbTurnEntity FL_Wheel,0,Turn ,0 ' angulo de giro
		' rear right wheel
		bbPositionEntity RR_Wheel,TOKRB_GetX (RR_Spr_RB),TOKRB_GetY (RR_Spr_RB),TOKRB_GetZ (RR_Spr_RB)
		bbRotateEntity RR_Wheel,bbEntityPitch (Body_Mesh),bbEntityYaw (Body_Mesh),bbEntityRoll (Body_Mesh)
		' rear left wheel
		bbPositionEntity RL_Wheel,TOKRB_GetX (RL_Spr_RB),TOKRB_GetY (RL_Spr_RB),TOKRB_GetZ (RL_Spr_RB)
		bbRotateEntity RL_Wheel,bbEntityPitch (Body_Mesh),bbEntityYaw (Body_Mesh),bbEntityRoll (Body_Mesh)

		bbPointEntity camera,Body_Mesh

		UpdateSpring  1.2,-0.5,-1.5,RR_Spr_RB,50,  15.0,1.1
		UpdateSpring -1.2,-0.5,-1.5,RL_Spr_RB,50,  15.0,1.1
		UpdateSpring  1.2,-0.5,1.65,FR_Spr_RB,50,  15.0,1.1
		UpdateSpring -1.2,-0.5,1.65,FL_Spr_RB,50,  15.0,1.1 

		RRColl=BBFALSE
		RLColl=BBFALSE
		FRColl=BBFALSE
		FLColl=BBFALSE
		'Check Colliders
		If TOKSIM_GetCollisionCount()>0 Then
			 For c as Long=0 To TOKSIM_GetCollisionCount()-1
				dim as long peeki=ColBank(26*c)
				If peeki=RR_Spr_RB Then RRColl=BBTRUE
				If peeki=RL_Spr_RB Then RLColl=BBTRUE
				If peeki=FR_Spr_RB Then FRColl=BBTRUE
				If peeki=FL_Spr_RB Then FLColl=BBTRUE
			 Next
		EndIf

		If bbKeyDown(KEY_UP) Then
			Acc =Acc +1.0
			If Acc >17 Then Acc =17
		ElseIf bbKeyDown(KEY_DOWN) Then
			Acc =Acc -1.0
			If Acc <6.0 Then Acc =-6.0
		Else
			Acc =Acc * 0.95
			If Acc >-0.01 And Acc <0.01 Then Acc =0.0
		EndIf

		bbTFormVector 0,0,1,Body_Mesh,0
		vx =bbTFormedX ()
		vy =bbTFormedY ()
		vz =bbTFormedZ ()

		 If RRColl=BBTRUE Then
			TOKRB_ApplyImpulse RR_Spr_RB,vx *acc *timestep ,vy *acc *timestep ,vz *acc *timestep 
		 EndIf
		 If RLColl=BBTRUE Then
			TOKRB_ApplyImpulse RL_Spr_RB,vx *acc *timestep ,vy *acc *timestep ,vz *acc *timestep 
		 EndIf

		CarVelx = TOKRB_GetVelocityX (Body_RB)
		CarVely = TOKRB_GetVelocityY (Body_RB)
		CarVelz = TOKRB_GetVelocityZ (Body_RB)
		bbTFormNormal 0,0,1,Body_Mesh,0
		CarVel =Abs(DotProduct (bbTFormedX (),bbTFormedY (),bbTFormedZ (),CarVelx ,CarVely ,CarVelz ))
		TurnFactor =1.0-((1.0/35.0)*CarVel )

		MaxTurn =27.0
		CurrTurn =MaxTurn * TurnFactor 
		If bbKeyDown(KEY_RIGHT) Then
			Turn =Turn -0.7
			If Turn <-MaxTurn *TurnFactor  Then Turn =-MaxTurn *TurnFactor 
		ElseIf bbKeyDown(KEY_LEFT) Then
			Turn =Turn +0.7
			If Turn >MaxTurn *TurnFactor  Then Turn =MaxTurn *TurnFactor 
		Else
			Turn=Turn*0.95
			If Turn >-0.1 And Turn <0.1 Then Turn =0.0
		EndIf

		AngVelx =TOKRB_GetAngularVelocityX (Body_RB)
		AngVely =TOKRB_GetAngularVelocityY (Body_RB)
		AngVelz =TOKRB_GetAngularVelocityZ (Body_RB)
		bbTFormNormal 0,1,0,Body_Mesh,0
		AngVel =Abs(DotProduct (bbTFormedX (),bbTFormedY (),bbTFormedZ (),AngVelx ,AngVely ,AngVelz ))

		If bbKeyHit(KEY_SPACE) Orelse ((AngVel >1.0) Andalso (CarVel >12.0)) Then
			Slip=BBTRUE
		EndIf

		If Slip=BBTRUE Then 
			GripFactorVal = GripFactor( 0.99)
		EndIf	
		If AngVel <0.7 And Slip=BBTRUE Then 
			GripFactorVal = GripFactor( 0.98)
			'Slip=BBFALSE
		EndIf	
		If AngVel <0.5 And Slip=BBTRUE Then 
			GripFactorVal = GripFactor( 0.97)
			'Slip=BBFALSE
		EndIf	
		If AngVel <0.3 And Slip=BBTRUE Then 
			GripFactorVal = GripFactor( 0.9)
			Slip=BBFALSE
		EndIf	

		If bbKeyHit(KEY_Q) Then
			Slip=BBTRUE
			TOKRB_ApplyTwist Body_RB,0,50,0
		EndIf
		
		'Friction
		'Find sideslip-speed for RightRearWheel
		Vx =TOKRB_GetVelocityX (RR_Spr_RB)
		Vy =TOKRB_GetVelocityY (RR_Spr_RB)
		Vz =TOKRB_GetVelocityZ (RR_Spr_RB)
		bbTFormVector Vx ,Vy ,Vz ,0,Body_Mesh
		bbTFormVector bbTFormedX()*GripFactorVal,bbTFormedY(),bbTFormedZ(),Body_Mesh,0
		If RRColl=BBTRUE Then
            TOKRB_SetVelocity RR_Spr_RB,bbTFormedX (),bbTFormedY (),bbTFormedZ ()
		EndIf

		'Find sideslip-speed for LeftRearWheel
		Vx =TOKRB_GetVelocityX (RL_Spr_RB)
		Vy =TOKRB_GetVelocityY (RL_Spr_RB)
		Vz =TOKRB_GetVelocityZ (RL_Spr_RB)
		bbTFormVector Vx ,Vy ,Vz ,0,Body_Mesh
		bbTFormVector bbTFormedX()*GripFactorVal,bbTFormedY(),bbTFormedZ(),Body_Mesh,0
		If RLColl=BBTRUE Then
			TOKRB_SetVelocity RL_Spr_RB,bbTFormedX(),bbTFormedY(),bbTFormedZ()
		EndIf
		
		'Find sideslip-speed for RightFrontWheel
		Vx =TOKRB_GetVelocityX (FR_Spr_RB)
		Vy =TOKRB_GetVelocityY (FR_Spr_RB)
		Vz =TOKRB_GetVelocityZ (FR_Spr_RB)
		bbTFormVector Vx ,Vy ,Vz ,0,FR_Wheel
		bbTFormVector bbTFormedX ()*GripFactorVal,bbTFormedY (),bbTFormedZ (),FR_Wheel,0
		If FRColl=BBTRUE Then
			TOKRB_SetVelocity FR_Spr_RB,bbTFormedX (),bbTFormedY (),bbTFormedZ ()
		EndIf
		
		'Find sideslip-speed for LeftFrontWheel
		Vx =TOKRB_GetVelocityX (FL_Spr_RB)
		Vy =TOKRB_GetVelocityY (FL_Spr_RB)
		Vz =TOKRB_GetVelocityZ (FL_Spr_RB)
		bbTFormVector Vx ,Vy ,Vz ,0,FL_Wheel
		bbTFormVector bbTFormedX ()*GripFactorVal,bbTFormedY (),bbTFormedZ (),FL_Wheel,0
		If FLColl=BBTRUE Then
			TOKRB_SetVelocity FL_Spr_RB,bbTFormedX (),bbTFormedY (),bbTFormedZ ()
		EndIf
		
		

		'Drag
		bbTFormNormal 0,0,-1,Body_Mesh,0
		dim as single dragConstant  = 1.1
		velX =TOKRB_GetVelocityX (Body_RB)
		velY =TOKRB_GetVelocityY (Body_RB)
		velZ =TOKRB_GetVelocityZ (Body_RB)

		Dim As Single dot =DotProduct (bbTFormedX (),bbTFormedY (),bbTFormedZ (),velX ,velY ,velZ )
		Dim As Single dragX =dot *bbTFormedX ()*-dragConstant 
		Dim As Single dragY =dot *bbTFormedY ()*-dragConstant 
		Dim As Single dragZ =dot *bbTFormedZ ()*-dragConstant 
		TOKRB_ApplyImpulse Body_RB,dragX *timestep ,dragY *timestep ,dragZ *timestep 

		'Camera
		bbPositionEntity camtargetpivot,bbEntityX (Body_Mesh),bbEntityY (Body_Mesh),bbEntityZ (Body_Mesh)
		bbRotateEntity camtargetpivot,bbEntityPitch (Body_Mesh),bbEntityYaw (Body_Mesh),bbEntityRoll (Body_Mesh)
		bbMoveEntity camtargetpivot,0,3,-7
		UpdateCamera Camera,camtargetpivot,0.02
	Next

	bbRenderWorld(tween)
	bbFlip(BBFALSE)
	
	'UpdateFreeCamera()
Wend

TOKSIM_DestroySimulator()
End





Sub UpdateSpring(px As Single,py As Single,pz As Single,Wheel_RB As Long ptr,Stiffness As Single,Damping As Single,SpringLength As Single)
	'Add spring force
	bbTFormPoint px ,py ,pz ,Body_Mesh,0
	Dim As Single wpx =bbTFormedX ()
	Dim As Single wpy =bbTFormedY ()
	Dim As Single wpz =bbTFormedZ ()

	Dim As Single diffX =wpx  - TOKRB_GetX (Wheel_RB)
	Dim As Single diffY =wpy  - TOKRB_GetY (Wheel_RB)
	Dim As Single diffZ =wpz  - TOKRB_GetZ (Wheel_RB)
	Dim As Single diffLen =Sqr(diffX *diffX +diffY *diffY +diffZ *diffZ )
	Dim As Single Displacement =diffLen -SpringLength 
	Dim As Single nx =diffx /diffLen 
	Dim As Single ny =diffy /diffLen 
	Dim As Single nz =diffz /diffLen 
	Dim As Single fx =nx *(Displacement *Stiffness )
	Dim As Single fy =ny *(Displacement *Stiffness )
	Dim As Single fz =nz *(Displacement *Stiffness )

	'Add damping force
	GetPointVel Body_RB,wpx ,wpy ,wpz 
	Dim As Single Vx =CProd.x -TOKRB_GetVelocityX (Wheel_RB)
	Dim As Single Vy =CProd.y -TOKRB_GetVelocityY (Wheel_RB)
	Dim As Single Vz =CProd.z -TOKRB_GetVelocityZ (Wheel_RB)

	Dim As Single speed =DotProduct (nx ,ny ,nz ,Vx ,Vy ,Vz )
	Dim As Single dampX =nx *speed *Damping 
	Dim As Single dampY =ny *speed *Damping 
	Dim As Single dampZ =nz *speed *Damping 

	fx =fx +dampX 
	fy =fy +dampY 
	fz =fz +dampZ 

	TOKRB_ApplyImpulse2 Body_RB,-fx *timestep ,-fy *timestep ,-fz *timestep ,wpx ,wpy ,wpz 
	TOKRB_ApplyImpulse Wheel_RB, fx *timestep , fy *timestep , fz *timestep 
End Sub

Sub PlaceMesh(Mesh As Long ,RB as Long ptr)
   bbPositionEntity Mesh,TOKRB_GetX (RB),TOKRB_GetY (RB)+0,TOKRB_GetZ (RB) ' -0.5 altura hasta las ruedas
   bbRotateEntity Mesh,TOKRB_GetPitch (RB),TOKRB_GetYaw (RB),TOKRB_GetRoll (RB),BBFALSE
End Sub

Function DotProduct(x1 As Single,y1 As Single,z1 As Single,x2 As Single,y2 As Single,z2 As Single) As Single 
	dim as single DProd =((x1 *x2 )+(y1 *y2 )+(z1 *z2 ))
	Return DProd 
End Function

Sub CrossProduct(x1 As Single,y1 As Single,z1 As Single,x2 As Single,y2 As Single,z2 As Single)
	CProd.x =(y1 *z2 )-(z1 *y2 )
	CProd.y =(z1 *x2 )-(x1 *z2 )
	CProd.z =(x1 *y2 )-(y1 *x2 )
End Sub

Sub GetPointVel(RB As Long ptr,px As Single,py As Single,pz As Single)
	dim as single vx =TOKRB_GetVelocityX (RB)
	dim as single vy =TOKRB_GetVelocityY (RB)
	dim as single vz =TOKRB_GetVelocityZ (RB)
	dim as single avx =TOKRB_GetAngularVelocityX (RB)
	dim as single avy =TOKRB_GetAngularVelocityY (RB)
	dim as single avz =TOKRB_GetAngularVelocityZ (RB)
	CrossProduct avx ,avy ,avz ,px -TOKRB_GetX (RB),py -TOKRB_GetY (RB),pz -TOKRB_GetZ (RB)
	CProd.x =CProd.x +vx 
	CProd.y =CProd.y +vy 
	CProd.z =CProd.z +vz 
End Sub

Sub MakeTokCollider(mesh as Long)
	dim as Long scount=bbCountSurfaces(mesh)
	dim as Long surface
	dim as Long ttltris,ttlvert
	For ind as Long=1 To scount
		surface=bbGetSurface(mesh,ind)
		ttltris=ttltris+bbCountTriangles(surface)
		ttlvert=ttlvert+bbCountVertices(surface)
	Next
	dim as byte ptr vertices =callocate(16*ttlvert) '=bbCreateBank(16*ttlvert)
	dim as byte ptr triangles=callocate(24*ttltris)'=bbCreateBank(24*ttltris)
	dim as Long offsetv=0
	dim as Long offsett=0
	dim as Long tric=0,cvt=0
	For ind as Long =1 To scount
		surface = bbGetSurface(mesh,ind)
		dim as Long ctr=bbCountTriangles(surface)
		tric=tric+cvt
		cvt=bbCountVertices(surface)
		'fill bank with vertices
		For v as Long=0 To cvt-1
			PokeFloat vertices,offsetv  ,bbVertexX(surface,v)
			PokeFloat vertices,offsetv+4,bbVertexY(surface,v)
			PokeFloat vertices,offsetv+8,bbVertexZ(surface,v)
			PokeFloat vertices,offsetv+12,0.0
			offsetv=offsetv+16
		Next
		'fill bank with triangles
		For v as Long=0 To ctr-1
			PokeInt triangles,offsett  ,tric+bbTriangleVertex(surface,v,0)
			PokeInt triangles,offsett+4,tric+bbTriangleVertex(surface,v,1)
			PokeInt triangles,offsett+8,tric+bbTriangleVertex(surface,v,2)
			PokeInt triangles,offsett+12,2	' Material ID
			PokeInt triangles,offsett+16,0
			PokeInt triangles,offsett+20,0
			offsett=offsett+24
		Next
	Next

' si queremos car los datos a ficheros
'OPEN "vertices.txt" for output as 1
'	print #1,ttlvert
'	for f as integer = 0 to (ttlvert-1)*16 step 4
'	print #1,PeekFloat(vertices,f)
'	next f
'close 1
'OPEN "triangles.txt" for output as 1
'	print #1,ttltris
'	for f as integer = 0 to (ttltris-1)*24 step 4
'	print #1,PeekInt(triangles,f)	
'	next f
'close 1

	'Hand over the terrain data to Tokamak
	TOKSIM_SetStaticMesh vertices,ttlvert,triangles,ttltris
End Sub

Sub RemoveComponent(x1 As Single,y1 As Single,z1 As Single,x2 As Single,y2 As Single,z2 As Single)
	Dim As Single tmpdot  = DotProduct (x1 ,y1 ,z1 ,x2 ,y2 ,z2 )
	CProd.x =x1 -x2 * tmpdot 
	CProd.y =y1 -y2 * tmpdot 
	CProd.z =z1 -z2 * tmpdot 
End Sub

' esta no se usa
Function GripFactor(Vel As Single) As Single 
	return vel ' revisar
	dim as single GripFactor_ 
	If Vel >=0.0 And Vel<3.0 Then
	 GripFactor_ =0.50
	EndIf
	If Vel >=3.0 And Vel<6.0 Then
	 GripFactor_ =0.95
	EndIf
	If Vel >=6.0 And Vel<10.0 Then
	 GripFactor_ =0.97
	EndIf
	If Vel >=10.0 And Vel<15.0 Then
	 GripFactor_ =0.98
	EndIf
	If Vel >=15.0 Then
	 GripFactor_ =0.99
	EndIf
	Return GripFactor_
End Function

Sub UpdateCamera(Camera As Long ,Target As Long ,Rate As Single)
	Dim As Single CamX =bbEntityX (Camera)
	Dim As Single CamY =bbEntityY (Camera)
	Dim As Single CamZ =bbEntityZ (Camera)
	
	Dim As Single DiffX =bbEntityX (Target)-CamX 
	Dim As Single DiffY =bbEntityY (Target)-CamY 
	Dim As Single DiffZ =bbEntityZ (Target)-CamZ 
	
	bbTranslateEntity Camera,DiffX *Rate ,DiffY *Rate ,DiffZ *Rate 
End Sub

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
	If bbKeyDown(KEY_UP)=BBTRUE Then bbMoveEntity camera,0,0,cam_speed
	If bbKeyDown(KEY_DOWN)=BBTRUE Then bbMoveEntity camera,0,0,-cam_speed

	' Strafe - destination camera move x values
	If bbKeyDown(KEY_RIGHT)=BBTRUE Then bbMoveEntity camera,cam_speed,0,0
	If bbKeyDown(KEY_LEFT)=BBTRUE Then bbMoveEntity camera,-cam_speed,0,0

	' Press A to speed up or Z to slow down
	If bbKeyDown(KEY_A)=BBTRUE Then cam_speed=cam_speed+0.2
	If bbKeyDown(KEY_Z)=BBTRUE Then cam_speed=cam_speed-0.2
End sub