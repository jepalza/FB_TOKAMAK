 ' TokamakDLL.h : Defines the entry point for the DLL application.

#inclib "Tokamakwrapper"

type neRigidBody As Any Ptr
type neGeometry As Any Ptr
type neSensor As Any Ptr
type neAnimatedBody As Any Ptr
type neJoint As Any Ptr
type neTriangle As Any Ptr 
type neVertices As Any Ptr
type CInfoBank As Any Ptr
type neBody As Any Ptr
type neBank As Any Ptr
type neByte As Any Ptr
type neCInfoBank As Any Ptr
type neCollisionInfo As Any Ptr

type neBool As Long

type neV3 As Single
type neM3 As Single

' *************
' * SIMULATOR *
' *************

Declare Sub TOKSIM_SetRigidBodiesCount StdCall Alias "TOKSIM_SetRigidBodiesCount"(ByVal Count As Long) 
Declare Sub TOKSIM_SetAnimatedBodiesCount StdCall Alias "TOKSIM_SetAnimatedBodiesCount"(ByVal Count As Long) 
Declare Sub TOKSIM_SetRigidParticleCount StdCall Alias "TOKSIM_SetRigidParticleCount"(ByVal Count As Long) 
Declare Sub TOKSIM_SetControllersCount StdCall Alias "TOKSIM_SetControllersCount"(ByVal Count As Long) 
Declare Sub TOKSIM_SetOverlappedPairsCount StdCall Alias "TOKSIM_SetOverlappedPairsCount"(ByVal Count As Long) 
Declare Sub TOKSIM_SetGeometriesCount StdCall Alias "TOKSIM_SetGeometriesCount"(ByVal Count As Long) 
Declare Sub TOKSIM_SetConstraintsCount StdCall Alias "TOKSIM_SetConstraintsCount"(ByVal Count As Long) 
Declare Sub TOKSIM_SetConstraintSetsCount StdCall Alias "TOKSIM_SetConstraintSetsCount"(ByVal Count As Long) 
Declare Sub TOKSIM_SetConstraintBufferSize StdCall Alias "TOKSIM_SetConstraintBufferSize"(ByVal Count As Long) 
Declare Sub TOKSIM_SetSensorsCount StdCall Alias "TOKSIM_SetSensorsCount"(ByVal Count As Long) 
Declare Sub TOKSIM_SetStaticMeshNodesStartCount StdCall Alias "TOKSIM_SetStaticMeshNodesStartCount"(ByVal Count As Long) 
Declare Sub TOKSIM_SetStaticMeshNodesGrowByCount StdCall Alias "TOKSIM_SetStaticMeshNodesGrowByCount"(ByVal Count As Long) 


Declare Function TOKSIM_CreateSimulator StdCall Alias "TOKSIM_CreateSimulator"(ByVal GravX As Single ,ByVal GravY As Single ,ByVal GravZ As Single) As Long 
Declare Sub TOKSIM_DestroySimulator StdCall Alias "TOKSIM_DestroySimulator"( ) 
Declare Sub TOKSIM_Advance StdCall Alias "TOKSIM_Advance"(ByVal Elapsedtime As Single ,ByVal SubSteps As Long) 
Declare Sub TOKSIM_Advance2 StdCall Alias "TOKSIM_Advance2"(ByVal Elapsedtime As Single ,ByVal minTimeStep As Single ,ByVal maxTimeStep As Single) 
Declare Function TOKSIM_GetPhysicsTime StdCall Alias "TOKSIM_GetPhysicsTime"( ) As Single 
Declare Sub TOKSIM_SetMaterial StdCall Alias "TOKSIM_SetMaterial"(ByVal Index As Long ,ByVal Friction As Single ,ByVal Restitution As Single) 
Declare Function TOKSIM_GetMaterialFriction StdCall Alias "TOKSIM_GetMaterialFriction"(ByVal Index As Long) As Single 
Declare Function TOKSIM_GetMaterialRestitution StdCall Alias "TOKSIM_GetMaterialRestitution"(ByVal Index As Long) As Single 
Declare Sub TOKSIM_SetGravity StdCall Alias "TOKSIM_SetGravity"(ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) 

