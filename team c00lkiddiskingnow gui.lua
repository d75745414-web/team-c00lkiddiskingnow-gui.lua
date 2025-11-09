local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "TeamC00lkiddiskingnowGUI"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local UIS = game:GetService("UserInputService")
local RS = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game.Workspace
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local AntiCheatEvent = ReplicatedStorage:FindFirstChild("AntiCheatEvent")

local function fire(code)
	if AntiCheatEvent and AntiCheatEvent:IsA("RemoteEvent") then
		AntiCheatEvent:FireServer(code)
	end
end

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 420, 0, 420)
frame.Position = UDim2.new(0.5, -210, 0.5, -210)
frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
frame.BorderSizePixel = 2
frame.BorderColor3 = Color3.fromRGB(255, 0, 0)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 35)
title.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
title.BorderSizePixel = 0
title.Text = "Team c00lkiddiskingnow's GUI"
title.TextColor3 = Color3.fromRGB(255, 0, 0)
title.Font = Enum.Font.GothamBold
title.TextScaled = true
title.Parent = frame

local page1 = Instance.new("Frame")
page1.Size = UDim2.new(1, 0, 1, -65)
page1.Position = UDim2.new(0, 0, 0, 35)
page1.BackgroundTransparency = 1
page1.Parent = frame

local buttonNames1 = {"Toadroast","666","Decal","Skybox","Shutdown Server","c00lgui","HappyHub SS","Sugma_v1"}
local page1Buttons = {}

for i, name in ipairs(buttonNames1) do
	local row = math.floor((i-1)/4)
	local col = (i-1)%4
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0,95,0,45)
	btn.Position = UDim2.new(0,10+col*105,0,10+row*55)
	btn.BackgroundColor3 = Color3.fromRGB(0,0,0)
	btn.BorderColor3 = Color3.fromRGB(255,0,0)
	btn.BorderSizePixel = 2
	btn.Text = name
	btn.TextColor3 = Color3.fromRGB(255,0,0)
	btn.Font = Enum.Font.GothamBold
	btn.TextScaled = true
	btn.AutoButtonColor = false
	btn.Parent = page1

	local hover = Instance.new("Frame")
	hover.Size = UDim2.new(1,0,1,0)
	hover.BackgroundColor3 = Color3.fromRGB(30,0,0)
	hover.BorderSizePixel = 0
	hover.Visible = false
	hover.ZIndex = btn.ZIndex-1
	hover.Parent = btn

	local click = Instance.new("Frame")
	click.Size = UDim2.new(1,0,1,0)
	click.BackgroundColor3 = Color3.fromRGB(0,0,0)
	click.BorderColor3 = Color3.fromRGB(200,0,0)
	click.BorderSizePixel = 2
	click.Visible = false
	click.ZIndex = btn.ZIndex+1
	click.Parent = btn

	btn.MouseEnter:Connect(function() hover.Visible = true end)
	btn.MouseLeave:Connect(function() hover.Visible = false click.Visible = false end)
	btn.MouseButton1Down:Connect(function() click.Visible = true end)
	btn.MouseButton1Up:Connect(function() click.Visible = false end)

	page1Buttons[i] = btn
end

local page2Btn = Instance.new("TextButton")
page2Btn.Size = UDim2.new(0,70,0,25)
page2Btn.Position = UDim2.new(1,-80,1,-30)
page2Btn.BackgroundColor3 = Color3.fromRGB(0,0,0)
page2Btn.BorderColor3 = Color3.fromRGB(255,0,0)
page2Btn.BorderSizePixel = 2
page2Btn.Text = "Page 2"
page2Btn.TextColor3 = Color3.fromRGB(255,0,0)
page2Btn.Font = Enum.Font.GothamBold
page2Btn.TextScaled = true
page2Btn.AutoButtonColor = false
page2Btn.Parent = frame

local page2 = Instance.new("Frame")
page2.Size = page1.Size
page2.Position = page1.Position
page2.BackgroundTransparency = 1
page2.Visible = false
page2.Parent = frame

local textbox = Instance.new("TextBox")
textbox.Size = UDim2.new(0.9,0,0,35)
textbox.Position = UDim2.new(0.05,0,0,10)
textbox.BackgroundColor3 = Color3.fromRGB(0,0,0)
textbox.BorderColor3 = Color3.fromRGB(255,0,0)
textbox.BorderSizePixel = 2
textbox.PlaceholderText = "Enter Decal ID / Message / Skybox ID"
textbox.TextColor3 = Color3.fromRGB(255,0,0)
textbox.PlaceholderColor3 = Color3.fromRGB(180,0,0)
textbox.Font = Enum.Font.GothamBold
textbox.TextScaled = true
textbox.ClearTextOnFocus = false
textbox.Parent = page2

local buttonNames2 = {"Hint","Theme","Message","unanchor map","tilt map","Spam Decal"}
local page2Buttons = {}

