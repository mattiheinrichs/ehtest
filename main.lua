print("=== Öffentlicher WebSocket Test startet ===")

local testUrl = "wss://echo.websocket.org"  -- Public Echo Server
local testMsg = "Test vom Roblox Executor: " .. tostring(os.time())

-- Teste WebSocket.connect (deine funktionierende API!)
print("\nTeste WebSocket.connect mit "..testUrl.."...")
local success, ws = pcall(function()
    return WebSocket.connect(testUrl)
end)

if success and ws and type(ws) ~= "string" then
    print("WebSocket.connect → VERBUNDEN!")
    
    -- OnMessage
    local msgHandler = ws.OnMessage:Connect(function(msg)
        print("WebSocket.connect ← ECHO empfangen: "..tostring(msg))
        msgHandler:Disconnect()
    end)
    
    -- OnClose  
    ws.OnClose:Connect(function(code, reason)
        print("WebSocket.connect → GESCHLOSSEN (Code: "..tostring(code)..")")
    end)
    
    -- Send nach 1s
    wait(1)
    local sendSuccess = pcall(function()
        ws:Send(testMsg)
    end)
    
    print("WebSocket.connect → Nachricht gesendet!")
    wait(5)  -- Echo warten
    pcall(function() ws:Close() end)
    
else
    print("WebSocket.connect → FEHLER: "..tostring(ws))
end

print("\n=== Test Ende ===")
