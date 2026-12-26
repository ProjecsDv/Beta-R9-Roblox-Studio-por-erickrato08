-- r9 character rig | copyright (c) 2026 | mit license

local origin = CFrame.new(0, 5, 0)

local skin = Color3.fromRGB(245, 205, 48)
local torso = Color3.fromRGB(13, 105, 172)
local legs = Color3.fromRGB(164, 189, 71)

local parts_cfg = {
	{ "HumanoidRootPart", Vector3.new(2, 2, 1), Vector3.zero, nil, false, 1 },
	{ "LowerTorso", Vector3.new(2, 0.4, 1), Vector3.new(0, -0.8, 0), torso, true },
	{ "UpperTorso", Vector3.new(2, 1.6, 1), Vector3.new(0, 0.2, 0), torso, true },
	{ "Head", Vector3.new(1.2, 1.2, 1.2), Vector3.new(0, 1.6, 0), skin, true },
	{ "LeftUpperArm", Vector3.new(1, 2, 1), Vector3.new(-1.5, 0, 0), skin },
	{ "RightUpperArm", Vector3.new(1, 2, 1), Vector3.new(1.5, 0, 0), skin },
	{ "LeftUpperLeg", Vector3.new(1, 1, 1), Vector3.new(-0.5, -1.5, 0), legs },
	{ "LeftLowerLeg", Vector3.new(1, 1, 1), Vector3.new(-0.5, -2.5, 0), legs },
	{ "RightUpperLeg", Vector3.new(1, 1, 1), Vector3.new(0.5, -1.5, 0), legs },
	{ "RightLowerLeg", Vector3.new(1, 1, 1), Vector3.new(0.5, -2.5, 0), legs },
}

local joints_cfg = {
	{ "Root", "HumanoidRootPart", "LowerTorso", Vector3.new(0, -1, 0), Vector3.new(0, -0.2, 0) },
	{ "Waist", "LowerTorso", "UpperTorso", Vector3.new(0, 0.2, 0), Vector3.new(0, -0.8, 0), 30, 25 },
	{ "Neck", "UpperTorso", "Head", Vector3.new(0, 0.8, 0), Vector3.new(0, -0.6, 0), 40, 35 },
	{ "LeftShoulder", "UpperTorso", "LeftUpperArm", Vector3.new(-1.5, 0.6, 0), Vector3.new(0, 0.6, 0), 85, 45 },
	{ "RightShoulder", "UpperTorso", "RightUpperArm", Vector3.new(1.5, 0.6, 0), Vector3.new(0, 0.6, 0), 85, 45 },
	{ "LeftHip", "LowerTorso", "LeftUpperLeg", Vector3.new(-0.5, -0.2, 0), Vector3.new(0, 0.5, 0), 65, 30 },
	{ "LeftKnee", "LeftUpperLeg", "LeftLowerLeg", Vector3.new(0, -0.5, 0), Vector3.new(0, 0.5, 0), 45, 5 },
	{ "RightHip", "LowerTorso", "RightUpperLeg", Vector3.new(0.5, -0.2, 0), Vector3.new(0, 0.5, 0), 65, 30 },
	{ "RightKnee", "RightUpperLeg", "RightLowerLeg", Vector3.new(0, -0.5, 0), Vector3.new(0, 0.5, 0), 45, 5 },
}

local atts_cfg = {
	Head = { HatAttachment = Vector3.new(0, 0.6, 0), HairAttachment = Vector3.new(0, 0.6, 0), FaceFrontAttachment = Vector3.new(0, 0, -0.6) },
	UpperTorso = { NeckAttachment = Vector3.new(0, 0.8, 0), BodyFrontAttachment = Vector3.new(0, 0, -0.5), BodyBackAttachment = Vector3.new(0, 0, 0.5), LeftCollarAttachment = Vector3.new(-1, 0.8, 0), RightCollarAttachment = Vector3.new(1, 0.8, 0) },
	LowerTorso = { WaistCenterAttachment = Vector3.zero },
	RightUpperArm = { RightGripAttachment = Vector3.new(0, -1, 0) },
	LeftUpperArm = { LeftGripAttachment = Vector3.new(0, -1, 0) },
}

local model = Instance.new("Model")
model.Name = "StarterCharacter"

local parts = {}

for _, v in parts_cfg do
	local p = Instance.new("Part")
	p.Name = v[1]
	p.Size = v[2]
	p.CFrame = origin * CFrame.new(v[3])
	p.Color = v[4] or Color3.fromRGB(163, 162, 165)
	p.CanCollide = v[5] == true
	p.Transparency = v[6] or 0
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Parent = model
	parts[v[1]] = p
end

local mesh = Instance.new("SpecialMesh")
mesh.MeshType = Enum.MeshType.Head
mesh.Scale = Vector3.one * 1.25
mesh.Parent = parts.Head

