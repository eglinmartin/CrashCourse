if arg[2] == "debug" then
    require("lldebugger").start()
end


local Canvas = require("src/canvas")
local DrumKit = require("src/drumkit")


function love.load()
    -- love.mouse.setVisible(false)
    SCREEN = Canvas()

    ScreenWidth, ScreenHeight = love.window.getDesktopDimensions()
    ScreenWidth = ScreenWidth * 0.8
    ScreenHeight = math.floor(ScreenWidth / 1.77777)
    ScreenScale = ScreenWidth/160

    DRUM_KIT = DrumKit(SCREEN)

    love.window.setTitle("Crash Course")
    love.window.setMode(ScreenWidth, ScreenHeight, {fullscreen=false, vsync=true, resizable=false, msaa=4})

    love.graphics.setBackgroundColor(125 / 255, 173 / 255, 200 / 255)
end


function love.draw()
    SCREEN:draw(ScreenScale)
    DRUM_KIT:draw()
end


local love_errorhandler = love.errorhandler
function love.errorhandler(msg)
    if lldebugger then
        error(msg, 2)
    else
        return love_errorhandler(msg)
    end
end
