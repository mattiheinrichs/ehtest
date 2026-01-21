-- MOBILE WS TEST (Chat + Console)
local HttpService = game:GetService("HttpService")

-- Chat-Meldung senden (sichtbar auf JEDDEM Executor)
local function chatMsg(text, color)
    game.StarterGui:SetCore("ChatMakeSystemMessage", {
        Text = "[WS-TEST] " .. text,
        Color = color or Color3.new(1,1,1),
        FontSize = 22
    })
end

chatMsg("🧪 WebSocket Test startet...", Color3.new(1,1,0))

local testUrl = "wss://echo.websocket.org"
local testMsg = "Handy-Test"

print("=== WS TEST (Handy) ===")

-- Test 1: WebSocket
local success1, ws = pcall(WebSocket.connect, testUrl)
if success1 and ws then
    chatMsg("🟢 WebSocket.connect OK!", Color3.new(0,1,0))
    print("✓ WebSocket.connect → VERBUNDEN!")
    
    ws.OnMessage:Connect(function(msg)
        chatMsg("📨 Echo: " .. tostring(msg):sub(1,50), Color3.new(0,1,1))
        print("Echo: " .. tostring(msg))
    end)
    
    wait(1)
    ws:Send(testMsg)
    print("→ Send: " .. testMsg)
    
else
    chatMsg("🔴 WebSocket FAIL: " .. tostring(ws), Color3.new(1,0,0))
    print("✗ WebSocket: " .. tostring(ws))
end

-- Test 2: HttpService (Fallback für Mobile)
chatMsg("🔄 Teste HttpService...", Color3.new(1,1,0))
local success2 = pcall(function()
    local res = HttpService:GetAsync("https://httpbin.org/get")
    return res
end)

if success2 then
    chatMsg("🟢 HttpService OK (für Server perfekt!)", Color3.new(0,1,0))
    print("✓ HttpService OK")
else
    chatMsg("🔴 HttpService FAIL", Color3.new(1,0,0))
    print("✗ HttpService FAIL")
end

chatMsg("✅ Test fertig! (Chat unten anschauen)", Color3.new(0,1,0))
print("=== TEST ENDE ===")
