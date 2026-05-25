-- player bullets

function init_bullets()
    bullets = {}
end

function spawn_bullet(x, y)
    add(bullets, { x = x, y = y, age = 0 })
end

function update_bullets()
    for b in all(bullets) do
        b.y = b.y - 2
        b.age = b.age + 1
        if b.y < -8 then del(bullets, b) end
    end
end

function draw_bullets()
    for b in all(bullets) do
        spr(17 + flr(b.age / 2) % 2, b.x, b.y)
    end
end