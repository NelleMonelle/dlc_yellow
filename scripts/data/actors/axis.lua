local actor, super = Class(Actor, "axis")

function actor:init()
    super.init(self)

    self.name = "Axis"

    self.width = 35
    self.height = 45

    self.hitbox = { 9, 31, 17, 14 }

    self.color = { 1, 0, 0 }

    self.flip = nil

    self.path = "world/npcs/steamworks/axis"
    self.default = "down"

    self.voice = "axis"
    self.portrait_path = "face/axis"
    self.portrait_offset = { -26, -15 }
    self.portrait_offset_top = { 0, -4 }
    self.portrait_play_speed = 1 / 6

    self.default_portrait_size = { 1, 1 }
    self.reaction_portrait_size = { 0.5, 0.5 }

    self.can_blush = false

    self.talk_sprites = {}

    self.animations = {
        -- Movement animations
        ["right"]             = { "idle/right", 1 / 10, true },
        ["left"]              = { "idle/left", 1 / 10, true },
        ["up"]                = { "idle/up", 1 / 10, true },
        ["down"]              = { "idle/down", 1 / 10, true },

        ["right_damaged"]     = { "idle_damaged/right", 1 / 10, true },
        ["left_damaged"]      = { "idle_damaged/left", 1 / 10, true },
        ["up_damaged"]        = { "idle_damaged/up", 1 / 10, true },
        ["down_damaged"]      = { "idle_damaged/down", 1 / 10, true },

        -- Cutscene animations
        ["bonk"]              = { "bonk", 1 / 15, false },
        ["bonk_restore"]      = { "bonk_restore", 1 / 15, false },
        ["falls_up"]          = { "falls_up", 1 / 11, false },
        ["shadowy_down"]      = { "shadowy_down", 1 / 15, true },
        ["throw"]             = { "throw", 1 / 20, false },

        -- Red eyes mode animations
        ["redeyes_ball_loop"] = { "redeyes/ball_loop", 1 / 10, true },
        ["redeyes_charge"]    = { "redeyes/charge", 1 / 12, false },
        ["redeyes_right"]     = { "redeyes/right", 1 / 10, true },
        ["redeyes_shot"]      = { "redeyes/shot", 1 / 10, false },
        ["redeyes_shot_end"]  = { "redeyes/shot_end", 1 / 10, false },
        ["redeyes_shot_slam"] = { "redeyes/shot_slam", 1 / 10, false },
    }

    self.offsets = {
        -- Movement offsets
        ["idle/down"]            = { 0, 0 },
        ["idle/right"]           = { 0, -1 },
        ["idle/left"]            = { 1, -1 },
        ["idle/up"]              = { 0, 0 },

        ["idle_damaged/down"]    = { -4, -11 },
        ["idle_damaged/right"]   = { 1, -1 },
        ["idle_damaged/left"]    = { 2, -1 },
        ["idle_damaged/up"]      = { -4, -11 },

        -- Red eyes mode offsets
        ["redeyes/ball_loop"]    = { -5, -5 },
        ["redeyes/charge"]       = { -4, -5 },
        ["redeyes/right"]        = { 1, -1 },
        ["redeyes/shot"]         = { -40, -17 },
        ["redeyes/shot_end"]     = { -41, -16 },
        ["redeyes/shot_flyback"] = { -41, -16 },
        ["redeyes/shot_slam"]    = { -41, -16 },

        -- Cutscene offsets
        ["bonk"]                 = { -4, -11 },
        ["bonk_restore"]         = { -4, -11 },
        ["damaged_trash_down"]   = { -4, -11 },
        ["dead"]                 = { 0, 2 },
        ["dead_regular"]         = { -4, -11 },
        ["falls_up"]             = { -6, -1 },
        ["shadowy_down"]         = { -1, 0 },
        ["throw"]                = { -4, -17 },
    }

    self.animated_alert = true
end

function actor:onTextSound()
    Assets.stopAndPlaySound("voice/axis", 1, Game:getFlag("axis_voice_pitch", 1))
    return true
end

return actor