Declare Function TOKSIM_GravityX StdCall Alias "TOKSIM_GravityX"( ) As Single 
Declare Function TOKSIM_GravityY StdCall Alias "TOKSIM_GravityY"( ) As Single 
Declare Function TOKSIM_GravityZ StdCall Alias "TOKSIM_GravityZ"( ) As Single 

Declare Sub TOKSIM_SetCInfoBank StdCall Alias "TOKSIM_SetCInfoBank"(ByVal CInfoBank As neCollisionInfo) 

Declare Sub TOKSIM_SetCollisionResponse StdCall Alias "TOKSIM_SetCollisionResponse"(ByVal CollisionID1 As Long ,ByVal CollisionID2 As Long ,ByVal Response As Long) 
Declare Function TOKSIM_GetCollisionCount StdCall Alias "TOKSIM_GetCollisionCount"( ) As Long 

' **************
' * RIGID BODY *
' **************
Declare Function TOKRB_Create StdCall Alias "TOKRB_Create"( ) As neRigidBody

Declare Sub TOKRB_Free StdCall Alias "TOKRB_Free"(ByVal RigidBody As neRigidBody) 

Declare Sub TOKRB_SetCollisionID StdCall Alias "TOKRB_SetCollisionID"(ByVal RigidBody As neRigidBody ,ByVal ColID As Long) 
Declare Function TOKRB_GetCollisionID StdCall Alias "TOKRB_GetCollisionID"(ByVal RigidBody As neRigidBody) As Long 

Declare Function TOKRB_AddBox StdCall Alias "TOKRB_AddBox"(ByVal RigidBody As neRigidBody ,ByVal Width_ As Single ,ByVal Height As Single ,ByVal Depth As Single) As neGeometry
Declare Function TOKRB_AddSphere StdCall Alias "TOKRB_AddSphere"(ByVal RigidBody As neRigidBody ,ByVal Diameter As Single) As neGeometry
Declare Function TOKRB_AddCylinder StdCall Alias "TOKRB_AddCylinder"(ByVal RigidBody As neRigidBody ,ByVal Diameter As Single ,ByVal Height As Single) As neGeometry
Declare Function TOKRB_AddConvex StdCall Alias "TOKRB_AddConvex"(ByVal RigidBody As neRigidBody ,ByVal Bank As neByte ,ByVal BankSize As Long) As neGeometry

Declare Function TOKRB_GetGeometryCount StdCall Alias "TOKRB_GetGeometryCount"(ByVal RigidBody As neRigidBody) As Long 
Declare Sub TOKRB_RemoveGeometry StdCall Alias "TOKRB_RemoveGeometry"(ByVal RigidBody As neRigidBody ,ByVal Geom As neGeometry) 
Declare Sub TOKRB_BeginIterateGeometry StdCall Alias "TOKRB_BeginIterateGeometry"(ByVal RigidBody As neRigidBody) 

Declare Function TOKRB_GetNextGeometry StdCall Alias "TOKRB_GetNextGeometry"(ByVal RigidBody As neRigidBody) As neGeometry

Declare Sub TOKRB_UpdateBoundingInfo StdCall Alias "TOKRB_UpdateBoundingInfo"(ByVal RigidBody As neRigidBody) 
Declare Sub TOKRB_UpdateInertiaTensor StdCall Alias "TOKRB_UpdateInertiaTensor"(ByVal RigidBody As neRigidBody) 
Declare Sub TOKRB_SetMass StdCall Alias "TOKRB_SetMass"(ByVal RigidBody As neRigidBody ,ByVal Mass As Single) 
Declare Sub TOKRB_SetBoxInertiaTensor StdCall Alias "TOKRB_SetBoxInertiaTensor"(ByVal RigidBody As neRigidBody ,ByVal Width_ As Single ,ByVal Height As Single ,ByVal Depth As Single ,ByVal Mass As Single) 
Declare Sub TOKRB_SetSphereInertiaTensor StdCall Alias "TOKRB_SetSphereInertiaTensor"(ByVal RigidBody As neRigidBody ,ByVal Diameter As Single ,ByVal Mass As Single) 
Declare Sub TOKRB_SetCylinderInertiaTensor StdCall Alias "TOKRB_SetCylinderInertiaTensor"(ByVal RigidBody As neRigidBody ,ByVal Diameter As Single ,ByVal Height As Single ,ByVal Mass As Single) 
Declare Sub TOKRB_SetPosition StdCall Alias "TOKRB_SetPosition"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) 

