local Class = require("src/libraries/class")

local DrumKit = Class{}
local DrumKitItem = Class{}


ItemType = {
    DRUM = 1,
    CYMBAL = 2,
    HARDWARE = 3
}


ItemName = {
    KICK = 'kick drum',
    SNARE = 'snare drum',
    TOM1 = 'rack tom',
    TOM2 = 'floor tom',
    HIHAT = 'hi-hat',
    RIDE = 'ride',
    CRASH1 = 'crash 1',
    CRASH2 = 'crash 2',
    COWBELL = 'cowbell'
}


function DrumKit:init(screen)
    self.screen = screen
    self.x = 79
    self.y = 75

    self.hardware_crash1_stand = DrumKitItem(self.screen, nil, ItemType.HARDWARE, self.x + 13, self.y - 6, 0, 1, 'drumkit_1', {1, 1})
    self.cymbal_crash1 = DrumKitItem(self.screen, ItemName.CRASH1, ItemType.CYMBAL, self.x + 13.25, self.y - 12, 340, 20, 'drumkit_1', {2, 2})

    self.hardware_snare_stand = DrumKitItem(self.screen, nil, ItemType.HARDWARE, self.x + 8, self.y - 6, 0, 1, 'drumkit_1', {1, 4})
    self.drum_snare = DrumKitItem(self.screen, ItemName.SNARE, ItemType.DRUM, self.x + 8, self.y - 1, 0, 2, 'drumkit_1', {2, 3})

    self.drum_tom1 = DrumKitItem(self.screen, ItemName.TOM1, ItemType.DRUM, self.x + 3, self.y - 5, 350, 2, 'drumkit_1', {3, 3})
    self.drum_kick = DrumKitItem(self.screen, ItemName.KICK, ItemType.DRUM, self.x + 1, self.y, 0, 1, 'drumkit_1', {4, 3})
    self.drum_tom2 = DrumKitItem(self.screen, ItemName.TOM2, ItemType.DRUM, self.x - 6, self.y, 0, 2, 'drumkit_1', {1, 3})

    self.hardware_hihat_stand = DrumKitItem(self.screen, nil, ItemType.HARDWARE, self.x + 11, self.y - 6, 0, 1, 'drumkit_1', {4, 1})
    self.cymbal_hihat_bottom = DrumKitItem(self.screen, nil, ItemType.HARDWARE, self.x + 11, self.y - 5, 0, 1, 'drumkit_1', {3, 2})
    self.cymbal_hihat_top = DrumKitItem(self.screen, ItemName.HIHAT, ItemType.CYMBAL, self.x + 11, self.y - 7, 0, 10, 'drumkit_1', {4, 2})

    self.hardware_ride_stand = DrumKitItem(self.screen, nil, ItemType.HARDWARE, self.x - 9, self.y - 6, 0, 1, 'drumkit_1', {3, 1})
    self.cymbal_ride = DrumKitItem(self.screen, ItemName.RIDE, ItemType.CYMBAL, self.x - 9.25, self.y - 5, 5, -7, 'drumkit_1', {1, 2})

    self.hardware_crash2_stand = DrumKitItem(self.screen, nil, ItemType.HARDWARE, self.x - 11, self.y - 6, 0, 1, 'drumkit_1', {2, 1})
    self.cymbal_crash2 = DrumKitItem(self.screen, ItemName.CRASH2, ItemType.CYMBAL, self.x - 11.25, self.y - 10, 20, -20, 'drumkit_1', {2, 2})
end


function DrumKit:update()
    self.hardware_crash1_stand:update()
    self.cymbal_crash1:update()

    self.hardware_hihat_stand:update()
    self.cymbal_hihat_bottom:update()
    self.cymbal_hihat_top:update()

    self.hardware_snare_stand:update()
    self.drum_snare:update()

    self.drum_tom1:update()
    self.drum_kick:update()
    self.drum_tom2:update()

    self.hardware_ride_stand:update()
    self.cymbal_ride:update()

    self.hardware_crash2_stand:update()
    self.cymbal_crash2:update()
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


function DrumKitItem:init(screen, item_name, item_type, x, y, angle, vel_amount, sprite_name, sprite_coords)
    self.screen = screen
    self.item_name = item_name
    self.item_type = item_type
    self.x = x
    self.y = y
    self.base_angle = angle
    self.vel_amount = vel_amount
    self.sprite_name = sprite_name
    self.sprite_coords = sprite_coords

    self.scale_mult = 0
    self.angle = self.base_angle
end


function DrumKitItem:trigger()
    if self.item_type == ItemType.DRUM then
        self.scale_mult = self.vel_amount / 5

    elseif self.item_type == ItemType.CYMBAL then
        self.angle = self.base_angle - self.vel_amount
    end
end


function DrumKitItem:update()
    if self.scale_mult > 0 then
        self.scale_mult = self.scale_mult / 2
    else
        self.scale_mult = 0
    end

    if self.angle ~= self.base_angle then
        self.angle = self.angle + (self.base_angle - self.angle) / 8
    end
end


function DrumKitItem:draw()
    print(self.scale_mult)
    self.screen:draw_static_sprite(self.sprite_name, self.sprite_coords, self.x, self.y, self.angle, 1 + self.scale_mult, true, false)
end


return DrumKit