local face = Instance.new("Decal")
face.Name = "face"
face.Texture = "rbxasset://textures/face.png"
face.Parent = parts.Head

for _, v in joints_cfg do
	local p0, p1 = parts[v[2]], parts[v[3]]
	local m = Instance.new("Motor6D")
	m.Name = v[1]
	m.Part0 = p0
	m.Part1 = p1
	m.C0 = CFrame.new(v[4])
	m.C1 = CFrame.new(v[5])
	m.Parent = p1

	if v[6] then
		local a0 = Instance.new("Attachment")
		a0.Name = v[1] .. "a0"
		a0.Position = v[4]
		a0.Parent = p0

		local a1 = Instance.new("Attachment")
		a1.Name = v[1] .. "a1"
		a1.Position = v[5]
		a1.Parent = p1

		local s = Instance.new("BallSocketConstraint")
		s.Name = v[1] .. "socket"
		s.Attachment0 = a0
		s.Attachment1 = a1
		s.LimitsEnabled = true
		s.TwistLimitsEnabled = true
		s.UpperAngle = v[6]
		s.TwistLowerAngle = -v[7]
		s.TwistUpperAngle = v[7]
		s.Enabled = false
		s.Parent = p1
	end
end

for k, list in atts_cfg do
	for name, pos in list do
		local a = Instance.new("Attachment")
		a.Name = name
		a.Position = pos
		a.Parent = parts[k]
	end
end

local hum = Instance.new("Humanoid")
hum.RigType = Enum.HumanoidRigType.R15
hum.HipHeight = 2
hum.BreakJointsOnDeath = false
hum.Parent = model

local core = Instance.new("Script")
core.Name = "core"
core.Source = [[
local players = game:GetService("Players")

local char = script.Parent
local hum = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")
local r_arm = char:WaitForChild("RightUpperArm")
local r_shoulder = char:WaitForChild("RightShoulder")
local base_c0 = r_shoulder.C0

local motors, sockets, limbs = {}, {}, {}

local function scan()
	table.clear(motors)
	table.clear(sockets)
	table.clear(limbs)
	for _, v in char:GetDescendants() do
		if v:IsA("Motor6D") and v.Name ~= "Root" then
			table.insert(motors, v)
		elseif v:IsA("BallSocketConstraint") then
			table.insert(sockets, v)
		elseif v:IsA("BasePart") and v ~= hrp and v.Name ~= "UpperTorso" and v.Name ~= "LowerTorso" and v.Name ~= "Head" then
			table.insert(limbs, v)
		end
	end
end

local function swap(old, new)
	if not old or not new or not new:IsA("MeshPart") then return end
	local clone = new:Clone()
	clone.Name = old.Name
	clone.CFrame = old.CFrame
	clone.CanCollide = old.CanCollide
	clone.Anchored = false
	clone.Massless = old.Name ~= "UpperTorso" and old.Name ~= "LowerTorso" and old.Name ~= "Head"

	for _, v in old:GetChildren() do
		if v:IsA("Motor6D") or v:IsA("BallSocketConstraint") then
			v.Part1 = clone
			v.Parent = clone
		elseif v:IsA("Attachment") and (v.Name:find("a0") or v.Name:find("a1") or not clone:FindFirstChild(v.Name)) then
			v.Parent = clone
		end
	end

	for _, v in char:GetDescendants() do
		if v:IsA("Motor6D") and v.Part0 == old then
			v.Part0 = clone
		elseif v:IsA("BallSocketConstraint") and v.Attachment0 and v.Attachment0.Parent == old then
			v.Attachment0.Parent = clone
		end
	end

	clone.Parent = char
	old:Destroy()
end

task.spawn(function()
	local plr = players:GetPlayerFromCharacter(char)
	if not plr or plr.UserId <= 0 then return end

	local ok, desc = pcall(players.GetHumanoidDescriptionFromUserId, players, plr.UserId)
	if not ok or not desc then return end

	local ok15, rig15 = pcall(players.CreateHumanoidModelFromDescription, players, desc, Enum.HumanoidRigType.R15)
	if ok15 and rig15 then
		for _, name in { "Head", "UpperTorso", "LowerTorso", "LeftUpperLeg", "LeftLowerLeg", "RightUpperLeg", "RightLowerLeg" } do
			swap(char:FindFirstChild(name), rig15:FindFirstChild(name))
		end

		if desc.LeftArm > 0 or desc.RightArm > 0 then
			local ok6, rig6 = pcall(players.CreateHumanoidModelFromDescription, players, desc, Enum.HumanoidRigType.R6)
			if ok6 and rig6 then
				for _, m in rig6:GetChildren() do
					if m:IsA("CharacterMesh") and (m.BodyPart == Enum.BodyPart.LeftArm or m.BodyPart == Enum.BodyPart.RightArm) then
						m.Parent = char
					end
				end
				rig6:Destroy()
			end
		end

		for _, v in rig15:GetChildren() do
			if v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") then
				v.Parent = char
			end
		end
		rig15:Destroy()
	end

	local map = {
		Head = desc.HeadColor, UpperTorso = desc.TorsoColor, LowerTorso = desc.TorsoColor,
		LeftUpperArm = desc.LeftArmColor, RightUpperArm = desc.RightArmColor,
		LeftUpperLeg = desc.LeftLegColor, LeftLowerLeg = desc.LeftLegColor,
		RightUpperLeg = desc.RightLegColor, RightLowerLeg = desc.RightLegColor,
	}
	for k, c in map do
		local p = char:FindFirstChild(k)
		if p then p.Color = c end
	end

	scan()
end)

scan()

char.ChildAdded:Connect(function(v)
	if not v:IsA("Tool") then return end
	local h = v:FindFirstChild("Handle")
	if not h then return end
	if not r_arm:FindFirstChild("RightGrip") then
		local g = Instance.new("Weld")
		g.Name = "RightGrip"
		g.Part0 = r_arm
		g.Part1 = h
		g.C0 = CFrame.new(0, -1, 0) * CFrame.Angles(-math.pi / 2, 0, 0)
		g.C1 = v.Grip
		g.Parent = r_arm
	end
	r_shoulder.C0 = base_c0 * CFrame.Angles(math.pi / 2, 0, 0)
end)

char.ChildRemoved:Connect(function(v)
	if v:IsA("Tool") and not char:FindFirstChildWhichIsA("Tool") then
		r_shoulder.C0 = base_c0
	end
end)

hum.Died:Once(function()
	for _, m in motors do m.Enabled = false end
	for _, s in sockets do s.Enabled = true end
	for _, p in limbs do p.CanCollide = true end
	hrp.CanCollide = false
	hrp.Anchored = true
	char.LowerTorso:ApplyImpulse(hrp.CFrame.LookVector * -25 + Vector3.new(0, 15, 0))
end)
]]
core.Parent = model