Declare Function TOKRB_GetX StdCall Alias "TOKRB_GetX"(ByVal RigidBody As neRigidBody) As Single 
Declare Function TOKRB_GetY StdCall Alias "TOKRB_GetY"(ByVal RigidBody As neRigidBody) As Single 
Declare Function TOKRB_GetZ StdCall Alias "TOKRB_GetZ"(ByVal RigidBody As neRigidBody) As Single 

Declare Sub TOKRB_SetRotation StdCall Alias "TOKRB_SetRotation"(ByVal RigidBody As neRigidBody ,ByVal Pitch As Single ,ByVal Yaw As Single ,ByVal Roll As Single) 

Declare Function TOKRB_GetPitch StdCall Alias "TOKRB_GetPitch"(ByVal RigidBody As neRigidBody) As Single 
Declare Function TOKRB_GetYaw   StdCall Alias "TOKRB_GetYaw"  (ByVal RigidBody As neRigidBody) As Single 
Declare Function TOKRB_GetRoll  StdCall Alias "TOKRB_GetRoll" (ByVal RigidBody As neRigidBody) As Single 

Declare Sub TOKRB_ApplyImpulse StdCall Alias "TOKRB_ApplyImpulse"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) 
Declare Sub TOKRB_ApplyImpulse2 StdCall Alias "TOKRB_ApplyImpulse2"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single ,ByVal XPos As Single ,ByVal YPos As Single ,ByVal ZPos As Single) 
Declare Sub TOKRB_ApplyTwist StdCall Alias "TOKRB_ApplyTwist"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) 

Declare Sub TOKRB_SetForce StdCall Alias "TOKRB_SetForce"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) 
Declare Sub TOKRB_SetForce2 StdCall Alias "TOKRB_SetForce2"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single ,ByVal XPos As Single ,ByVal YPos As Single ,ByVal ZPos As Single) 
Declare Sub TOKRB_SetTorque StdCall Alias "TOKRB_SetTorque"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) 
Declare Sub TOKRB_SetVelocity StdCall Alias "TOKRB_SetVelocity"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) 
Declare Sub TOKRB_SetAngularMomentum StdCall Alias "TOKRB_SetAngularMomentum"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) 

Declare Function TOKRB_GetVelocityX StdCall Alias "TOKRB_GetVelocityX"(ByVal RigidBody As neRigidBody) As Single 
Declare Function TOKRB_GetVelocityY StdCall Alias "TOKRB_GetVelocityY"(ByVal RigidBody As neRigidBody) As Single 
Declare Function TOKRB_GetVelocityZ StdCall Alias "TOKRB_GetVelocityZ"(ByVal RigidBody As neRigidBody) As Single 

Declare Function TOKRB_GetAngularMomentumX StdCall Alias "TOKRB_GetAngularMomentumX"(ByVal RigidBody As neRigidBody) As Single 
Declare Function TOKRB_GetAngularMomentumY StdCall Alias "TOKRB_GetAngularMomentumY"(ByVal RigidBody As neRigidBody) As Single 
Declare Function TOKRB_GetAngularMomentumZ StdCall Alias "TOKRB_GetAngularMomentumZ"(ByVal RigidBody As neRigidBody) As Single 

Declare Function TOKRB_GetAngularVelocityX StdCall Alias "TOKRB_GetAngularVelocityX"(ByVal RigidBody As neRigidBody) As Single 
Declare Function TOKRB_GetAngularVelocityY StdCall Alias "TOKRB_GetAngularVelocityY"(ByVal RigidBody As neRigidBody) As Single 
Declare Function TOKRB_GetAngularVelocityZ StdCall Alias "TOKRB_GetAngularVelocityZ"(ByVal RigidBody As neRigidBody) As Single 

Declare Function TOKRB_GetVelocityAtPointX StdCall Alias "TOKRB_GetVelocityAtPointX"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) As Single 
Declare Function TOKRB_GetVelocityAtPointY StdCall Alias "TOKRB_GetVelocityAtPointY"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) As Single 
Declare Function TOKRB_GetVelocityAtPointZ StdCall Alias "TOKRB_GetVelocityAtPointZ"(ByVal RigidBody As neRigidBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) As Single 


