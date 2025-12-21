if arg[2] == "debug" then
    require("lldebugger").start()
end


local Class = require("src/libraries/class")

local Canvas = require("src/canvas")

local Cymbal = Class{}
local Drum = Class{}
local DrumKit = Class{}
local DrumStick = Class{}
local Hardware = Class{}
local Player = Class{}


function Player:init()
end


function DrumStick:init()
end


function DrumKit:init(screen)
    self.screen = screen
    self.x = 80
    self.y = 76

    self.hardware_crash1_stand = Hardware(self.screen, self.x + 13, self.y - 6, 0, 1, 'drumkit_1', {1, 1})
    self.cymbal_crash1 = Cymbal(self.screen, self.x + 13.25, self.y - 12, 340, 1, 'drumkit_1', {2, 2})

    self.hardware_snare_stand = Hardware(self.screen, self.x + 8, self.y - 6, 0, 1, 'drumkit_1', {1, 4})
    self.drum_snare = Drum(self.screen, self.x + 8, self.y - 1, 0, 1, 'drumkit_1', {2, 3})

    self.drum_tom1 = Drum(self.screen, self.x + 3, self.y - 5, 350, 1, 'drumkit_1', {3, 3})
    self.drum_kick = Drum(self.screen, self.x + 1, self.y, 0, 1, 'drumkit_1', {4, 3})
    self.drum_tom2 = Drum(self.screen, self.x - 6, self.y, 0, 1, 'drumkit_1', {1, 3})

    self.hardware_hihat_stand = Hardware(self.screen, self.x + 11, self.y - 6, 0, 1, 'drumkit_1', {4, 1})
    self.cymbal_hihat_bottom = Cymbal(self.screen, self.x + 11, self.y - 5, 0, 1, 'drumkit_1', {3, 2})
    self.cymbal_hihat_top = Cymbal(self.screen, self.x + 11, self.y - 7, 0, 1, 'drumkit_1', {4, 2})

    self.hardware_ride_stand = Hardware(self.screen, self.x - 9, self.y - 6, 0, 1, 'drumkit_1', {3, 1})
    self.cymbal_ride = Cymbal(self.screen, self.x - 9.25, self.y - 5, 5, 1, 'drumkit_1', {1, 2})

    self.hardware_crash2_stand = Hardware(self.screen, self.x - 11, self.y - 6, 0, 1, 'drumkit_1', {2, 1})
    self.cymbal_crash2 = Cymbal(self.screen, self.x - 11.25, self.y - 10, 20, 1, 'drumkit_1', {2, 2})
end


function DrumKit:draw(screen)
    self.hardware_crash1_stand:draw()
    self.cymbal_crash1:draw()

    self.hardware_hihat_stand:draw()
    self.cymbal_hihat_bottom:draw()
    self.cymbal_hihat_top:draw()

    self.hardware_snare_stand:draw()
    self.drum_snare:draw()

    self.drum_tom1:draw()
    self.drum_kick:draw()
    self.drum_tom2:draw()

    self.hardware_ride_stand:draw()
    self.cymbal_ride:draw()

    self.hardware_crash2_stand:draw()
    self.cymbal_crash2:draw()
end


function Drum:init(screen, x, y, angle, vel_amount, sprite_name, sprite_coords)
    self.screen = screen
    self.x = x
    self.y = y
    self.angle = angle
    self.vel_amount = vel_amount
    self.sprite_name = sprite_name
    self.sprite_coords = sprite_coords
end


function Drum:draw()
    self.screen:draw_static_sprite(self.sprite_name, self.sprite_coords, self.x, self.y, self.angle, 1, 0, true, false)
end


function Hardware:init(screen, x, y, angle, vel_amount, sprite_name, sprite_coords)
    self.screen = screen
    self.x = x
    self.y = y
    self.angle = angle
    self.vel_amount = vel_amount
    self.sprite_name = sprite_name
    self.sprite_coords = sprite_coords
end


function Hardware:draw()
    self.screen:draw_static_sprite(self.sprite_name, self.sprite_coords, self.x, self.y, self.angle, 1, 0, true, false)
end


function Cymbal:init(screen, x, y, angle, vel_amount, sprite_name, sprite_coords)
    self.screen = screen
    self.x = x
    self.y = y
    self.angle = angle
    self.vel_amount = vel_amount
    self.sprite_name = sprite_name
    self.sprite_coords = sprite_coords
end


function Cymbal:draw()
    self.screen:draw_static_sprite(self.sprite_name, self.sprite_coords, self.x, self.y, self.angle, 1, 0, true, false)
end



function love.load()
    -- love.mouse.setVisible(false)
    screen = Canvas()

    ScreenWidth, ScreenHeight = love.window.getDesktopDimensions()
    ScreenWidth = ScreenWidth * 0.8
    ScreenHeight = math.floor(ScreenWidth / 1.77777)
    ScreenScale = ScreenWidth/160

    drum_kit = DrumKit(screen)

    love.window.setTitle("Crash Course")
    love.window.setMode(ScreenWidth, ScreenHeight, {fullscreen=false, vsync=true, resizable=false, msaa=4})

    love.graphics.setBackgroundColor(125 / 255, 173 / 255, 200 / 255)
end


function love.draw()
    screen:draw(ScreenScale)
    drum_kit:draw()
end


local love_errorhandler = love.errorhandler
function love.errorhandler(msg)
    if lldebugger then
        error(msg, 2)
    else
        return love_errorhandler(msg)
    end
end
