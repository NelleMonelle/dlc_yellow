local GarbageCans, super = Class(LightWave)

function GarbageCans:init()
    super.init(self)

    self:setArenaPosition(319, 310)
    self:setArenaSize(80, 118)

    self.time = 8 -- room_speed * 8
    self.darken = true
end

function GarbageCans:onStart()
    self:spawnBullet("jandroid/garbage_can", Game.battle.arena.x - 120, Game.battle.arena.top - 60)
    self:spawnBullet("jandroid/warning_slippery_floor", (Game.battle.arena.left - 5) - 25, Game.battle.arena.y)
end

return GarbageCans