Declare Sub TOKRB_Active StdCall Alias "TOKRB_Active"(ByVal RigidBody As neRigidBody ,ByVal Active As Long) 
Declare Function TOKRB_IsActive StdCall Alias "TOKRB_IsActive"(ByVal RigidBody As neRigidBody) As Long 
Declare Sub TOKRB_SetAngularDamping StdCall Alias "TOKRB_SetAngularDamping"(ByVal RigidBody As neRigidBody ,ByVal Damping As Single) 

Declare Sub TOKRB_SetLinearDamping StdCall Alias "TOKRB_SetLinearDamping"(ByVal RigidBody As neRigidBody ,ByVal Damping As Single) 
Declare Function TOKRB_IsIdle StdCall Alias "TOKRB_IsIdle"(ByVal RigidBody As neRigidBody) As neBool 
Declare Sub TOKRB_CollideConnected StdCall Alias "TOKRB_CollideConnected"(ByVal RigidBody As neRigidBody ,ByVal Collide As Long) 
Declare Sub TOKRB_CollideDirectlyConnected StdCall Alias "TOKRB_CollideDirectlyConnected"(ByVal RigidBody As neRigidBody ,ByVal Collide As Long) 
Declare Sub TOKRB_SetSleepingParameter StdCall Alias "TOKRB_SetSleepingParameter"(ByVal RigidBody As neRigidBody ,ByVal sleepingParam As Single) 
Declare Sub TOKRB_SetUserData StdCall Alias "TOKRB_SetUserData"(ByVal RigidBody As neRigidBody ,ByVal UserData As Long) 
Declare Function TOKRB_GetUserData StdCall Alias "TOKRB_GetUserData"(ByVal RigidBody As neRigidBody) As Long 

Declare Function TOKRB_AddSensor StdCall Alias "TOKRB_AddSensor"(ByVal RigidBody As neRigidBody ,ByVal PosX As Single ,ByVal PosY As Single ,ByVal PosZ As Single ,ByVal DirX As Single ,ByVal DirY As Single ,ByVal DirZ As Single) As neSensor

Declare Sub TOKRB_RemoveSensor StdCall Alias "TOKRB_RemoveSensor"(ByVal RigidBody As neRigidBody ,ByVal Sensor As neSensor) 
Declare Sub TOKRB_BeginIterateSensor StdCall Alias "TOKRB_BeginIterateSensor"(ByVal RigidBody As neRigidBody) 

Declare Function TOKRB_GetNextSensor StdCall Alias "TOKRB_GetNextSensor"(ByVal RigidBody As neRigidBody) As neSensor

Declare Sub TOKRB_GravityEnable StdCall Alias "TOKRB_GravityEnable"(ByVal RigidBody As neRigidBody ,ByVal Enable As Long) 
Declare Function TOKRB_IsGravityEnabled StdCall Alias "TOKRB_IsGravityEnabled"(ByVal RigidBody As neRigidBody) As Long 


' *****************
' * ANIMATED BODY *
' *****************
Declare Function TOKAB_Create StdCall Alias "TOKAB_Create"( ) As neAnimatedBody
Declare Sub TOKAB_Free StdCall Alias "TOKAB_Free"(ByVal AnimatedBody As neAnimatedBody) 
Declare Sub TOKAB_SetCollisionID StdCall Alias "TOKAB_SetCollisionID"(ByVal AnimatedBody As neAnimatedBody ,ByVal ColID As Long) 
Declare Function TOKAB_GetCollisionID StdCall Alias "TOKAB_GetCollisionID"(ByVal AnimatedBody As neAnimatedBody) As Long 

Declare Function TOKAB_AddBox StdCall Alias "TOKAB_AddBox"(ByVal AnimatedBody As neAnimatedBody ,ByVal Width_ As Single ,ByVal Height As Single ,ByVal Depth As Single) As neGeometry
Declare Function TOKAB_AddSphere StdCall Alias "TOKAB_AddSphere"(ByVal AnimatedBody As neAnimatedBody ,ByVal Diameter As Single) As neGeometry
Declare Function TOKAB_AddCylinder StdCall Alias "TOKAB_AddCylinder"(ByVal AnimatedBody As neAnimatedBody ,ByVal Diameter As Single ,ByVal Height As Single) As neGeometry
Declare Function TOKAB_AddConvex StdCall Alias "TOKAB_AddConvex"(ByVal AnimatedBody As neAnimatedBody ,ByVal Bank As neByte ,ByVal BankSize As Long) As neGeometry

