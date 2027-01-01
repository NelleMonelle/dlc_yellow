local Disk, super = Class(LightBullet)

function Disk:init(x, y)
    super.init(self, x, y, "battle/bullets/goosic/disk")

    self:setOriginExact(23, 23)
    self:setScale(1)

    self.sprite.alpha = 0

    --self.physics.match_rotation = true
    self.physics.direction = -math.rad(90)

    self.destroy_on_hit = false
    self.collider = Hitbox(self, 0, 0, self.width, self.height)

    self.spin_speed = 0
    self.slow_down_noloop = false
    self.scene = 0
    self.cutscene_timer = 0
    self.launch_timer = 30 -- 1 * room_speed
    self.launch_timer_max = self.launch_timer
    self.disc_yoffset = 60
    self.vsp = 0
    self.arrow_alpha = 0

    self.timer0 = 2
end

function Disk:onTimerDone0()
    if self.sprite.alpha < 1 then
        self.sprite.alpha = self.sprite.alpha + 0.2
        self.timer0 = 2
    else
        self.scene = 1
    end
end

function Disk:cutsceneAdvance(arg0)
    if arg0 ~= nil then
        self.scene = arg0
    else
        self.scene = self.scene + 1
    end
end

function Disk:cutsceneWait(arg0)
    self.cutscene_timer = self.cutscene_timer + DTMULT

    if self.cutscene_timer >= math.ceil(arg0 * 30) then -- ceil was added to make it consistent on high FPS
        self.cutscene_timer = 0
        self:cutsceneAdvance()
        return true
    end

    return false
end

function Disk:update()
    if self.scene == -1 then -- unused?
        self.disc_yoffset = self.disc_yoffset - math.abs(self.vsp)
        self.y = self.y + self.vsp * DTMULT

        if self.disc_yoffset <= 0 then
            self.vsp = MathUtils.lerp(self.vsp, 0, 0.15)

            if math.abs(self.vsp) < 0.1 then
                self.vsp = 0
                self.scene = 1
            end
        end
    elseif self.scene == 1 then
        self:cutsceneWait(0.5)
    elseif self.scene == 2 then
        if self.spin_speed < 20 then
            self.spin_speed = MathUtils.approach(self.spin_speed, 20, DTMULT)
        else
            self:cutsceneAdvance()
        end
    elseif self.scene == 3 then
        local soul_dir = math.deg(MathUtils.angle(self.x, self.y, Game.battle.soul.x, Game.battle.soul.y))

        if self.launch_timer > 0 then
            self.launch_timer = self.launch_timer - DTMULT
        elseif -math.deg(self.physics.direction) > math.floor(soul_dir - self.spin_speed) and -math.deg(self.physics.direction) < math.floor(soul_dir + self.spin_speed) then -- fucked up check needs fixing
            self.slow_down_noloop = true
        end

        if self.slow_down_noloop then
            self.spin_speed = MathUtils.lerp(self.spin_speed, 0, 0.75)

            if self.spin_speed < 0.1 then
                self.spin_speed = 0
                self.scene = self.scene + 1
            end
        end
    elseif self.scene == 4 then
        self:cutsceneWait(0.2)
    elseif self.scene == 5 then
        self.physics.speed = MathUtils.lerp(self.physics.speed, 14, 0.5)

        if self:cutsceneWait(0.7) then
            self.launch_timer = self.launch_timer_max
            self.slow_down_noloop = false
            self.scene = 1
            self:cutsceneAdvance(2)
        end
    end

    self.physics.direction = self.physics.direction - -math.rad(self.spin_speed) * DTMULT
    self.rotation = self.physics.direction

    if self.scene ~= 4 and self.scene ~= -1 then
        self.physics.speed = MathUtils.lerp(self.physics.speed, 0, 0.3)
    end

    local alpha_new = 0

    if self.scene == 2 or self.scene == 3 then
        alpha_new = 1
    end

    self.arrow_alpha = MathUtils.lerp(self.arrow_alpha, alpha_new, 0.2)

    if self.timer0 == 0 then
        self.timer0 = -1
        self:onTimerDone0()
    end

    if self.timer0 > 0 then
        self.timer0 = MathUtils.approach(self.timer0, 0, DTMULT)
    end

    super.update(self)
end

function Disk:draw()
    super.draw(self)

    local ox, oy = self:getOriginExact()

    Draw.setColor(1, 1, 1, self.arrow_alpha)
    Draw.draw(Assets.getTexture("battle/bullets/goosic/disk_arrow"), 0, 0, 0, 1, 1, -25 - ox, 7 - oy)
end

return Disk
