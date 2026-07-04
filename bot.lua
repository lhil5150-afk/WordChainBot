/* STREAMING_CHUNK:Initializing libraries and core bot state... */
local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()

local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local BotState = {
AutoPlay = false,
AttackMode = true,
Delay = 1.5,
LastWord = "",
WordCount = 0
}

/* STREAMING_CHUNK:Defining word databases and logic functions... */
local AttackWords = {
["가"] = "가륨", ["나"] = "나트륨", ["다"] = "다이뮤늄", ["라"] = "라듐", ["마"] = "마그네슘",
["바"] = "바륨", ["사"] = "사마륨", ["아"] = "아르곤", ["자"] = "자일렌", ["차"] = "차륨",
["카"] = "카드뮴", ["타"] = "타이타늄", ["파"] = "파라듐", ["하"] = "하프늄",
["거"] = "거버늄", ["너"] = "네오늄", ["더"] = "더뮴", ["러"] = "러더포듐", ["머"] = "머큐리",
["버"] = "버나듐", ["서"] = "서마륨", ["어"] = "어릴륨", ["여"] = "여테륨", ["저"] = "저나튬",
["제"] = "제논", ["지"] = "지르코늄", ["치"] = "치타늄", ["키"] = "키스", ["히"] = "히터"
}

local GeneralWords = {
["가"] = {"가위", "가방", "가마솥", "가죽", "가슴", "가구"},
["나"] = {"나무", "나라", "나비", "나침반", "나팔"},
["다"] = {"다리", "다람쥐", "다이아", "다리미", "다큐"},
["라"] = {"라디오", "라면", "라이터", "라일락", "라푼젤"},
["마"] = {"마차", "마을", "마이크", "마술사", "마가린"},
["바"] = {"바다", "바지", "바구니", "바이올린", "바나나"},
["사"] = {"사자", "사과", "사다리", "사랑", "사무실"},
["아"] = {"아버지", "아기", "아이스크림", "아파트", "아침"},
["자"] = {"자전거", "자석", "자라", "자장면", "자유"}
}

local function applyDueum(word)
local lastChar = string.sub(word, -3)
local dueumMap = {
["녀"] = "여", ["뇨"] = "요", ["뉴"] = "유", ["니"] = "이",
["랴"] = "야", ["려"] = "여", ["례"] = "예", ["료"] = "요", ["류"] = "유", ["리"] = "이",
["라"] = "나", ["래"] = "내", ["로"] = "노", ["뢰"] = "뇌", ["루"] = "누", ["르"] = "느"
}
return dueumMap[lastChar] or lastChar
end

local function sendChatMessage(message)
task.spawn(function()
if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
local generalChannel = TextChatService:FindFirstChild("RBXGeneral", true)
if generalChannel and generalChannel:IsA("TextChannel") then generalChannel:SendAsync(message) end
else
local sayMessageRequest = ReplicatedStorage:FindFirstChild("SayMessageRequest", true)
if sayMessageRequest and sayMessageRequest:IsA("RemoteEvent") then sayMessageRequest:FireServer(message, "All") end
end
end)
end

/* STREAMING_CHUNK:Configuring bot processing and chat listener... */
local function processWordChain(word)
if not BotState.AutoPlay then return end
local lastChar = string.sub(word, -3)
if not lastChar or lastChar == "" then return end
local targetChar = applyDueum(lastChar)
local selectedWord = nil
if BotState.AttackMode then selectedWord = AttackWords[targetChar] end
if not selectedWord then
local words = GeneralWords[targetChar]
if words and #words > 0 then selectedWord = words[math.random(1, #words)] end
end
if selectedWord then
BotState.LastWord = selectedWord
BotState.WordCount = BotState.WordCount + 1
task.wait(BotState.Delay)
if BotState.AutoPlay then sendChatMessage(selectedWord) end
end
end

TextChatService.MessageReceived:Connect(function(message)
if not BotState.AutoPlay then return end
local sender = message.TextSource
if sender and sender.UserId ~= LocalPlayer.UserId then
local cleanText = string.gsub(message.Text, "%s+", "")
if string.match(cleanText, "[가-힣]+") then processWordChain(cleanText) end
end
end)

/* STREAMING_CHUNK:Setting up the UI with Obsidian library... */
local Window = Library:CreateWindow({ Title = "Word Chain Bot", Footer = "Integration V1", Icon = 95816097006870, NotifySide = "Right" })
local Tabs = { Main = Window:AddTab("Main", "user"), Settings = Window:AddTab("Settings", "settings") }
local LeftGroup = Tabs.Main:AddLeftGroupbox("Bot Controls", "boxes")
local StatusGroup = Tabs.Settings:AddRightGroupbox("Status", "info")

LeftGroup:AddToggle("AutoPlay", { Text = "Enable Auto-Play", Default = false, Callback = function(v) BotState.AutoPlay = v end })
LeftGroup:AddToggle("AttackMode", { Text = "Attack Mode", Default = true, Callback = function(v) BotState.AttackMode = v end })
LeftGroup:AddSlider("Delay", { Text = "Delay (s)", Default = 1.5, Min = 0.5, Max = 5.0, Step = 0.1, Callback = function(v) BotState.Delay = v end })

StatusGroup:AddLabel("Status", { Text = "Ready" })
task.spawn(function()
while true do task.wait(1)
Library:UpdateLabel("Status", "Words Found: " .. BotState.WordCount .. " | Last: " .. BotState.LastWord)
end
end)