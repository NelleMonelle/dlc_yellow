return {
    -- UTY typer note:
    -- a wait of 5 frames is done after EVERY dot, comma, question or exaclamation marks
    martlet = function(cutscene)
        cutscene:text("* Hello there![wait:5]\n* How are you doing on this fine day?", "regular", "martlet")
        cutscene:text("* Is what I WOULD say,[wait:5] if I were a soulless husk!", "wink", "martlet")
        cutscene:text("* Wait.[wait:5] But I did just said that.", "surprised", "martlet")
        cutscene:text("* So.[wait:5].[wait:5].[wait:5] Am I one![wait:5]?", "spook", "martlet")
    end,
    axis = function(cutscene)
        cutscene:text("* TESTING FACIAL PORTRAIT IMAGES", "normal", "axis")
        cutscene:text("* ANGRY", "angry", "axis")
        cutscene:text("* CONFUSED", "confused", "axis")
        cutscene:text("* D4MaGED", "damaged", "axis")
        cutscene:text("* HAPPY", "happy", "axis")
        cutscene:text("* LOVE", "love", "axis")
        cutscene:text("* ESCAPED CONVICTS SPOTTED.[wait:5]\nSTEAMWORKS:\nOFFICE BRANCH.", "shadow", "axis") -- goes off screen. Problemo
        cutscene:text("* UNAMUSED", "unamused", "axis")
        cutscene:text("* I AM IMMOBILE.", "wut", "axis")
    end
}