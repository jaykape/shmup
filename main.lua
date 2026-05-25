#include player.lua
#include bullets.lua
#include enemies.lua
#include collision.lua
#include ui.lua

function _init()
    state = "play"
    -- "play" | "over"
    score = 0
    init_player()
    init_bullets()
    init_enemies()
end

function _update()
    if state == "play" then
        update_player()
        update_bullets()
        update_enemies()
        update_collisions()

        if player.dead then
            state = "over"
        end
    else
        if btnp(4) then _init() end
    end
end

function _draw()
    cls(0)
    draw_bullets()
    draw_enemies()
    draw_player()
    draw_ui()
end