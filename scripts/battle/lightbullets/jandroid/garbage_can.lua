local Garbage, super = Class(LightBullet)

function Garbage:init(x, y)
    super.init(self, x, y, "battle/bullets/jandroid/garbage_can")

    self:setOriginExact(28, 27)
    self:setScale(2)
    self.sprite.alpha = 0

    self.destroy_on_hit = false
    self.collider = nil

    self.scene = 0
    self.cutscene_timer = 0
    self.start_delay = 0
    self.garbage_count = 5
    self.garbage_current = 1
    self.spawn_timer = 9
    self.spawn_timer_max = 9
    self.spawn_offset_x = 0
    self.spawn_offset_x_max = 70
    self.spawn_number = 3
    self.spawn_number_current = 0
    self.spawn_number_current_dir = 1
    self.spawn_offset_x_inc = self.spawn_offset_x_max / self.spawn_number
    self.pseudo_random = 30 * 8 * 0.7 -- obj_battle_enemy_attack_jandroid_garbage_cans_generator.attack_timer * 0.7
    self.green_spawn_noloop = false
    self.disc_count = -1

    if self.x > 320 then
        self.rotation = -math.rad(360)
    end
end

function Garbage:cutsceneAdvance(arg0)
    if arg0 ~= nil then
        self.scene = arg0
    else
        self.scene = self.scene + 1
    end
end

function Garbage:cutsceneWait(arg0)
    self.cutscene_timer = self.cutscene_timer + DTMULT

    if self.cutscene_timer >= math.ceil(arg0 * 30) then -- ceil was added to make it consistent on high FPS
        self.cutscene_timer = 0
        self:cutsceneAdvance()
        return true
    end

    return false
end

function Garbage:update()
    if self.sprite.alpha < 0.99 then
        self.sprite.alpha = MathUtils.lerp(self.sprite.alpha, 1, 0.2)
    end

    if self.scene == 0 then
        if self.x < 319 then
            self.x = MathUtils.lerp(self.x, 320, 0.3)
        else
            self.x = 320
            self:cutsceneAdvance()
        end
    elseif self.scene == 1 then
        local charge_pos = self.init_y - 30

        if self.y > charge_pos + 0.01 then
            self.y = MathUtils.lerp(self.y, charge_pos, 0.5)
        else
            self:cutsceneAdvance()
        end

        local charge_percentage = (self.init_y - self.y) / (charge_pos - self.init_y)
        self.rotation = -math.rad(-180 * charge_percentage)
    elseif self.scene == 2 then
        self.x = 320 + MathUtils.randomInt(-2, 3)

        if self.spawn_timer > 0 then
            self.spawn_timer = self.spawn_timer - DTMULT
        else
            local new_trash = self.wave:spawnBullet("jandroid/garbage", self.x - (self.spawn_offset_x_max * 0.5) + (self.spawn_number_current * self.spawn_offset_x_inc), self.y + 15)
            new_trash.layer = self.layer - 1

            if MathUtils.randomInt(self.pseudo_random + 1) == 0 and not self.green_spawn_noloop then
                local new_soap = self.wave:spawnBullet("jandroid/soap_collider", new_trash.x, new_trash.y)
                new_soap.layer = self.layer - 1
                new_soap.white_id = new_trash
                new_trash:setSprite(nil)
                self.green_spawn_noloop = true
            end

            if self.spawn_number_current + self.spawn_number_current_dir > self.spawn_number or self.spawn_number_current + self.spawn_number_current_dir < 0 then
                self.spawn_number_current_dir = self.spawn_number_current_dir * -1
            end

            self.spawn_number_current = self.spawn_number_current + self.spawn_number_current_dir
            self.spawn_timer = self.spawn_timer_max

            if self.disc_count > 0 then
                self.disc_count = self.disc_count - DTMULT
                if self.disc_count == 0 then
                end
            end
        end
    elseif self.scene == 4 then
        self.x = 320 + MathUtils.randomInt(-1, 2)
        local charge_pos = self.init_y + 5

        if self.y < charge_pos - 0.05 then
            self.y = MathUtils.lerp(self.y, charge_pos, 0.4)
        else
            self.scene = self.scene + 1
        end
    elseif self.scene == 5 then
        self.x = 320
        self:cutsceneWait(0.25)
    elseif self.scene == 6 then
    elseif self.scene == 7 then
        if self.x < 439.9 then
            self.x = MathUtils.lerp(self.x, 440, 0.3)
        else
            self.x = 440
            self:remove()
        end
        self.sprite.alpha = (440 - self.x) / 120
    end

    self.pseudo_random = MathUtils.clamp(self.pseudo_random - 1, 0, 999)

    super.update(self)
end

return Garbage