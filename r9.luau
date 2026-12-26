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
