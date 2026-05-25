-- enemies and enemy bullets

function init_enemies()
    enemies = {}
    enemy_bullets = {}
    spawn_timer = 0
end

function update_enemies()
    -- spawn
    spawn_timer = spawn_timer - 1
    if spawn_timer <= 0 then
        add(
            enemies, {
                x = flr(rnd(112)),
                y = -8,
                hp = 1,
                shoot_t = 30 + flr(rnd(60))
            }
        )
        spawn_timer = 30 + flr(rnd(30))
    end

    -- enemies move + shoot
    for e in all(enemies) do
        e.y = e.y + 1
        e.shoot_t = e.shoot_t - 1
        if e.shoot_t <= 0 then
            add(enemy_bullets, { x = e.x + 3, y = e.y + 6 })
            e.shoot_t = 60 + flr(rnd(60))
        end
        if e.y > 130 or e.hp <= 0 then
            if e.hp <= 0 then
                score = score + 10
                sfx(1)
            end
            del(enemies, e)
        end
    end

    -- enemy bullets fall
    for eb in all(enemy_bullets) do
        eb.y = eb.y + 2
        if eb.y > 130 then del(enemy_bullets, eb) end
    end
end

function draw_enemies()
    for e in all(enemies) do
        spr(32 + flr(time() * 4) % 2, e.x, e.y)
    end
    for eb in all(enemy_bullets) do
        spr(19, eb.x, eb.y)
    end
end