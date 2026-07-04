-- Random Joke Generator using JokeAPI
-- Supports English and Korean jokes

local JokeGenerator = {}

-- Configuration
local API_URL = "https://v2.jokeapi.dev/joke/Any?format=json&safe-mode"
local KOREAN_API_URL = "https://korean-joke-api.herokuapp.com/random"

-- Function to fetch a random English joke
function JokeGenerator:getEnglishJoke()
    local success, response = pcall(function()
        return game:HttpGet(API_URL)
    end)
    
    if not success then
        return nil, "Failed to fetch joke"
    end
    
    local httpService = game:GetService("HttpService")
    local decodedData = httpService:JSONDecode(response)
    
    if decodedData.error then
        return nil, "Error from API: " .. tostring(decodedData.error)
    end
    
    if decodedData.type == "single" then
        return decodedData.joke
    else
        -- Two-part joke (setup + delivery)
        return decodedData.setup .. "\n" .. decodedData.delivery
    end
end

-- Function to fetch a random Korean joke
function JokeGenerator:getKoreanJoke()
    local success, response = pcall(function()
        return game:HttpGet(KOREAN_API_URL)
    end)
    
    if not success then
        return nil, "Failed to fetch Korean joke"
    end
    
    local httpService = game:GetService("HttpService")
    local decodedData = httpService:JSONDecode(response)
    
    if decodedData and decodedData.joke then
        return decodedData.joke
    else
        return nil, "Invalid response format"
    end
end

-- Function to get a random joke (English or Korean)
function JokeGenerator:getRandomJoke(language)
    language = language or "english"
    
    if language == "korean" then
        return self:getKoreanJoke()
    else
        return self:getEnglishJoke()
    end
end

-- Function to display joke in chat
function JokeGenerator:sendJokeToChat(language)
    language = language or "english"
    
    local joke, error = self:getRandomJoke(language)
    
    if not joke then
        print("Error: " .. (error or "Unknown error"))
        return false
    end
    
    -- Send to chat
    local TextChatService = game:GetService("TextChatService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    
    if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        local generalChannel = TextChatService:FindFirstChild("RBXGeneral", true)
        if generalChannel and generalChannel:IsA("TextChannel") then
            generalChannel:SendAsync(joke)
        end
    else
        local sayMessageRequest = ReplicatedStorage:FindFirstChild("SayMessageRequest", true)
        if sayMessageRequest and sayMessageRequest:IsA("RemoteEvent") then
            sayMessageRequest:FireServer(joke, "All")
        end
    end
    
    print("Joke sent: " .. joke)
    return true
end

-- Usage Examples:
-- local joke = JokeGenerator:getRandomJoke("english")
-- print(joke)
-- JokeGenerator:sendJokeToChat("korean")

return JokeGenerator