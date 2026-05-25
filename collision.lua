-- collision detection

function aabb(ax, ay, bx, by)
    -- assumes 8x8 sprites
    return ax < bx + 8 and ax + 8 > bx
            and ay < by + 8 and ay + 8 > by
end

function update_collisions()
    -- player bullets vs enemies
    for b in all(bullets) do
        for e in all(enemies) do
            if aabb(b.x, b.y, e.x, e.y) then
                e.hp = e.hp - 1
                del(bullets, b)
                break
            end
        end
    end

    -- enemy bullets vs player
    for eb in all(enemy_bullets) do
        if aabb(eb.x, eb.y, player.x, player.y) then
            damage_player()
            del(enemy_bullets, eb)
        end
    end

    -- enemy bodies vs player
    for e in all(enemies) do
        if aabb(e.x, e.y, player.x, player.y) then
            damage_player()
            e.hp = 0
        end
    end
end