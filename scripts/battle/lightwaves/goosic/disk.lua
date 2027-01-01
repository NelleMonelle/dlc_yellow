local Disk, super = Class(LightWave)

function Disk:init()
    super.init(self)

    self:setArenaPosition(319, 320)
    self:setArenaSize(128, 128)

    self.time = 10 -- room_speed * 10
end

function Disk:onStart()
    self:spawnBullet("goosic/disk", 320, Game.battle.arena.top - 35)
end

return Disk
