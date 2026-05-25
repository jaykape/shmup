-- hud: score, hp, game over

function draw_ui()
    print("score " .. score, 2, 2, 7)

    -- hearts (spr 6 full, spr 7 empty)
    for i = 1, player.max_hp do
        local s = (i <= player.hp) and 6 or 7
        spr(s, 2 + (i - 1) * 8, 10)
    end

    if state == "over" then
        rectfill(30, 56, 98, 72, 0)
        print("game over", 44, 60, 8)
        print("press z", 48, 68, 7)
    end
end