Declare Sub TOKAB_UpdateBoundingInfo StdCall Alias "TOKAB_UpdateBoundingInfo"(ByVal AnimatedBody As neAnimatedBody) 
Declare Sub TOKAB_CollideConnected StdCall Alias "TOKAB_CollideConnected"(ByVal AnimatedBody As neAnimatedBody ,ByVal Collide As Long) 
Declare Sub TOKAB_CollideDirectlyConnected StdCall Alias "TOKAB_CollideDirectlyConnected"(ByVal AnimatedBody As neAnimatedBody ,ByVal Collide As Long) 
Declare Sub TOKAB_SetPosition StdCall Alias "TOKAB_SetPosition"(ByVal AnimatedBody As neAnimatedBody ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single) 
Declare Sub TOKAB_SetRotation StdCall Alias "TOKAB_SetRotation"(ByVal AnimatedBody As neAnimatedBody ,ByVal Pitch As Single ,ByVal Yaw As Single ,ByVal Roll As Single) 

Declare Function TOKAB_GetX StdCall Alias "TOKAB_GetX"(ByVal AnimatedBody As neAnimatedBody) As Single 
Declare Function TOKAB_GetY StdCall Alias "TOKAB_GetY"(ByVal AnimatedBody As neAnimatedBody) As Single 
Declare Function TOKAB_GetZ StdCall Alias "TOKAB_GetZ"(ByVal AnimatedBody As neAnimatedBody) As Single 

Declare Function TOKAB_GetPitch StdCall Alias "TOKAB_GetPitch"(ByVal AnimatedBody As neAnimatedBody) As Single 
Declare Function TOKAB_GetYaw StdCall Alias "TOKAB_GetYaw"(ByVal AnimatedBody As neAnimatedBody) As Single 
Declare Function TOKAB_GetRoll StdCall Alias "TOKAB_GetRoll"(ByVal AnimatedBody As neAnimatedBody) As Single 

Declare Sub TOKAB_RemoveGeometry StdCall Alias "TOKAB_RemoveGeometry"(ByVal AnimatedBody As neAnimatedBody ,ByVal Geom As neGeometry) 
Declare Function TOKAB_GetGeometryCount StdCall Alias "TOKAB_GetGeometryCount"(ByVal AnimatedBody As neAnimatedBody) As Long 
Declare Sub TOKAB_BeginIterateGeometry StdCall Alias "TOKAB_BeginIterateGeometry"(ByVal AnimatedBody As neAnimatedBody) 
Declare Function TOKAB_GetNextGeometry StdCall Alias "TOKAB_GetNextGeometry"(ByVal AnimatedBody As neAnimatedBody) As neGeometry
Declare Sub TOKAB_SetUserData StdCall Alias "TOKAB_SetUserData"(ByVal AnimatedBody As neAnimatedBody ,ByVal UserData As Long) 
Declare Function TOKAB_GetUserData StdCall Alias "TOKAB_GetUserData"(ByVal AnimatedBody As neAnimatedBody) As Long 


' ************
' * GEOMETRY *
' ************
Declare Sub TOKGEOM_SetPositionAndRotation StdCall Alias "TOKGEOM_SetPositionAndRotation"(ByVal Geom As neGeometry ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single ,ByVal Pitch As Single ,ByVal Yaw As Single ,ByVal Roll As Single) 
Declare Sub TOKGEOM_SetMaterialIndex StdCall Alias "TOKGEOM_SetMaterialIndex"(ByVal Geom As neGeometry ,ByVal Index As Long) 
Declare Function TOKGEOM_GetMaterialIndex StdCall Alias "TOKGEOM_GetMaterialIndex"(ByVal Geom As neGeometry) As Long 
Declare Sub TOKGEOM_SetUserData StdCall Alias "TOKGEOM_SetUserData"(ByVal Geom As neGeometry ,ByVal UserData As Long) 
Declare Function TOKGEOM_GetUserData StdCall Alias "TOKGEOM_GetUserData"(ByVal Geom As neGeometry) As Long 


