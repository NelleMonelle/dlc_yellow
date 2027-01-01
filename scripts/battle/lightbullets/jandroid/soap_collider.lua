local SoapCollider, super = Class(LightBullet)

function SoapCollider:init(x, y)
    super.init(self, x, y, "battle/bullets/jandroid/garbage_soap")

    self:setOriginExact(15, 20)
    self:setScale(1)

    self.collider = Hitbox(self, 0, 0, self.width, self.height)

    self.white_id = self
    self.disjoint_x = self.x - self.white_id.x
    self.disjoint_y = self.y - self.white_id.y
end

function SoapCollider:update()
    self.x = self.white_id.x
    self.y = self.white_id.y

    super.update(self)
end

function SoapCollider:onCollide(soul)
    self.white_id:remove()

    local attacker = Game.battle.enemies[1]

    for _, enemy in ipairs(Game.battle:getActiveEnemies()) do
        if enemy.clean_target then
            enemy.clean_target = false
            attacker = enemy
            break
        end
    end

    local battler = TableUtils.pick(Game.battle.party)

    local damage = (attacker.attack - battler.chara:getStat("defense")) + 10

    if damage < 1 then
        damage = 1
    end

    battler:heal(damage)

    attacker:addMercy(100)

    -- TODO: add obj_quote_battle_jandroid_a_mid_attack

    Game.battle.wave_timer = Game.battle.wave_timer - 1

    self:remove()
end

return SoapCollider
