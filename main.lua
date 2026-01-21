-- Fullscreen Rot/Grün WS-Test (automatisch!)
local quad = Drawing.new("Quad")
quad.PointA = Vector2.new(0, 0)
quad.PointB = Vector2.new(1920, 0)
quad.PointC = Vector2.new(1920, 1080)
quad.PointD = Vector2.new(0, 1080)
quad.Color = Color3.new(1, 0, 0)  -- ROT standard
quad.Thickness = 5
quad.Transparency = 0.3
quad.Filled = true

local statusText = Drawing.new("Text")
statusText.Size = 80
statusText.Position = Vector2.new(960, 500)
statusText.Color = Color3.new(1,1,1)
statusText.Center = true
statusText.Outline = true
statusText.Font = 3
statusText.Text = "TESTET..."

-- Auto-Test
spawn(function()
    local success, ws = pcall(WebSocket.connect, "wss://echo.websocket.org")
    
    if success and ws then
        quad.Color = Color3.new(0, 1, 0)  -- GRÜN!
        statusText.Text = "WS OK ✓"
        
        ws.OnMessage:Connect(function(msg)
            statusText.Text = "ECHO OK!"
        end)
        
        ws.OnClose:Connect(function()
            quad.Color = Color3.new(1, 0.5, 0)
        end)
        
        wait(1)
        ws:Send("Test")
        
    else
        quad.Color = Color3.new(1, 0, 0)  -- ROT
        statusText.Text = "WS FAIL ✗"
    end
    
    wait(10)
    quad.Visible = false  -- Nach 10s weg
end)