' **********
' * JOINTS *
' **********
' TOKJOINT_Create ConnectionType:
' 1 = RigidBody to World
' 2 = RigidBody to RigidBody
' 3 = RigidBody to AnimatedBody
Declare Function TOKJOINT_Create StdCall Alias "TOKJOINT_Create"(ByVal ConnectionType As Long ,ByVal BodyA As Any Ptr ,ByVal BodyB As Any Ptr) As neJoint

Declare Sub TOKJOINT_Free StdCall Alias "TOKJOINT_Free"(ByVal Joint As neJoint) 
Declare Sub TOKJOINT_SetType StdCall Alias "TOKJOINT_SetType"(ByVal Joint As neJoint ,ByVal JointType As Long) 
Declare Sub TOKJOINT_Enable StdCall Alias "TOKJOINT_Enable"(ByVal Joint As neJoint ,ByVal Enabled As Long) 
Declare Function TOKJOINT_IsEnabled StdCall Alias "TOKJOINT_IsEnabled"(ByVal Joint As neJoint) As Long 
Declare Sub TOKJOINT_SetPositionWorld  StdCall Alias "TOKJOINT_SetPositionWorld" (ByVal Joint As neJoint ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single ,ByVal Pitch As Single ,ByVal Yaw As Single ,ByVal Roll As Single) 
Declare Sub TOKJOINT_SetPositionFrameA StdCall Alias "TOKJOINT_SetPositionFrameA"(ByVal Joint As neJoint ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single ,ByVal Pitch As Single ,ByVal Yaw As Single ,ByVal Roll As Single) 
Declare Sub TOKJOINT_SetPositionFrameB StdCall Alias "TOKJOINT_SetPositionFrameB"(ByVal Joint As neJoint ,ByVal X As Single ,ByVal Y As Single ,ByVal Z As Single ,ByVal Pitch As Single ,ByVal Yaw As Single ,ByVal Roll As Single) 

