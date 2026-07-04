local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local Library = loadstring(game:HttpGet(repo .. "Library.lua"))()

local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- Window 만들기
local Window = Library:CreateWindow({
Title = "Word Chain Bot",
Footer = "Full Version",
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
local LeftGroupBox = Tabs.Main:AddLeftGroupbox("Bot Controls", "boxes")
local RightGroupBox = Tabs.Main:AddRightGroupbox("Status", "settings")
local UIGroupBox = Tabs["UI Settings"]:AddLeftGroupbox("UI Settings", "settings")

-- Bot State
local BotState = {
AutoPlay = false,
AttackMode = true,
Delay = 1.5,
LastWord = "",
WordCount = 0
}

-- [[ 모든 단어 데이터베이스 ]]
local AttackWords = {
    ["가"] = "가륨", ["나"] = "나트륨", ["다"] = "다이뮤늄", ["라"] = "라듐", ["마"] = "마그네슘",
    ["바"] = "바륨", ["사"] = "사마륨", ["아"] = "아르곤", ["자"] = "자일렌", ["차"] = "차륨",
    ["카"] = "카드뮴", ["타"] = "타이타늄", ["파"] = "파라듐", ["하"] = "하프늄",
    ["거"] = "거버늄", ["너"] = "네오늄", ["더"] = "더뮴", ["러"] = "러더포듐", ["머"] = "머큐리",
    ["버"] = "버나듐", ["서"] = "서마륨", ["어"] = "어릴륨", ["여"] = "여테륨", ["저"] = "저나튬",
    ["제"] = "제논", ["지"] = "지르코늄", ["치"] = "치타늄", ["키"] = "키스", ["히"] = "히터",
    ["노"] = "노벨륨", ["도"] = "도늄", ["루"] = "루테늄", ["리"] = "리튬", ["메"] = "메이틀네륨",
    ["보"] = "보륨", ["세"] = "세슘", ["에"] = "에르븀", ["이"] = "이빰", ["헬"] = "헬륨",
    ["칼"] = "칼륨", ["프"] = "프랑슘", ["우"] = "우라늄", ["플"] = "플루토늄", ["알"] = "알루미늄",
    ["스"] = "스트론튬", ["탈"] = "탈륨", ["베"] = "베릴륨"
}

local GeneralWords = {
    ["가"] = {"가위", "가방", "가마솥", "가죽", "가슴", "가구", "가을", "가로등", "가락지", "가오리", "가새", "가족", "가시"},
    ["나"] = {"나무", "나라", "나비", "나침반", "나팔", "나룻배", "나팔꽃", "낙지", "나무늘보", "나사"},
    ["다"] = {"다리", "다람쥐", "다이아", "다리미", "다시마", "단풍나무", "다이아몬드"},
    ["라"] = {"라디오", "라면", "라이터", "라일락", "라벤더", "라푼젤"},
    ["마"] = {"마차", "마을", "마이크", "마술사", "마가린", "마늘", "마중", "마라톤"},
    ["바"] = {"바다", "바지", "바구니", "바이올린", "바나나", "바늘", "바람", "박쥐"},
    ["사"] = {"사자", "사과", "사다리", "사랑", "사무실", "사탕", "사슴"},
    ["아"] = {"아버지", "아기", "아이스크림", "아파트", "아침", "아마", "아궁이", "아카시아"},
    ["자"] = {"자전거", "자석", "자라", "자장면", "자유", "자두", "자수정"},
    ["차"] = {"차표", "차가운물", "차고", "차돌박이", "차례", "차장", "차나무", "차력사"},
    ["카"] = {"카메라", "카트", "카레", "카네이션", "카세트", "카누"},
    ["타"] = {"타이어", "타조", "타이머", "타자기", "타악기", "타워", "타이거"},
    ["파"] = {"파도", "파리", "파스타", "파일", "파인애플", "파티"},
    ["하"] = {"하늘", "하루", "하프", "하마", "하이브리드", "하수구"},
    ["제"] = {"제비", "제주도", "제기", "제품", "제자", "제발", "제일", "제목", "제자리", "제사", "제안", "제출", "제과", "제빵", "제철", "제대", "제비꽃", "제도", "제의", "제복"},
    ["오"] = {"오렌지", "오늘", "오이", "오후", "오빠"},
    ["우"] = {"우주", "우산", "우유", "우리", "우체국"},
    ["유"] = {"유리", "유치원", "유령", "유튜브"},
    ["의"] = {"의자", "의사", "의미", "의견"},
    ["에"] = {"에어컨", "에너지", "에스컬레이터"},
    ["인"] = {"인형", "인간", "인터넷", "인천"},
    ["일"] = {"일본", "일기", "일회용"},
    ["장"] = {"장갑", "장미", "장난감", "장사"},
    ["재"] = {"재미", "재료", "재활용"},
    ["저"] = {"저녁", "저수지", "저금통"},
    ["전"] = {"전화", "전기", "전쟁", "전구"},
    ["점"] = {"점심", "점프", "점토"},
    ["정"] = {"정원", "정보", "정글", "정말"},
    ["조"] = {"조끼", "조명", "조용함", "조건"},
    ["종"] = {"종이", "종소리", "종말"},
    ["주"] = {"주스", "주말", "주방", "주차"},
    ["준"] = {"준비", "준수", "준우승"},
    ["중"] = {"중국", "중심", "중요", "중간"},
    ["즉"] = {"즉석", "즉시"},
    ["증"] = {"증가", "증명", "증거"},
    ["직"] = {"직장", "직업", "직접"},
    ["진"] = {"진주", "진실", "진행", "진짜"},
    ["질"] = {"질문", "질병", "질서"},
    ["짐"] = {"짐승", "짐작"},
    ["초"] = {"초콜릿", "초등", "초원", "초밥"},
    ["촌"] = {"촌장", "촌락", "촌수"},
    ["총"] = {"총리", "총각", "총점"},
    ["추"] = {"추억", "추위", "추가", "추석"},
    ["축"] = {"축구", "축제", "축소", "축복"},
    ["춘"] = {"춘향", "춘절", "춘천"},
    ["출"] = {"출근", "출발", "출생", "출입"},
    ["충"] = {"충격", "충성", "충전", "충돌"},
    ["취"] = {"취미", "취소", "취업", "취급"},
    ["측"] = {"측면", "측정", "측근"},
    ["침"] = {"침대", "침묵", "침략"},
    ["친"] = {"친구", "친절", "친척", "친환경"},
    ["칩"] = {"칩거", "칩셋"},
    ["캄"] = {"캄보디아"},
    ["캐"] = {"캐릭터", "캐나다", "캐비어"},
    ["커"] = {"커피", "커튼", "커리어"},
    ["컨"] = {"컨트롤", "컨디션"},
    ["켄"] = {"켄터키"},
    ["코"] = {"코끼리", "코트", "코미디", "코스"},
    ["콘"] = {"콘서트", "콘솔", "콘센트"},
    ["콜"] = {"콜라", "콜로세움"},
    ["크"] = {"크리스마스", "크레인", "크림"},
    ["큰"] = {"큰손", "큰길", "큰절"},
    ["클"] = {"클래식", "클럽", "클라이머"},
    ["키"] = {"키위", "키보드", "키스"},
    ["탁"] = {"탁구", "탁자", "탁월"},
    ["탄"] = {"탄소", "탄력", "탄성"},
    ["탈"] = {"탈출", "탈락", "탈색"},
    ["탐"] = {"탐험", "탐정", "탐욕"},
    ["태"] = {"태양", "태극", "태풍", "태국"},
    ["택"] = {"택시", "택배", "택트"},
    ["터"] = {"터미널", "터키", "터널"},
    ["테"] = {"테니스", "테마", "테러", "테이블"},
    ["텔"] = {"텔레비전", "텔레토비"},
    ["토"] = {"토끼", "토마토", "토론", "토요일"},
    ["통"] = {"통증", "통학", "통로", "통장"},
    ["투"] = {"투명", "투표", "투석기"},
    ["트"] = {"트럭", "트위터", "트리", "트로피"},
    ["틀"] = {"틀니", "틀림"},
    ["판"] = {"판매", "판결", "판단", "판사"},
    ["팔"] = {"팔뚝", "팔찌", "팔꿈치"},
    ["패"] = {"패션", "패배", "패치"},
    ["퍼"] = {"퍼센트", "퍼즐"},
    ["펜"] = {"펜치", "펜스"},
    ["폐"] = {"폐허", "폐기", "폐업"},
    ["포"] = {"포도", "포켓몬", "포스터"},
    ["폭"] = {"폭력", "폭발", "폭우"},
    ["표"] = {"표정", "표시", "표지", "표현"},
    ["푸"] = {"푸른", "푸드"},
    ["풀"] = {"풀밭", "풀잎"},
    ["품"] = {"품질", "품목", "품위"},
    ["프"] = {"프랑스", "프로그램", "프리"},
    ["학"] = {"학교", "학생", "학력", "학습"},
    ["한"] = {"한국", "한복", "한글", "한강"},
    ["할"] = {"할아버지", "할인", "할당"},
    ["함"] = {"함께", "함수", "함정"},
    ["합"] = {"합격", "합리", "합성"},
    ["항"] = {"항공", "항구", "항의"},
    ["해"] = {"해변", "해바라기", "해외"},
    ["햇"] = {"햇빛", "햇살"},
    ["행"] = {"행복", "행운", "행성"},
    ["향"] = {"향수", "향기", "향상"},
    ["허"] = {"허리", "허용", "허가"},
    ["헌"] = {"헌터", "헌금"},
    ["헤"] = {"헤어", "헤드폰"},
    ["헬"] = {"헬륨", "헬기", "헬리콥터"},
    ["험"] = {"험난", "험악"},
    ["형"] = {"형님", "형태", "형제"},
    ["호"] = {"호랑이", "호텔", "호수"},
    ["혹"] = {"혹시", "혹등고래"},
    ["혼"] = {"혼자", "혼란", "혼합"},
    ["홀"] = {"홀수", "홀리데이"},
    ["홍"] = {"홍차", "홍보", "홍길동"},
    ["화"] = {"화장실", "화이트", "화산"},
    ["확"] = {"확인", "확대", "확실"},
    ["환"] = {"환경", "환영", "환자"},
    ["활"] = {"활동", "활력", "활발"},
    ["회"] = {"회의", "회장", "회원"},
    ["효"] = {"효과", "효율", "효도"},
    ["후"] = {"후드", "후회", "후원"},
    ["훈"] = {"훈련", "훈장"},
    ["휴"] = {"휴대폰", "휴식", "휴지"},
    ["흉"] = {"흉기", "흉내"},
    ["흑"] = {"흑인", "흑자"},
    ["흔"] = {"흔적", "흔들"},
    ["흘"] = {"흘러"},
    ["흠"] = {"흠집"},
    ["흡"] = {"흡연", "흡수"},
    ["힘"] = {"힘들다"},
    ["힌"] = {"힌트"},
    ["힐"] = {"힐링", "힐끗"}
}

-- [[ 두음법칙 ]]
local function applyDueum(char)
    local dueumMap = {
        ["녀"] = "여", ["뇨"] = "요", ["뉴"] = "유", ["니"] = "이",
        ["랴"] = "야", ["려"] = "여", ["례"] = "예", ["료"] = "요", ["류"] = "유", ["리"] = "이",
        ["라"] = "나", ["래"] = "내", ["로"] = "노", ["뢰"] = "뇌", ["루"] = "누", ["르"] = "느"
    }
    return dueumMap[char] or char
end

-- [[ 메시지 전송 ]]
local function sendChatMessage(message)
    task.spawn(function()
        if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
            local generalChannel = TextChatService:FindFirstChild("RBXGeneral", true)
            if generalChannel and generalChannel:IsA("TextChannel") then 
                generalChannel:SendAsync(message) 
            end
        else
            local sayMessageRequest = ReplicatedStorage:FindFirstChild("SayMessageRequest", true)
            if sayMessageRequest and sayMessageRequest:IsA("RemoteEvent") then 
                sayMessageRequest:FireServer(message, "All") 
            end
        end
    end)
end

-- [[ 단어 처리 ]]
local function processWordChain(word)
    if not BotState.AutoPlay then return end
    local lastChar = string.sub(word, -3)
    if not lastChar or lastChar == "" then return end
    local targetChar = applyDueum(lastChar)
    local selectedWord = nil
    
    if BotState.AttackMode then 
        selectedWord = AttackWords[targetChar] 
    end
    
    if not selectedWord then
        local words = GeneralWords[targetChar]
        if words and #words > 0 then 
            selectedWord = words[math.random(1, #words)] 
        end
    end
    
    if selectedWord then
        BotState.LastWord = selectedWord
        BotState.WordCount = BotState.WordCount + 1
        task.wait(BotState.Delay)
        if BotState.AutoPlay then 
            sendChatMessage(selectedWord) 
        end
    end
end

-- [[ 채팅 리스너 ]]
TextChatService.MessageReceived:Connect(function(message)
    if not BotState.AutoPlay then return end
    local sender = message.TextSource
    if sender and sender.UserId ~= LocalPlayer.UserId then
        local cleanText = string.gsub(message.Text, "%s+", "")
        if string.match(cleanText, "[가-힣]+") then 
            processWordChain(cleanText) 
        end
    end
end)

-- [[ UI 요소 ]]

-- Bot Controls (왼쪽)
LeftGroupBox:AddToggle("AutoPlay", {
Text = "자동 끝말잇기",
Default = false,
Callback = function(Value)
BotState.AutoPlay = Value
print(Value and "🟢 AutoPlay ON" or "🔴 AutoPlay OFF")
end,
})

LeftGroupBox:AddToggle("AttackMode", {
Text = "한방 단어 모드",
Default = true,
Callback = function(Value)
BotState.AttackMode = Value
print(Value and "⚔️ Attack Mode ON" or "🛡️ Attack Mode OFF")
end,
})

LeftGroupBox:AddSlider("Delay", {
Text = "딜레이 (초)",
Default = 1.5,
Min = 0.5,
Max = 5.0,
Step = 0.1,
Callback = function(Value)
BotState.Delay = Value
print("⏱️ Delay:", Value, "초")
end,
})

-- Status (오른쪽)
local StatusLabel = RightGroupBox:AddLabel("StatusLabel", {
Text = "🔴 상태: 대기 중",
})

local WordCountLabel = RightGroupBox:AddLabel("WordCountLabel", {
Text = "📝 단어 수: 0",
})

local LastWordLabel = RightGroupBox:AddLabel("LastWordLabel", {
Text = "📌 마지막 단어: 없음",
})

-- UI Settings
UIGroupBox:AddToggle("ShowCursor", {
Text = "커스텀 커서 표시",
Default = true,
Callback = function(Value)
Window:SetCustomCursor(Value)
print("🖱️ Custom Cursor:", Value and "ON" or "OFF")
end,
})

UIGroupBox:AddDropdown("NotifySide", {
Text = "알림 위치",
Default = "Right",
Options = {"Left", "Right", "Top", "Bottom"},
Callback = function(Value)
Window:SetNotifySide(Value)
print("📢 Notify Side:", Value)
end,
})

-- [[ 상태 업데이트 ]]
task.spawn(function()
    while true do 
        task.wait(1)
        local statusText = BotState.AutoPlay and "🟢 실행 중" or "🔴 대기 중"
        Library:UpdateLabel("StatusLabel", statusText)
        Library:UpdateLabel("WordCountLabel", "📝 단어 수: " .. BotState.WordCount)
        Library:UpdateLabel("LastWordLabel", "📌 마지막 단어: " .. (BotState.LastWord ~= "" and BotState.LastWord or "없음"))
    end
end)

print("✅ Word Chain Bot Full Version Loaded!")
print("📚 총 단어 수:", #GeneralWords + #AttackWords)
