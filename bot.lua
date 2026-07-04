local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()

-- Window 만들기
local Window = Library:CreateWindow({
Title = "mspaint",
Footer = "version: example",
Icon = 95816097006870,
NotifySide = "Right",
ShowCustomCursor = true,
})

-- Tab 만들기
local Tabs = {
Main = Window:AddTab("Main", "user"),
["UI Settings"] = Window:AddTab("UI Settings", "settings"),
}

-- GroupBox 만들기
local LeftGroupBox = Tabs.Main:AddLeftGroupbox("Groupbox", "boxes")

-- UI 요소 추가
LeftGroupBox:AddToggle("MyToggle", {
Text = "Toggle",
Default = true,
Callback = function(Value)
print("Changed to:", Value)
end,
})