Declare Function TOKJOINT_GetFrameAX StdCall Alias "TOKJOINT_GetFrameAX"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetFrameAY StdCall Alias "TOKJOINT_GetFrameAY"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetFrameAZ StdCall Alias "TOKJOINT_GetFrameAZ"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetFrameBX StdCall Alias "TOKJOINT_GetFrameBX"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetFrameBY StdCall Alias "TOKJOINT_GetFrameBY"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetFrameBZ StdCall Alias "TOKJOINT_GetFrameBZ"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetFrameAPitch StdCall Alias "TOKJOINT_GetFrameAPitch"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetFrameAYaw StdCall Alias "TOKJOINT_GetFrameAYaw"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetFrameARoll StdCall Alias "TOKJOINT_GetFrameARoll"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetFrameBPitch StdCall Alias "TOKJOINT_GetFrameBPitch"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetFrameBYaw StdCall Alias "TOKJOINT_GetFrameBYaw"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetFrameBRoll StdCall Alias "TOKJOINT_GetFrameBRoll"(ByVal Joint As neJoint) As Single 
Declare Sub TOKJOINT_SetJointLength StdCall Alias "TOKJOINT_SetJointLength"(ByVal Joint As neJoint ,ByVal Length As Single) 
Declare Function TOKJOINT_GetJointLength StdCall Alias "TOKJOINT_GetJointLength"(ByVal Joint As neJoint) As Single 
Declare Sub TOKJOINT_SetUpperLimit StdCall Alias "TOKJOINT_SetUpperLimit"(ByVal Joint As neJoint ,ByVal Limit As Single) 
Declare Sub TOKJOINT_SetLowerLimit StdCall Alias "TOKJOINT_SetLowerLimit"(ByVal Joint As neJoint ,ByVal Limit As Single) 
Declare Sub TOKJOINT_SetUpperLimit2 StdCall Alias "TOKJOINT_SetUpperLimit2"(ByVal Joint As neJoint ,ByVal Limit As Single) 
Declare Sub TOKJOINT_SetLowerLimit2 StdCall Alias "TOKJOINT_SetLowerLimit2"(ByVal Joint As neJoint ,ByVal Limit As Single) 
Declare Function TOKJOINT_GetUpperLimit StdCall Alias "TOKJOINT_GetUpperLimit"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetLowerLimit StdCall Alias "TOKJOINT_GetLowerLimit"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetUpperLimit2 StdCall Alias "TOKJOINT_GetUpperLimit2"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetLowerLimit2 StdCall Alias "TOKJOINT_GetLowerLimit2"(ByVal Joint As neJoint) As Single 
Declare Sub TOKJOINT_EnableLimit StdCall Alias "TOKJOINT_EnableLimit"(ByVal Joint As neJoint ,ByVal Enabled As Long) 
Declare Sub TOKJOINT_EnableLimit2 StdCall Alias "TOKJOINT_EnableLimit2"(ByVal Joint As neJoint ,ByVal Enabled As Long) 
Declare Function TOKJOINT_IsLimitEnabled StdCall Alias "TOKJOINT_IsLimitEnabled"(ByVal Joint As neJoint) As Long 
Declare Function TOKJOINT_IsLimit2Enabled StdCall Alias "TOKJOINT_IsLimit2Enabled"(ByVal Joint As neJoint) As Long 
Declare Sub TOKJOINT_SetEpsilon StdCall Alias "TOKJOINT_SetEpsilon"(ByVal Joint As neJoint ,ByVal Epsilon As Single) 
Declare Sub TOKJOINT_SetIterations StdCall Alias "TOKJOINT_SetIterations"(ByVal Joint As neJoint ,ByVal Iterations As Long) 
Declare Function TOKJOINT_GetEpsilon StdCall Alias "TOKJOINT_GetEpsilon"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_GetIterations StdCall Alias "TOKJOINT_GetIterations"(ByVal Joint As neJoint) As Long 
Declare Sub TOKJOINT_SetDampingFactor StdCall Alias "TOKJOINT_SetDampingFactor"(ByVal Joint As neJoint ,ByVal Damping As Single) 
Declare Function TOKJOINT_GetDampingFactor StdCall Alias "TOKJOINT_GetDampingFactor"(ByVal Joint As neJoint) As Single 
Declare Function TOKJOINT_IsMotorEnabled StdCall Alias "TOKJOINT_IsMotorEnabled"(ByVal Joint As neJoint) As Long 
Declare Sub TOKJOINT_EnableMotor StdCall Alias "TOKJOINT_EnableMotor"(ByVal Joint As neJoint ,ByVal Enabled As Long) 
Declare Sub TOKJOINT_SetMotorSpeed StdCall Alias "TOKJOINT_SetMotorSpeed"(ByVal Joint As neJoint ,ByVal DesiredForce As Single ,ByVal MaxForce As Single) 
Declare Function TOKJOINT_IsMotor2Enabled StdCall Alias "TOKJOINT_IsMotor2Enabled"(ByVal Joint As neJoint) As Long 
Declare Sub TOKJOINT_EnableMotor2 StdCall Alias "TOKJOINT_EnableMotor2"(ByVal Joint As neJoint ,ByVal Enabled As Long) 
Declare Sub TOKJOINT_SetMotor2Speed StdCall Alias "TOKJOINT_SetMotor2Speed"(ByVal Joint As neJoint ,ByVal DesiredForce As Single ,ByVal MaxForce As Single) 

' ***********
' * TERRAIN *
' ***********
Declare Sub TOKSIM_SetStaticMesh StdCall Alias "TOKSIM_SetStaticMesh"(ByVal Vertices As Any Ptr ,ByVal VertexCount As Long ,ByVal Triangles As Any Ptr ,ByVal TriangleCount As Long) 
Declare Sub TOKSIM_FreeStaticMesh StdCall Alias "TOKSIM_FreeStaticMesh"( ) 

' ************
' * PARTICLE *
' ************
Declare Function TOKRB_CreateParticle StdCall Alias "TOKRB_CreateParticle"( ) As neRigidBody

' **********
' * SENSOR *
' **********
Declare Sub TOKSENSOR_SetLineSensor StdCall Alias "TOKSENSOR_SetLineSensor"(ByVal Sensor As neSensor ,ByVal PosX As Single ,ByVal PosY As Single ,ByVal PosZ As Single ,ByVal DirX As Single ,ByVal DirY As Single ,ByVal DirZ As Single) 
Declare Function TOKSENSOR_GetLineVectorX StdCall Alias "TOKSENSOR_GetLineVectorX"(ByVal Sensor As neSensor) As Single 
Declare Function TOKSENSOR_GetLineVectorY StdCall Alias "TOKSENSOR_GetLineVectorY"(ByVal Sensor As neSensor) As Single 
Declare Function TOKSENSOR_GetLineVectorZ StdCall Alias "TOKSENSOR_GetLineVectorZ"(ByVal Sensor As neSensor) As Single 

