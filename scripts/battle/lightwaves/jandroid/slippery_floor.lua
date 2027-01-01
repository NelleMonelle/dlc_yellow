local SlipperyFloor, super = Class(LightWave)

function SlipperyFloor:init()
    super.init(self)

    self:setArenaPosition(319, 310)
    self:setArenaSize(150, 90)

    self.time = 7 -- room_speed * 7
    self.darken = true

    self.attack_interval = 40

    self.timer0 = 15
    self.timer1 = -1
end

function SlipperyFloor:onStart()
    -- WHY THE FUCK DOES IT NEED 10 TO IT'S Y TO BE ACCURATE HERE BUT NOT ON OTHER ATTACK
    if Game.battle:getEnemyBattler("goosic") then
        self:spawnBullet("jandroid/warning_slippery_floor", (Game.battle.arena.left - 5) - 90, (Game.battle.arena.y + 10))
    else
        self:spawnBullet("jandroid/warning_slippery_floor", (Game.battle.arena.left - 5) - 25, (Game.battle.arena.y + 10))
    end
end

function SlipperyFloor:onTimerDone0()
    self:spawnBullet("warning_exclamation_mark", (Game.battle.arena.left - 5) + 10, (Game.battle.arena.top + 5) + 24)
    self:spawnBullet("warning_exclamation_mark", (Game.battle.arena.right + 5) - 10, Game.battle.arena.y)
    self:spawnBullet("warning_exclamation_mark", (Game.battle.arena.left - 5) + 10, (Game.battle.arena.bottom + 5) - 24)
    self.timer1 = 15
end

function SlipperyFloor:onTimerDone1()
    self:spawnBulletTo(Game.battle.mask, "jandroid/floor_bucket", (Game.battle.arena.left - 5) - 20, (Game.battle.arena.top - 5) + 20)
    self:spawnBulletTo(Game.battle.mask, "jandroid/floor_bucket", (Game.battle.arena.right + 5) + 20, Game.battle.arena.y)
    self:spawnBulletTo(Game.battle.mask, "jandroid/floor_bucket", (Game.battle.arena.left - 5) - 20, (Game.battle.arena.bottom + 5) - 20)
    self.timer1 = self.attack_interval
end

function SlipperyFloor:update()
    if self.timer0 == 0 then
        self.timer0 = -1
        self:onTimerDone0()
    end
    if self.timer1 == 0 then
        self.timer1 = -1
        self:onTimerDone1()
    end

    if self.timer0 > 0 then
        self.timer0 = MathUtils.approach(self.timer0, 0, DTMULT)
    end
    if self.timer1 > 0 then
        self.timer1 = MathUtils.approach(self.timer1, 0, DTMULT)
    end

    super.update(self)
end

return SlipperyFloor