local tilt = Instance.new("LocalScript")
tilt.Name = "tilt"
tilt.Source = [[
local run = game:GetService("RunService")
local uis = game:GetService("UserInputService")

local char = script.Parent
local cam = workspace.CurrentCamera
local waist = char:WaitForChild("UpperTorso"):WaitForChild("Waist")
local neck = char:WaitForChild("Head"):WaitForChild("Neck")

local w0, n0, cur = waist.C0, neck.C0, 0

run.RenderStepped:Connect(function(dt)
	local locked = uis.MouseBehavior == Enum.MouseBehavior.LockCenter
	local target = locked and math.clamp(cam.CFrame.LookVector.Y, -0.75, 0.75) or 0
	cur += (target - cur) * math.min(dt * 12, 1)
	waist.C0 = w0 * CFrame.Angles(cur * 0.55, 0, 0)
	neck.C0 = n0 * CFrame.Angles(cur * 0.45, 0, 0)
end)
]]
tilt.Parent = model

local animate = Instance.new("LocalScript")
animate.Name = "Animate"
animate.Source = [[
local char = script.Parent
local hum = char:WaitForChild("Humanoid")
local animator = hum:WaitForChild("Animator")

local ids = {
	idle = "rbxassetid://507766388",
	walk = "rbxassetid://507777826",
	run = "rbxassetid://507767714",
	jump = "rbxassetid://507765000",
	fall = "rbxassetid://507767968",
	climb = "rbxassetid://507765644",
	sit = "rbxassetid://2506281703",
}

local tracks, cur = {}, nil

for name, id in ids do
	local a = Instance.new("Animation")
	a.AnimationId = id
	tracks[name] = animator:LoadAnimation(a)
	tracks[name].Priority = name == "idle" and Enum.AnimationPriority.Idle or Enum.AnimationPriority.Movement
end

local function play(name, spd)
	local t = tracks[name]
	if not t then return end
	if cur ~= t then
		if cur then cur:Stop(0.15) end
		cur = t
		t:Play(0.15)
	end
	if spd then t:AdjustSpeed(spd) end
end

hum.Running:Connect(function(spd)
	if spd > 12 then
		play("run", spd / 16)
	elseif spd > 0.5 then
		play("walk", spd / 10)
	else
		play("idle", 1)
	end
end)

hum.Jumping:Connect(function() play("jump", 1) end)
hum.FreeFalling:Connect(function() play("fall", 1) end)
hum.Climbing:Connect(function(spd) play("climb", spd / 5) end)
hum.Seated:Connect(function(on) if on then play("sit", 1) end end)

play("idle", 1)
]]
animate.Parent = model

model.PrimaryPart = parts.HumanoidRootPart
model.Parent = workspace
