local loadScript = [[
    local Player = game:GetService("Players").LocalPlayer
    local Character = Player.Character or Player.CharacterAdded:Wait()
    local Humanoid = Character:WaitForChild("Humanoid")
    local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
    
    -- 创建GUI
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "MobileMultiTool"
    ScreenGui.Parent = Player.PlayerGui
    
    local MainFrame = Instance.new("Frame")
    MainFrame.Size = UDim2.new(0, 200, 0, 300)
    MainFrame.Position = UDim2.new(0, 10, 0, 10)
    MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    MainFrame.BorderSizePixel = 0
    MainFrame.Parent = ScreenGui
    
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 8)
    UICorner.Parent = MainFrame
    
    -- 标题
    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0, 35)
    Title.Position = UDim2.new(0, 0, 0, 0)
    Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    Title.Text = "手机端多功能工具"
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 14
    Title.Parent = MainFrame
    
    -- 按钮创建函数
    local function CreateButton(text, position, callback)
        local button = Instance.new("TextButton")
        button.Size = UDim2.new(0.9, 0, 0, 40)
        button.Position = position
        button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        button.TextColor3 = Color3.fromRGB(255, 255, 255)
        button.Text = text
        button.Font = Enum.Font.Gotham
        button.TextSize = 12
        button.Parent = MainFrame
        
        local buttonCorner = Instance.new("UICorner")
        buttonCorner.CornerRadius = UDim.new(0, 6)
        buttonCorner.Parent = button
        
        button.MouseButton1Click:Connect(callback)
        return button
    end
    
    -- 飞行功能
    local flying = false
    local bodyVelocity, bodyGyro
    
    local flyButton = CreateButton("飞行: 关闭", UDim2.new(0.05, 0, 0.12, 0), function()
        flying = not flying
        
        if flying then
            flyButton.Text = "飞行: 开启"
            flyButton.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
            
            bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.Velocity = Vector3.new(0, 0, 0)
            bodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000)
            bodyVelocity.Parent = HumanoidRootPart
            
            bodyGyro = Instance.new("BodyGyro")
            bodyGyro.MaxTorque = Vector3.new(40000, 0, 40000)
            bodyGyro.P = 1000
            bodyGyro.D = 50
            bodyGyro.Parent = HumanoidRootPart
        else
            flyButton.Text = "飞行: 关闭"
            flyButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
            
            if bodyVelocity then bodyVelocity:Destroy() end
            if bodyGyro then bodyGyro:Destroy() end
        end
    end)
    
    -- 快速回血
    CreateButton("快速回血", UDim2.new(0.05, 0, 0.25, 0), function()
        if Humanoid then
            Humanoid.Health = Humanoid.MaxHealth
        end
    end)
    
    -- 自杀功能
    CreateButton("自杀", UDim2.new(0.05, 0, 0.38, 0), function()
        if Humanoid then
            Humanoid.Health = 0
        end
    end)
    
    -- 穿墙功能
    local noclip = false
    local noclipButton = CreateButton("穿墙: 关闭", UDim2.new(0.05, 0, 0.51, 0), function()
        noclip = not noclip
        if noclip then
            noclipButton.Text = "穿墙: 开启"
            noclipButton.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
        else
            noclipButton.Text = "穿墙: 关闭"
            noclipButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        end
    end)
    
    -- 坐在玩家头顶
    CreateButton("坐头顶", UDim2.new(0.05, 0, 0.64, 0), function()
        local closestPlayer = nil
        local closestDistance = math.huge
        
        for _, otherPlayer in pairs(game:GetService("Players"):GetPlayers()) do
            if otherPlayer ~= Player and otherPlayer.Character then
                local otherRoot = otherPlayer.Character:FindFirstChild("HumanoidRootPart")
                if otherRoot then
                    local distance = (HumanoidRootPart.Position - otherRoot.Position).Magnitude
                    if distance < closestDistance then
                        closestDistance = distance
                        closestPlayer = otherPlayer
                    end
                end
            end
        end
        
        if closestPlayer and closestPlayer.Character then
            local targetHead = closestPlayer.Character:FindFirstChild("Head")
            if targetHead then
                HumanoidRootPart.CFrame = targetHead.CFrame + Vector3.new(0, 3, 0)
            end
        end
    end)
    
    -- 穿墙检测
    game:GetService("R