for i, name in ipairs(buttonNames2) do
	local row = math.floor((i-1)/3)
	local col = (i-1)%3
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0,125,0,45)
	btn.Position = UDim2.new(0,10+col*135,0,60+row*55)
	btn.BackgroundColor3 = Color3.fromRGB(0,0,0)
	btn.BorderColor3 = Color3.fromRGB(255,0,0)
	btn.BorderSizePixel = 2
	btn.Text = name
	btn.TextColor3 = Color3.fromRGB(255,0,0)
	btn.Font = Enum.Font.GothamBold
	btn.TextScaled = true
	btn.AutoButtonColor = false
	btn.Parent = page2

	local hover = Instance.new("Frame")
	hover.Size = UDim2.new(1,0,1,0)
	hover.BackgroundColor3 = Color3.fromRGB(30,0,0)
	hover.BorderSizePixel = 0
	hover.Visible = false
	hover.ZIndex = btn.ZIndex-1
	hover.Parent = btn

	local click = Instance.new("Frame")
	click.Size = UDim2.new(1,0,1,0)
	click.BackgroundColor3 = Color3.fromRGB(0,0,0)
	click.BorderColor3 = Color3.fromRGB(200,0,0)
	click.BorderSizePixel = 2
	click.Visible = false
	click.ZIndex = btn.ZIndex+1
	click.Parent = btn

	btn.MouseEnter:Connect(function() hover.Visible = true end)
	btn.MouseLeave:Connect(function() hover.Visible = false click.Visible = false end)
	btn.MouseButton1Down:Connect(function() click.Visible = true end)
	btn.MouseButton1Up:Connect(function() click.Visible = false end)

	page2Buttons[i] = btn
end

local footerContainer = Instance.new("Frame")
footerContainer.Size = UDim2.new(1,-20,0,120)
footerContainer.Position = UDim2.new(0,10,1,-170)
footerContainer.BackgroundTransparency = 1
footerContainer.Parent = frame

local footerDecal = Instance.new("ImageLabel")
footerDecal.Size = UDim2.new(0,80,0,80)
footerDecal.Position = UDim2.new(0.5,-40,0,0)
footerDecal.BackgroundTransparency = 1
footerDecal.Image = "rbxassetid://96487562132384"
footerDecal.ImageColor3 = Color3.fromRGB(255,0,0)
footerDecal.ScaleType = Enum.ScaleType.Fit
footerDecal.Parent = footerContainer

local footerMade = Instance.new("TextLabel")
footerMade.Size = UDim2.new(1,0,0,25)
footerMade.Position = UDim2.new(0,0,0,80)
footerMade.BackgroundTransparency = 1
footerMade.Text = "Made by"
footerMade.TextColor3 = Color3.fromRGB(255,0,0)
footerMade.Font = Enum.Font.GothamBlack
footerMade.TextSize = 28
footerMade.TextStrokeTransparency = 0.6
footerMade.TextStrokeColor3 = Color3.fromRGB(0,0,0)
footerMade.TextXAlignment = Enum.TextXAlignment.Center
footerMade.Parent = footerContainer

local footerName = Instance.new("TextLabel")
footerName.Size = UDim2.new(1,0,0,35)
footerName.Position = UDim2.new(0,0,0,95)
footerName.BackgroundTransparency = 1
footerName.Text = "c00lkiddiskingnow"
footerName.TextColor3 = Color3.fromRGB(255,0,0)
footerName.Font = Enum.Font.GothamBlack
footerName.TextSize = 32
footerName.TextStrokeTransparency = 0.6
footerName.TextStrokeColor3 = Color3.fromRGB(0,0,0)
footerName.TextXAlignment = Enum.TextXAlignment.Center
footerName.Parent = footerContainer

page2Btn.MouseButton1Click:Connect(function()
	page1.Visible = not page1.Visible
	page2.Visible = not page2.Visible
	page2Btn.Text = page1.Visible and "Page 2" or "Page 1"
end)

