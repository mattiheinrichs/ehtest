-- Auto WebSocket Test + GUI Overlay
local Drawing = Drawing or Drawing.new

-- GUI Elements
local status = Drawing.new("Text")
status.Size = 24
status.Position = Vector2.new(20, 20)
status.Color = Color3.new(1, 1, 0)
status.Outline = true
status.Font = 2
status.Text = "WS Test läuft..."

local log1 = Drawing.new("Text")
log1.Size = 20
log1.Position = Vector2.new(20, 50)
log1.Color = Color3.new(1,1,1)
log1.Outline = true
log1.Font = 2
log1.Text = "1: Starte..."

local log2 = Drawing.new("Text")
log2.Size = 20
log2.Position = Vector2.new(20, 75)
log2.Color = Color3.new(1,1,1)
log2.Outline = true
log2.Font = 2
log2.Text = "2: -"

local log3 = Drawing.new("Text")
log3.Size = 20
log3.Position = Vector2.new(20, 100)
log3.Color = Color3.new(1,1,1)
log3.Outline = true
log3.Font = 2
log3.Text = "3: -"

-- Auto-Test (wie dein Print-Script)
spawn(function()
    log1.Text = "Teste WebSocket.connect..."
    
    local testUrl = "wss://echo.websocket.org"
    local testMsg = "Auto-Test: " .. tostring(os.time())
    
    local success, ws = pcall(function()
        return WebSocket.connect(testUrl)
    end)
    
    if success and ws then
        status.Text = "STATUS: VERBUNDEN ✓"
        status.Color = Color3.new(0, 1, 0)
        log1.Text = "✓ Connect OK!"
        log2.Text = "ws: " .. type(ws)
        
        -- OnMessage
        ws.OnMessage:Connect(function(msg)
            log3.Text = "← ECHO: " .. tostring(msg)
            status.Text = "ECHO OK! (5s → Close)"
        end)
        
        -- OnClose
        ws.OnClose:Connect(function(code, reason)
            log3.Text = "→ Closed: " .. tostring(code)
            status.Color = Color3.new(1, 0.5, 0)
        end)
        
        -- Test senden
        wait(1)
        local sendOk = pcall(function()
            ws:Send(testMsg)
        end)
        log2.Text = "→ Send: " .. (sendOk and "OK" or "FAIL")
        
        wait(5)
        pcall(function() ws:Close() end)
        
    else
        status.Text = "STATUS: FEHLER ✗"
        status.Color = Color3.new(1, 0, 0)
        log1.Text = "Connect: " .. tostring(ws)
        log2.Text = "Syntax? Executor?"
    end
end)

log3.Text = "Auto-Test läuft... (oben links)"