Declare Function TOKSENSOR_GetLineUnitVectorX StdCall Alias "TOKSENSOR_GetLineUnitVectorX"(ByVal Sensor As neSensor) As Single 
Declare Function TOKSENSOR_GetLineUnitVectorY StdCall Alias "TOKSENSOR_GetLineUnitVectorY"(ByVal Sensor As neSensor) As Single 
Declare Function TOKSENSOR_GetLineUnitVectorZ StdCall Alias "TOKSENSOR_GetLineUnitVectorZ"(ByVal Sensor As neSensor) As Single 

Declare Function TOKSENSOR_GetLinePosX StdCall Alias "TOKSENSOR_GetLinePosX"(ByVal Sensor As neSensor) As Single 
Declare Function TOKSENSOR_GetLinePosY StdCall Alias "TOKSENSOR_GetLinePosY"(ByVal Sensor As neSensor) As Single 
Declare Function TOKSENSOR_GetLinePosZ StdCall Alias "TOKSENSOR_GetLinePosZ"(ByVal Sensor As neSensor) As Single 

Declare Sub TOKSENSOR_SetInfoBank StdCall Alias "TOKSENSOR_SetInfoBank"(ByVal Sensor As neSensor ,ByVal Bank As Long) 
Declare Sub TOKSENSOR_SetUserData StdCall Alias "TOKSENSOR_SetUserData"(ByVal Sensor As neSensor ,ByVal UserData As Long) 
Declare Function TOKSENSOR_GetUserData StdCall Alias "TOKSENSOR_GetUserData"(ByVal Sensor As neSensor) As Long 

Declare Function TOKSENSOR_GetDetectDepth StdCall Alias "TOKSENSOR_GetDetectDepth"(ByVal Sensor As neSensor) As Single 

Declare Function TOKSENSOR_GetDetectNormalX StdCall Alias "TOKSENSOR_GetDetectNormalX"(ByVal Sensor As neSensor) As Single 
Declare Function TOKSENSOR_GetDetectNormalY StdCall Alias "TOKSENSOR_GetDetectNormalY"(ByVal Sensor As neSensor) As Single 
Declare Function TOKSENSOR_GetDetectNormalZ StdCall Alias "TOKSENSOR_GetDetectNormalZ"(ByVal Sensor As neSensor) As Single 

Declare Function TOKSENSOR_GetDetectContactPointX StdCall Alias "TOKSENSOR_GetDetectContactPointX"(ByVal Sensor As neSensor) As Single 
Declare Function TOKSENSOR_GetDetectContactPointY StdCall Alias "TOKSENSOR_GetDetectContactPointY"(ByVal Sensor As neSensor) As Single 
Declare Function TOKSENSOR_GetDetectContactPointZ StdCall Alias "TOKSENSOR_GetDetectContactPointZ"(ByVal Sensor As neSensor) As Single 

Declare Function TOKSENSOR_GetDetectRigidBody StdCall Alias "TOKSENSOR_GetDetectRigidBody"(ByVal Sensor As neSensor) As neRigidBody
Declare Function TOKSENSOR_GetDetectAnimatedBody StdCall Alias "TOKSENSOR_GetDetectAnimatedBody"(ByVal Sensor As neSensor) As neAnimatedBody
Declare Function TOKSENSOR_GetDetectMaterial StdCall Alias "TOKSENSOR_GetDetectMaterial"(ByVal Sensor As neSensor) As Long 


' ********************
' * Helper functions *
' ********************
Declare Function Mat3ToEulerZXY StdCall Alias "Mat3ToEulerZXY"(ByVal Matrix As neM3) As neV3 
Declare Function EulerToMat3 StdCall Alias "EulerToMat3"(ByVal Pitch As Single ,ByVal Yaw As Single ,ByVal Roll As Single) As neM3 
Declare Sub AddSensorToBuffer StdCall Alias "AddSensorToBuffer"(ByVal Sensor As neSensor) 
Declare Sub AddSensorDataToBuffer StdCall Alias "AddSensorDataToBuffer"(ByVal Sensor As neSensor) 
Declare Sub RemoveSensorFromBuffer StdCall Alias "RemoveSensorFromBuffer"(ByVal Sensor As neSensor) 