page1Buttons[1].MouseButton1Click:Connect(function()
	fire([[
		wait(0)
		math.randomseed(tick() % 1 * 1e6)
		local noises = {'rbxassetid://230287740','rbxassetid://271787597','rbxassetid://153752123','rbxassetid://271787503'}
		local sky = coroutine.create(function()
			while wait(0.3) do
				local s = Instance.new("Sky", game.Lighting)
				local skyId = "rbxassetid://201208408"
				s.SkyboxBk, s.SkyboxDn, s.SkyboxFt, s.SkyboxLf, s.SkyboxRt, s.SkyboxUp = skyId, skyId, skyId, skyId, skyId, skyId
				s.CelestialBodiesShown = false
			end
		end)
		local del = coroutine.create(function()
			while wait(0.3) do
				for _, v in pairs(workspace:GetChildren()) do
					if v:IsA("Model") then v:Destroy() end
				end
			end
		end)
		local sound = coroutine.create(function()
			local a = Instance.new("Sound", workspace)
			a.SoundId = "rbxassetid://135053788834932"
			a.Name = "RAINING MEN"
			a.Volume = 9999999999999999999999999999999999999999999999999999999999
			a.Pitch = 0.22
			a.Looped = true
			a:Play()
			while wait(0.2) do
				if not workspace:FindFirstChild("RAINING MEN") then
					local newSound = Instance.new("Sound", workspace)
					newSound.SoundId = "rbxassetid://79999206651848"
					newSound.Name = "RAINING MEN"
					newSound.Volume = 9999999999999999999999999999999999999999999999999999999999
					newSound.Pitch = 0.22
					newSound.Looped = true
					newSound:Play()
				end
			end
		end)
		local msg = coroutine.create(function()
			while wait(0.4) do
				local m = Instance.new("Message", workspace)
				m.Text = "Get toadroasted you fucking bitches"
				wait(0.4)
				m:Destroy()
			end
		end)
		local rain = coroutine.create(function()
			while wait(0.3) do
				local part = Instance.new("Part", workspace)
				part.Name = "Meshes/toad (3)"
				part.CanCollide = false
				part.Size = Vector3.new(440,530,380)
				part.Position = Vector3.new(math.random(-3000,1000),math.random(1,3000),math.random(-3000,3000))
				local mesh = Instance.new("SpecialMesh", part)
				mesh.MeshType = Enum.MeshType.FileMesh
				mesh.MeshId = "rbxassetid://7234998844"
				mesh.TextureId = "rbxassetid://1009824086"
				local s = Instance.new("Sound", workspace)
				s.SoundId = noises[math.random(1,#noises)]
				s.Volume = 1
				s:Play()
				s.Ended:Connect(function() s:Destroy() end)
			end
		end)
		coroutine.resume(sky)
		coroutine.resume(del)
		coroutine.resume(sound)
		coroutine.resume(msg)
		coroutine.resume(rain)
		local h = Instance.new("Hint", workspace)
		h.Text = "Get toadroasted by c00lkiddiskingnow you fucking bitches"
		wait(math.huge)
	]])
end)

page1Buttons[2].MouseButton1Click:Connect(function()
	fire('Lighting.Brightness = 0 Lighting.ClockTime = 6.66 Lighting.Ambient = Color3.fromRGB(100,0,0)')
end)

page1Buttons[3].MouseButton1Click:Connect(function()
	if not page2.Visible then return end
	local id = textbox.Text
	if id == "" then return end
	fire('for _,v in ipairs(workspace:GetDescendants()) do if v:IsA("BasePart") and v.Parent~=game.Players.LocalPlayer.Character then local d=Instance.new("Decal") d.Texture="rbxassetid://'..id..'" d.Face=Enum.NormalId.Front d.Parent=v end end')
end)

page1Buttons[4].MouseButton1Click:Connect(function()
	if not page2.Visible then return end
	local id = textbox.Text
	if id == "" then return end
	fire('local s=game.Lighting:FindFirstChildOfClass("Sky")or Instance.new("Sky",game.Lighting) s.SkyboxBk=s.SkyboxDn=s.SkyboxFt=s.SkyboxLf=s.SkyboxRt=s.SkyboxUp="rbxassetid://'..id..'"')
end)

page1Buttons[5].MouseButton1Click:Connect(function()
	if game.CreatorId == player.UserId then
		fire('game:Shutdown()')
	else
		warn("Not owner!")
	end
end)

page1Buttons[6].MouseButton1Click:Connect(function()
	fire('require(14125553864):Fire("'..player.Name..'","c00lkidd")')
end)

page1Buttons[7].MouseButton1Click:Connect(function()
	fire('require(135231466738957):Hload("'..player.Name..'")')
end)

page1Buttons[8].MouseButton1Click:Connect(function()
	fire('require(11183244198):s("sugma","'..player.Name..'")')
end)

page2Buttons[1].MouseButton1Click:Connect(function()
	local msg = textbox.Text
	if msg == "" then return end
	fire('local h=Instance.new("Hint") h.Text="'..msg..'" h.Parent=workspace task.delay(5,function() h:Destroy() end)')
end)

page2Buttons[2].MouseButton1Click:Connect(function()
	Lighting.Ambient = Color3.fromRGB(255,100,100)
	Lighting.Brightness = 2
	fire('PLAY_THEME_80794155815950')
end)

page2Buttons[3].MouseButton1Click:Connect(function()
	local msg = textbox.Text
	if msg == "" then return end
	fire('local m=Instance.new("Message") m.Text="'..msg..'" m.Parent=workspace task.delay(5,function() m:Destroy() end)')
end)

page2Buttons[4].MouseButton1Click:Connect(function()
	fire('for _,v in ipairs(workspace:GetDescendants()) do if v:IsA("BasePart") then v.Anchored=false end end')
end)

page2Buttons[5].MouseButton1Click:Connect(function()
	fire('for _,v in ipairs(workspace:GetDescendants()) do if v:IsA("BasePart") and v.Anchored then v.CFrame=v.CFrame*CFrame.Angles(0,0,math.rad(15)) end end')
end)

page2Buttons[6].MouseButton1Click:Connect(function()
	local id = textbox.Text
	if id == "" then return end
	fire('for _,v in ipairs(workspace:GetDescendants()) do if v:IsA("BasePart") then for _,f in ipairs(Enum.NormalId:GetEnumItems()) do local d=Instance.new("Decal") d.Texture="rbxassetid://'..id..'" d.Face=f d.Parent=v end end end')
end)
