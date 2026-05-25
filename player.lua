-- player: ship state, movement, flame, shooting, hp

function init_player()
    player = {
        x = 64, y = 90,
        spr = 2,
        hp = 3, max_hp = 3,
        invuln = 0,
        flame_spr = 4, flame_age = 0,
        dead = false
    }
end

function update_player()
    if player.dead then return end

    player.spr = 2
    player.flame_age = player.flame_age + 1
    if player.flame_age % 4 == 0 then
        player.flame_spr = (player.flame_spr == 4) and 5 or 4
    end

    if btn(0) then
        player.x = player.x - 1
        player.spr = 1
    end
    if btn(1) then
        player.x = player.x + 1
        player.spr = 3
    end
    if btn(2) then player.y = player.y - 1 end
    if btn(3) then player.y = player.y + 1 end

    if btnp(5) then
        spawn_bullet(player.x, player.y - 4)
        sfx(0)
    end

    player.x = mid(0, player.x, 120)
    player.y = mid(0, player.y, 120)

    if player.invuln > 0 then
        player.invuln = player.invuln - 1
    end
end

function draw_player()
    if player.dead then return end
    -- flicker during i-frames
    if player.invuln > 0 and player.invuln % 4 < 2 then return end
    spr(player.spr, player.x, player.y)
    spr(player.flame_spr, player.x, player.y + 7)
end

function damage_player()
    if player.invuln > 0 or player.dead then return end
    player.hp = player.hp - 1
    player.invuln = 60
    sfx(2)
    if player.hp <= 0 then
        player.dead = true
        sfx(3)
    end
end