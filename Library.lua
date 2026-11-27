--[[
    Z X UI Library - Ultra Premium Executor UI
    Designed for maximum luxury, smoothness, and short syntax.
]]

local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")

local ZX = {}
ZX.__index = ZX

-- دالة لحماية الواجهة من الحماية (Anti-Cheat)
local function protectGui(gui)
    if syn and syn.protect_gui then
        syn.protect_gui(gui)
        gui.Parent = CoreGui
    elseif gethui then
        gui.Parent = gethui()
    else
        gui.Parent = CoreGui
    end
end

function ZX:CreateWindow(config)
    config = config or {}
    local title = config.Title or "Z X | Ultimate Hub"
    local subTitle = config.SubTitle or "v2.0"
    local size = config.Size or UDim2.fromOffset(560, 380)
    local toggleKey = config.ToggleKey or Enum.KeyCode.RightShift

    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "ZX_Library_Protected"
    ScreenGui.ResetOnSpawn = false
    protectGui(ScreenGui)

    -- الإطار الرئيسي الفخم
    local MainFrame = Instance.new("Frame")
    MainFrame.Name = "MainFrame"
    MainFrame.Size = size
    MainFrame.Position = UDim2.fromScale(0.5, 0.5)
    MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 14) -- أسود ملكي عميق
    MainFrame.BorderSizePixel = 0
    MainFrame.Parent = ScreenGui

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 10)
    MainCorner.Parent = MainFrame

    local MainStroke = Instance.new("UIStroke")
    MainStroke.Color = Color3.fromRGB(50, 40, 80) -- إطار بنفسجي فخم وخافت
    MainStroke.Thickness = 1.5
    MainStroke.Parent = MainFrame

    -- شريط العنوان العلوي
    local TopBar = Instance.new("Frame")
    TopBar.Size = UDim2.new(1, 0, 0, 45)
    TopBar.BackgroundTransparency = 1
    TopBar.Parent = MainFrame

    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Size = UDim2.new(0, 300, 1, 0)
    TitleLabel.Position = UDim2.new(0, 15, 0, 0)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Text = "⚡  " .. title
    TitleLabel.TextColor3 = Color3.fromRGB(245, 245, 255)
    TitleLabel.TextSize = 15
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.Parent = TopBar

    local SubTitleLabel = Instance.new("TextLabel")
    SubTitleLabel.Size = UDim2.new(0, 100, 1, 0)
    SubTitleLabel.Position = UDim2.new(0, 160, 0, 0)
    SubTitleLabel.BackgroundTransparency = 1
    SubTitleLabel.Text = subTitle
    SubTitleLabel.TextColor3 = Color3.fromRGB(110, 100, 140)
    SubTitleLabel.TextSize = 12
    SubTitleLabel.Font = Enum.Font.GothamMedium
    SubTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    SubTitleLabel.Parent = TopBar

    -- نظام السحب والإفلات (Draggable) بسلاسة فائقة
    local dragging, dragInput, dragStart, startPos
    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = MainFrame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    game:GetService("RunService").RenderStepped:Connect(function()
        if dragging and dragInput then
            local delta = dragInput.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    -- زر إخفاء وإظهار الواجهة (Toggle Key)
    UserInputService.InputBegan:Connect(function(input)
        if input.KeyCode == toggleKey then
            ScreenGui.Enabled = not ScreenGui.Enabled
        end
    end)

    -- الشريط الجانبي (Sidebar للتبويبات)
    local Sidebar = Instance.new("ScrollingFrame")
    Sidebar.Size = UDim2.new(0, 140, 1, -55)
    Sidebar.Position = UDim2.new(0, 10, 0, 50)
    Sidebar.BackgroundTransparency = 1
    Sidebar.BorderSizePixel = 0
    Sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
    Sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
    Sidebar.ScrollBarThickness = 0
    Sidebar.Parent = MainFrame

    local SidebarLayout = Instance.new("UIListLayout")
    SidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
    SidebarLayout.Padding = UDim.new(0, 6)
    SidebarLayout.Parent = Sidebar

    -- حاوية المحتوى (Pages Container)
    local ContainerHolder = Instance.new("Frame")
    ContainerHolder.Size = UDim2.new(1, -165, 1, -55)
    ContainerHolder.Position = UDim2.new(0, 155, 0, 50)
    ContainerHolder.BackgroundTransparency = 1
    ContainerHolder.Parent = MainFrame

    local windowObj = {
        CurrentTab = nil,
        TabsCount = 0
    }

    -- نظام إنشاء الصفحات (Tabs)
    function windowObj:CreateTab(tabName)
        windowObj.TabsCount = windowObj.TabsCount + 1
        local tabIndex = windowObj.TabsCount

        -- زر التبويب في الشريط الجانبي
        local TabButton = Instance.new("TextButton")
        TabButton.Size = UDim2.new(1, 0, 0, 32)
        TabButton.BackgroundColor3 = Color3.fromRGB(16, 16, 22)
        TabButton.Text = "  " .. tabName
        TabButton.TextColor3 = Color3.fromRGB(140, 140, 170)
        TabButton.TextSize = 13
        TabButton.Font = Enum.Font.GothamMedium
        TabButton.TextXAlignment = Enum.TextXAlignment.Left
        TabButton.Parent = Sidebar

        local TabCorner = Instance.new("UICorner")
        TabCorner.CornerRadius = UDim.new(0, 6)
        TabCorner.Parent = TabButton

        -- صفحة المحتوى الخاصة بهذا التبويب
        local TabPage = Instance.new("ScrollingFrame")
        TabPage.Size = UDim2.new(1, 0, 1, 0)
        TabPage.BackgroundTransparency = 1
        TabPage.BorderSizePixel = 0
        TabPage.CanvasSize = UDim2.new(0, 0, 0, 0)
        TabPage.AutomaticCanvasSize = Enum.AutomaticSize.Y
        TabPage.ScrollBarThickness = 2
        TabPage.ScrollBarImageColor3 = Color3.fromRGB(80, 60, 120)
        TabPage.Visible = false
        TabPage.Parent = ContainerHolder

        local PageLayout = Instance.new("UIListLayout")
        PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
        PageLayout.Padding = UDim.new(0, 8)
        PageLayout.Parent = TabPage

        local PagePadding = Instance.new("UIPadding")
        PagePadding.PaddingRight = UDim.new(0, 6)
        PagePadding.Parent = TabPage

        -- تفعيل أول صفحة تلقائياً
        if tabIndex == 1 then
            TabPage.Visible = true
            TabButton.BackgroundColor3 = Color3.fromRGB(40, 30, 70)
            TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            windowObj.CurrentTab = TabPage
        end

        -- حدث التبديل بين الصفحات بسلاسة
        TabButton.MouseButton1Click:Connect(function()
            for _, child in ipairs(ContainerHolder:GetChildren()) do
                if child:IsA("ScrollingFrame") then child.Visible = false end
            end
            for _, btn in ipairs(Sidebar:GetChildren()) do
                if btn:IsA("TextButton") then
                    TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(16, 16, 22)}):Play()
                    btn.TextColor3 = Color3.fromRGB(140, 140, 170)
                end
            end
            TabPage.Visible = true
            TweenService:Create(TabButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(40, 30, 70)}):Play()
            TabButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        end)

        local tabObj = {}

        -- 1. إضافة زر فخم (Button)
        function tabObj:CreateButton(btnConfig)
            local name = btnConfig.Name or "Button"
            local callback = btnConfig.Callback or function() end

            local Button = Instance.new("TextButton")
            Button.Size = UDim2.new(1, 0, 0, 35)
            Button.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
            Button.Text = "  " .. name
            Button.TextColor3 = Color3.fromRGB(200, 200, 220)
            Button.TextSize = 13
            Button.Font = Enum.Font.GothamMedium
            Button.TextXAlignment = Enum.TextXAlignment.Left
            Button.Parent = TabPage

            local bCorner = Instance.new("UICorner")
            bCorner.CornerRadius = UDim.new(0, 6)
            bCorner.Parent = Button

            Button.MouseEnter:Connect(function()
                TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(30, 25, 50)}):Play()
            end)
            Button.MouseLeave:Connect(function()
                TweenService:Create(Button, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(18, 18, 25)}):Play()
            end)
            Button.MouseButton1Click:Connect(function()
                pcall(callback)
            end)
        end

        -- 2. إضافة زر تفعيل (Toggle)
        function tabObj:CreateToggle(tglConfig)
            local name = tglConfig.Name or "Toggle"
            local default = tglConfig.Default or false
            local callback = tglConfig.Callback or function() end
            local state = default

            local ToggleFrame = Instance.new("TextButton")
            ToggleFrame.Size = UDim2.new(1, 0, 0, 35)
            ToggleFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 25)
            ToggleFrame.Text = "  " .. name
            ToggleFrame.TextColor3 = Color3.fromRGB(200, 200, 220)
            ToggleFrame.TextSize = 13
            ToggleFrame.Font = Enum.Font.GothamMedium
            ToggleFrame.TextXAlignment = Enum.TextXAlignment.Left
            ToggleFrame.Parent = TabPage

            local tCorner = Instance.new("UICorner")
            tCorner.CornerRadius = UDim.new(0, 6)
            tCorner.Parent = ToggleFrame

            -- المؤشر البصري للـ Toggle
            local Indicator = Instance.new("Frame")
            Indicator.Size = UDim2.fromOffset(36, 18)
            Indicator.Position = UDim2.new(1, -44, 0.5, -9)
            Indicator.BackgroundColor3 = state and Color3.fromRGB(100, 50, 200) or Color3.fromRGB(35, 35, 45)
            Indicator.Parent = ToggleFrame

            local iCorner = Instance.new("UICorner")
            iCorner.CornerRadius = UDim.new(1, 0)
            iCorner.Parent = Indicator

            local Circle = Instance.new("Frame")
            Circle.Size = UDim2.fromOffset(14, 14)
            Circle.Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
            Circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            Circle.Parent = Indicator

            local cCorner = Instance.new("UICorner")
            cCorner.CornerRadius = UDim.new(1, 0)
            cCorner.Parent = Circle

            ToggleFrame.MouseButton1Click:Connect(function()
                state = not state
                local targetColor = state and Color3.fromRGB(100, 50, 200) or Color3.fromRGB(35, 35, 45)
                local targetPos = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
                
                TweenService:Create(Indicator, TweenInfo.new(0.2), {BackgroundColor3 = targetColor}):Play()
                TweenService:Create(Circle, TweenInfo.new(0.2), {Position = targetPos}):Play()
                
                pcall(callback, state)
            end)
        end

        return tabObj
    end

    return windowObj
end

return ZX
