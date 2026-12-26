-- r9 character rig | copyright (c) 2026 | mit license
-- Rode na barra de comandos do Studio (modo de edição).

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
	{ "LeftLowerLeg", Vector3.new(1, 0.7, 1), Vector3.new(-0.5, -2.35, 0), legs },
	{ "LeftFoot", Vector3.new(1, 0.3, 1), Vector3.new(-0.5, -2.85, 0), legs },
	{ "RightUpperLeg", Vector3.new(1, 1, 1), Vector3.new(0.5, -1.5, 0), legs },
	{ "RightLowerLeg", Vector3.new(1, 0.7, 1), Vector3.new(0.5, -2.35, 0), legs },
	{ "RightFoot", Vector3.new(1, 0.3, 1), Vector3.new(0.5, -2.85, 0), legs },
}

local joints_cfg = {
	{ "Root", "HumanoidRootPart", "LowerTorso", Vector3.new(0, -1, 0), Vector3.new(0, -0.2, 0) },
	{ "Waist", "LowerTorso", "UpperTorso", Vector3.new(0, 0.2, 0), Vector3.new(0, -0.8, 0), 30, 25 },
	{ "Neck", "UpperTorso", "Head", Vector3.new(0, 0.8, 0), Vector3.new(0, -0.6, 0), 40, 35 },
	{ "LeftShoulder", "UpperTorso", "LeftUpperArm", Vector3.new(-1.5, 0.6, 0), Vector3.new(0, 0.6, 0), 85, 45 },
	{ "RightShoulder", "UpperTorso", "RightUpperArm", Vector3.new(1.5, 0.6, 0), Vector3.new(0, 0.6, 0), 85, 45 },
	{ "LeftHip", "LowerTorso", "LeftUpperLeg", Vector3.new(-0.5, -0.2, 0), Vector3.new(0, 0.5, 0), 65, 30 },
	{ "LeftKnee", "LeftUpperLeg", "LeftLowerLeg", Vector3.new(0, -0.5, 0), Vector3.new(0, 0.35, 0), 45, 5 },
	{ "LeftAnkle", "LeftLowerLeg", "LeftFoot", Vector3.new(0, -0.35, 0), Vector3.new(0, 0.15, 0), 25, 10 },
	{ "RightHip", "LowerTorso", "RightUpperLeg", Vector3.new(0.5, -0.2, 0), Vector3.new(0, 0.5, 0), 65, 30 },
	{ "RightKnee", "RightUpperLeg", "RightLowerLeg", Vector3.new(0, -0.5, 0), Vector3.new(0, 0.35, 0), 45, 5 },
	{ "RightAnkle", "RightLowerLeg", "RightFoot", Vector3.new(0, -0.35, 0), Vector3.new(0, 0.15, 0), 25, 10 },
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
		a0.Orientation = Vector3.new(0, 0, -90)
		a0.Parent = p0

		local a1 = Instance.new("Attachment")
		a1.Name = v[1] .. "a1"
		a1.Position = v[5]
		a1.Orientation = Vector3.new(0, 0, -90)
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

local animator = Instance.new("Animator")
animator.Parent = hum

local core = Instance.new("Script")
core.Name = "core"
core.Source = [==[
local players = game:GetService("Players")

local char = script.Parent
local hum = char:WaitForChild("Humanoid")
local hrp = char:WaitForChild("HumanoidRootPart")
local r_arm = char:WaitForChild("RightUpperArm")
local l_arm = char:WaitForChild("LeftUpperArm")
local r_shoulder = r_arm:WaitForChild("RightShoulder")
local l_shoulder = l_arm:WaitForChild("LeftShoulder")

local r_base_c0 = r_shoulder.C0
local l_base_c0 = l_shoulder.C0

-- emotes extras para todos: ["Nome"] = ID do emote no Marketplace
local extra_emotes = {
}

local joint_names = { "Waist", "Neck", "LeftShoulder", "RightShoulder", "LeftHip", "LeftKnee", "LeftAnkle", "RightHip", "RightKnee", "RightAnkle" }
local dual_clones, hidden = {}, {}

local function setup_emotes(desc)
	local hd = desc:Clone()
	local equipped = hd:GetEquippedEmotes()
	local used = {}
	for _, e in equipped do
		used[e.Slot] = true
	end
	for name, id in extra_emotes do
		hd:AddEmote(name, id)
		for slot = 1, 8 do
			if not used[slot] then
				used[slot] = true
				table.insert(equipped, { Slot = slot, Name = name })
				break
			end
		end
	end
	hd:SetEquippedEmotes(equipped)
	local previous = hum:FindFirstChildOfClass("HumanoidDescription")
	if previous then previous:Destroy() end
	hd.Parent = hum
end

local function swap(old, new)
	if not old or not new or not new:IsA("MeshPart") then return end
	local clone = new:Clone()
	for _, v in clone:GetChildren() do
		if v:IsA("JointInstance") or v:IsA("Constraint") or v:IsA("WeldConstraint") then
			v:Destroy()
		end
	end

	local ratio = old.Size / clone.Size
	clone.Size = old.Size
	for _, v in clone:GetChildren() do
		if v:IsA("Attachment") then
			v.Position *= ratio
		end
	end

	clone.Name = old.Name
	clone.CFrame = old.CFrame
	clone.CanCollide = old.CanCollide
	clone.Anchored = false
	clone.Massless = false
	clone.Parent = char

	for _, v in old:GetChildren() do
		if v:IsA("Motor6D") then
			v.Part1 = clone
			v.Parent = clone
		elseif v:IsA("BallSocketConstraint") then
			v.Parent = clone
		elseif v:IsA("Attachment") and (v.Name:find("a0") or v.Name:find("a1") or not clone:FindFirstChild(v.Name)) then
			v.Parent = clone
		end
	end

	for _, v in char:GetDescendants() do
		if v:IsA("Motor6D") and v.Part0 == old then
			v.Part0 = clone
		end
	end

	old:Destroy()
end

local function find_offhand(tool: Tool, main: BasePart): BasePart?
	for _, d in tool:GetDescendants() do
		if d:IsA("BasePart") and d ~= main then
			local n = string.lower(d.Name)
			for _, key in { "handle2", "lefthandle", "offhand", "secondary", "blade2", "sword2" } do
				if string.find(n, key, 1, true) then
					return d
				end
			end
		end
	end
	return nil
end

local function is_dual_wield(tool: Tool, main: BasePart): boolean
	local attr = tool:GetAttribute("DualWield")
	if attr ~= nil then
		return attr == true
	end
	local n = string.lower(tool.Name)
	return string.find(n, "dual", 1, true) ~= nil
		or string.find(n, "akimbo", 1, true) ~= nil
		or find_offhand(tool, main) ~= nil
end

local function group(tool: Tool, root: BasePart, blocked: BasePart?)
	local list, seen = { root }, { [root] = true }
	local i = 1
	while i <= #list do
		local cur = list[i]
		for _, j in tool:GetDescendants() do
			if j:IsA("JointInstance") or j:IsA("WeldConstraint") then
				local other = nil
				if j.Part0 == cur then
					other = j.Part1
				elseif j.Part1 == cur then
					other = j.Part0
				end
				if other and other ~= blocked and not seen[other] and other:IsDescendantOf(tool) then
					seen[other] = true
					table.insert(list, other)
				end
			end
		end
		i += 1
	end
	return list
end

local function clear_dual_wield()
	local left_grip = l_arm:FindFirstChild("LeftGrip")
	if left_grip then
		left_grip:Destroy()
	end
	for _, p in dual_clones do
		p:Destroy()
	end
	table.clear(dual_clones)
	for p, t in hidden do
		p.Transparency = t
	end
	table.clear(hidden)
	l_shoulder.C0 = l_base_c0
end

local function clear_right_grip()
	local right_grip = r_arm:FindFirstChild("RightGrip")
	if right_grip then
		right_grip:Destroy()
	end
	r_shoulder.C0 = r_base_c0
end

local function copy_part(p: BasePart): BasePart
	local c = p:Clone()
	for _, d in c:GetDescendants() do
		if d:IsA("JointInstance") or d:IsA("WeldConstraint") or d:IsA("BaseScript") or d:IsA("BasePart") then
			d:Destroy()
		end
	end
	c:SetAttribute("R9DualClone", true)
	c.Anchored = false
	c.CanCollide = false
	c.CanTouch = false
	c.Massless = true
	return c
end

local function setup_dual_wield(tool: Tool, main: BasePart)
	local extra = find_offhand(tool, main)
	local root = extra or main
	local sources = group(tool, root, if extra then main else nil)
	local left = copy_part(root)

	local grip = Instance.new("Weld")
	grip.Name = "LeftGrip"
	grip.Part0 = l_arm
	grip.Part1 = left
	grip.C0 = CFrame.new(0, -1, 0) * CFrame.Angles(-math.pi / 2, 0, 0)
	grip.C1 = tool.Grip
	grip.Parent = l_arm

	left.Parent = char
	table.insert(dual_clones, left)

	for _, p in sources do
		if p ~= root then
			local c = copy_part(p)
			c.CFrame = left.CFrame * root.CFrame:ToObjectSpace(p.CFrame)
			local w = Instance.new("WeldConstraint")
			w.Part0 = left
			w.Part1 = c
			w.Parent = c
			c.Parent = char
			table.insert(dual_clones, c)
		end
	end

	if extra then
		for _, p in sources do
			hidden[p] = p.Transparency
			p.Transparency = 1
		end
	end

	l_shoulder.C0 = l_base_c0 * CFrame.Angles(math.pi / 2, 0, 0)
end

local function equip(tool)
	if not tool:IsA("Tool") or hum.Health <= 0 then return end
	local h = tool:FindFirstChild("Handle")
	if not h or not h:IsA("BasePart") then return end

	clear_right_grip()
	clear_dual_wield()

	local g = Instance.new("Weld")
	g.Name = "RightGrip"
	g.Part0 = r_arm
	g.Part1 = h
	g.C0 = CFrame.new(0, -1, 0) * CFrame.Angles(-math.pi / 2, 0, 0)
	g.C1 = tool.Grip
	g.Parent = r_arm
	r_shoulder.C0 = r_base_c0 * CFrame.Angles(math.pi / 2, 0, 0)

	if is_dual_wield(tool, h) then
		setup_dual_wield(tool, h)
	end
end

char.ChildAdded:Connect(equip)

char.ChildRemoved:Connect(function(v)
	if v:IsA("Tool") and not char:FindFirstChildWhichIsA("Tool") then
		clear_right_grip()
		clear_dual_wield()
	end
end)

local equipped_tool = char:FindFirstChildWhichIsA("Tool")
if equipped_tool then equip(equipped_tool) end

hum.Died:Once(function()
	clear_right_grip()
	clear_dual_wield()

	for _, name in joint_names do
		local m = char:FindFirstChild(name, true)
		if m and m:IsA("Motor6D") and m.Part0 and m.Part1 then
			local nc = Instance.new("NoCollisionConstraint")
			nc.Part0 = m.Part0
			nc.Part1 = m.Part1
			nc.Parent = m.Part1
			local s = m.Part1:FindFirstChild(name .. "socket")
			if s then s.Enabled = true end
			m.Part1.CanCollide = true
			m.Enabled = false
		end
	end

	hrp.CanCollide = false
	hrp.Massless = true
	local lower = char:FindFirstChild("LowerTorso")
	if lower then
		pcall(lower.SetNetworkOwner, lower, nil)
		lower:ApplyImpulse(hrp.CFrame.LookVector * -25 + Vector3.new(0, 15, 0))
	end
end)

local function load_avatar()
	local plr = players:GetPlayerFromCharacter(char)
	if not plr or plr.UserId <= 0 then return end

	local ok, desc = pcall(players.GetHumanoidDescriptionFromUserId, players, plr.UserId)
	if not ok or not desc then return end

	setup_emotes(desc)

	local ok15, rig = pcall(players.CreateHumanoidModelFromDescription, players, desc, Enum.HumanoidRigType.R15)
	if not ok15 or not rig then return end
	if not char.Parent or hum.Health <= 0 then
		rig:Destroy()
		return
	end

	hum.RequiresNeck = false
	for _, name in { "Head", "UpperTorso", "LowerTorso", "LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot" } do
		swap(char:FindFirstChild(name), rig:FindFirstChild(name))
	end
	hum.RequiresNeck = true

	for _, v in rig:GetChildren() do
		if v:IsA("Accessory") then
			local handle = v:FindFirstChild("Handle")
			local weld = handle and handle:FindFirstChild("AccessoryWeld")
			if weld then weld:Destroy() end
			hum:AddAccessory(v)
		elseif v:IsA("Shirt") or v:IsA("Pants") or v:IsA("ShirtGraphic") or v:IsA("BodyColors") then
			v.Parent = char
		end
	end
	rig:Destroy()

	local map = {
		Head = desc.HeadColor, UpperTorso = desc.TorsoColor, LowerTorso = desc.TorsoColor,
		LeftUpperArm = desc.LeftArmColor, RightUpperArm = desc.RightArmColor,
		LeftUpperLeg = desc.LeftLegColor, LeftLowerLeg = desc.LeftLegColor, LeftFoot = desc.LeftLegColor,
		RightUpperLeg = desc.RightLegColor, RightLowerLeg = desc.RightLegColor, RightFoot = desc.RightLegColor,
	}
	for k, c in map do
		local p = char:FindFirstChild(k)
		if p then p.Color = c end
	end
end

task.spawn(load_avatar)
]==]
core.Parent = model

local tilt = Instance.new("LocalScript")
tilt.Name = "tilt"
tilt.Source = [==[
local run = game:GetService("RunService")
local uis = game:GetService("UserInputService")

local char = script.Parent
local hum = char:WaitForChild("Humanoid")
local waist = char:WaitForChild("UpperTorso"):WaitForChild("Waist")
local neck = char:WaitForChild("Head"):WaitForChild("Neck")

local w0, n0, cur = waist.C0, neck.C0, 0
local conn

conn = run.RenderStepped:Connect(function(dt)
	if hum.Health <= 0 then
		waist.C0 = w0
		neck.C0 = n0
		conn:Disconnect()
		return
	end
	local cam = workspace.CurrentCamera
	local locked = uis.MouseBehavior == Enum.MouseBehavior.LockCenter
	local target = locked and math.clamp(cam.CFrame.LookVector.Y, -0.75, 0.75) or 0
	cur += (target - cur) * math.min(dt * 12, 1)
	waist.C0 = w0 * CFrame.Angles(cur * 0.55, 0, 0)
	neck.C0 = n0 * CFrame.Angles(cur * 0.45, 0, 0)
end)
]==]
tilt.Parent = model

local animate = Instance.new("LocalScript")
animate.Name = "Animate"
animate.Source = [==[
local char = script.Parent
local hum = char:WaitForChild("Humanoid")
local animator = hum:WaitForChild("Animator")
local bindable = script:WaitForChild("PlayEmote")

local ids = {
	idle = "rbxassetid://507766388",
	walk = "rbxassetid://507777826",
	run = "rbxassetid://507767714",
	jump = "rbxassetid://507765000",
	fall = "rbxassetid://507767968",
	climb = "rbxassetid://507765644",
	sit = "rbxassetid://2506281703",
}

-- emotes do chat (/e nome)
local chat_emotes = {
	wave = { 507770239, false },
	point = { 507770453, false },
	laugh = { 507770818, false },
	cheer = { 507770677, false },
	dance = { 507771019, true },
	dance2 = { 507776043, true },
	dance3 = { 507777268, true },
}

local tracks, cur = {}, nil
local emote = nil

for name, id in ids do
	local a = Instance.new("Animation")
	a.AnimationId = id
	local t = animator:LoadAnimation(a)
	t.Priority = name == "idle" and Enum.AnimationPriority.Idle or Enum.AnimationPriority.Movement
	t.Looped = name ~= "jump"
	tracks[name] = t
end

local function play(name, spd)
	local t = tracks[name]
	if cur ~= t or not t.IsPlaying then
		if cur and cur ~= t then cur:Stop(0.15) end
		cur = t
		t:Play(0.15)
	end
	if spd then t:AdjustSpeed(spd) end
end

local function stop_emote()
	local t = emote
	if not t then return end
	emote = nil
	t:Stop(0.15)
end

local function can_emote()
	local state = hum:GetState()
	return hum.Health > 0
		and hum.MoveDirection.Magnitude == 0
		and (state == Enum.HumanoidStateType.Running or state == Enum.HumanoidStateType.RunningNoPhysics)
		and not char:FindFirstChildWhichIsA("Tool")
end

local function play_emote(anim, looped)
	local ok, t = pcall(animator.LoadAnimation, animator, anim)
	if not ok then return false end
	stop_emote()
	if cur then cur:Stop(0.15) end
	cur = nil
	emote = t
	t.Priority = Enum.AnimationPriority.Action
	if looped ~= nil then t.Looped = looped end
	t.Stopped:Once(function()
		if emote == t then
			emote = nil
			play("idle", 1)
		end
	end)
	t:Play(0.15)
	return true, t
end

-- o menu de emotes (oficiais e UGC) chega por aqui
bindable.OnInvoke = function(request)
	if not can_emote() then return false end
	if typeof(request) == "Instance" and request:IsA("Animation") then
		return play_emote(request)
	end
	local info = chat_emotes[request]
	if not info then return false end
	local a = Instance.new("Animation")
	a.AnimationId = "rbxassetid://" .. info[1]
	return play_emote(a, info[2])
end

hum.Running:Connect(function(spd)
	if emote then
		if spd <= 0.5 then return end
		stop_emote()
	end
	if spd > 12 then
		play("run", spd / 16)
	elseif spd > 0.5 then
		play("walk", spd / 10)
	else
		play("idle", 1)
	end
end)

local function interrupt(name, spd)
	stop_emote()
	play(name, spd)
end

hum.Jumping:Connect(function(active) if active then interrupt("jump", 1) end end)
hum.FreeFalling:Connect(function(active) if active then interrupt("fall", 1) end end)
hum.Climbing:Connect(function(spd) interrupt("climb", spd / 5) end)
hum.Seated:Connect(function(on) if on then interrupt("sit", 1) end end)
hum.Died:Connect(stop_emote)

char.ChildAdded:Connect(function(v)
	if v:IsA("Tool") and emote then
		stop_emote()
		play("idle", 1)
	end
end)

play("idle", 1)
]==]

local bindable = Instance.new("BindableFunction")
bindable.Name = "PlayEmote"
bindable.Parent = animate
animate.Parent = model

model.PrimaryPart = parts.HumanoidRootPart

local starter = game:GetService("StarterPlayer")
starter.UserEmotesEnabled = true

local old = starter:FindFirstChild("StarterCharacter")
if old then
	old.Name = "StarterCharacter_old"
	old.Parent = game:GetService("ServerStorage")
end
model.Parent = starter
