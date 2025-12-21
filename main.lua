if arg[2] == "debug" then
    require("lldebugger").start()
end


local Canvas = require("src/canvas")
local DrumKit = require("src/drumkit")


function love.load()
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


function love.update()
    DRUM_KIT:update()
end


function love.draw()
    SCREEN:draw(ScreenScale)
    DRUM_KIT:draw()
end


function love.keypressed(key)
    if key == 'space' then
        DRUM_KIT.drum_kick:trigger()
    elseif key == 'a' then
        DRUM_KIT.drum_snare:trigger()
    elseif key == 's' then
        DRUM_KIT.drum_tom1:trigger()
    elseif key == 'd' then
        DRUM_KIT.drum_tom2:trigger()

    elseif key == 'j' then
        DRUM_KIT.cymbal_crash1:trigger()
    elseif key == 'k' then
        DRUM_KIT.cymbal_hihat_top:trigger()
    elseif key == 'l' then
        DRUM_KIT.cymbal_ride:trigger()
    elseif key == ';' then
        DRUM_KIT.cymbal_crash2:trigger()
    end
end


local love_errorhandler = love.errorhandler
function love.errorhandler(msg)
    if lldebugger then
        error(msg, 2)
    else
        return love_errorhandler(msg)
    end
end
