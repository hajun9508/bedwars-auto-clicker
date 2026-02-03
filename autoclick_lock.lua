-- ===============================
-- 원본 오토 클릭 스크립트 (수정 X)
-- ===============================
loadstring(game:HttpGet('https://raw.githubusercontent.com/catwljz/dz/refs/heads/main/autoclick.txt'))()

-- ===============================
-- GUI LOCK / UNLOCK 기능
-- ===============================
local player = game.Players.LocalPlayer

-- GUI 로드 대기
local gui
repeat
	for _, g in ipairs(player.PlayerGui:GetChildren()) do
		if g:IsA("ScreenGui") then
			gui = g
		end
	end
	task.wait()
until gui

-- 메인 Frame 찾기 (가장 큰 Frame)
local mainFrame
local maxSize = 0
for _, v in ipairs(gui:GetDescendants()) do
	if v:IsA("Frame") then
		local s = v.AbsoluteSize.X * v.AbsoluteSize.Y
		if s > maxSize then
			maxSize = s
			mainFrame = v
		end
	end
end
if not mainFrame then return end

-- 🔒 드래그 차단용 투명 오버레이 (GUI만 고정)
local blocker = Instance.new("Frame")
blocker.Size = UDim2.fromScale(1, 1)
blocker.Position = UDim2.fromScale(0, 0)
blocker.BackgroundTransparency = 1
blocker.Active = true
blocker.Visible = false
blocker.ZIndex = mainFrame.ZIndex + 1
blocker.Parent = mainFrame

-- 기존 버튼들 ZIndex를 blocker 위로 올리기
for _, obj in ipairs(mainFrame:GetDescendants()) do
	if obj:IsA("TextButton") or obj:IsA("ImageButton") then
		obj.ZIndex = blocker.ZIndex + 1
	end
end

-- LOCK / UNLOCK 버튼
local lockBtn = Instance.new("TextButton")
lockBtn.Size = UDim2.fromScale(0.32, 0.14)
lockBtn.Position = UDim2.fromScale(0.34, 0.02)
lockBtn.Text = "UNLOCK 🔓"
lockBtn.TextScaled = true
lockBtn.BackgroundColor3 = Color3.fromRGB(45,45,45)
lockBtn.TextColor3 = Color3.new(1,1,1)
lockBtn.BorderSizePixel = 0
lockBtn.ZIndex = blocker.ZIndex + 2
lockBtn.Parent = mainFrame
Instance.new("UICorner", lockBtn).CornerRadius = UDim.new(0.3,0)

-- 상태
local locked = false

-- 토글 동작
lockBtn.MouseButton1Click:Connect(function()
	locked = not locked
	if locked then
		lockBtn.Text = "LOCK 🔒"
		blocker.Visible = true   -- GUI 고정
	else
		lockBtn.Text = "UNLOCK 🔓"
		blocker.Visible = false  -- GUI 고정 해제
	end
end)
