-- Mobile WebSocket Test (Chat-Output, kein Drawing!)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local testUrl = "wss://echo.websocket.org"
local testMsg = "Mobile Test: " .. tick()

print("=== MOBILE WS TEST ===")
print("Executor: " .. (getexecutorname and getexecutorname() or "Unbekannt"))

-- Test WebSocket.connect
local success, ws = pcall(function()
    return WebSocket.connect(testUrl)
end)

if success and ws then
    game.StarterGui:SetCore("ChatMakeSystemMessage", {
        Text = "🟢 WS VERBUNDEN! (dein Executor unterstützt WebSocket)",
        Color = Color3.new(0,1,0),
        Font = 3,
        FontSize = 24
    })
    
    ws.OnMessage:Connect(function(msg)
        game.StarterGui:SetCore("ChatMakeSystemMessage", {
            Text = "📨 ECHO: " .. tostring(msg),
            Color = Color3.new(0,1,1),
            FontSize = 20
        })
    end)
    
    wait(1)
    ws:Send(testMsg)
    
else
    game.StarterGui:SetCore("ChatMakeSystemMessage", {
        Text = "🔴 WS FAIL: " .. tostring(ws) .. "\n(Delta/ArceusX? → HTTP fallback!)",
        Color = Color3.new(1,0,0),
        Font = 3,
        FontSize = 24
    })
end

print("Fertig. Schaue in CHAT für Status!")
