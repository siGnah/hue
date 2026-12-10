package player

import ray "vendor:raylib"
import "core:fmt"

Player :: struct {
    rec: ray.Rectangle,
    spd: ray.Vector2,
    dir: i32,
    alive: bool,

    floorColRec: ray.Rectangle,

    anim : struct {
        rec: ray.Rectangle,
        texture: ray.Texture2D,
        timer: f32,
        spd: f32,
        currFrame: i32,
        numFrames: i32,
    },

    state : struct {
        num: i32,
        name: string,
    }
    
}

Load :: proc(p: ^Player) {
    p.rec = ray.Rectangle{x=100, y=52, width=32,height=48}
    p.spd = ray.Vector2{0, 0}
    p.dir = 1
    p.alive = true

    p.anim.texture = ray.LoadTexture("assets/PlayerSprites.png")

    ray.SetTextureFilter(p.anim.texture, .POINT)
}

Update :: proc(p: ^Player, recs: [dynamic]ray.Rectangle) {
    if p.alive {
        setFloorCollider(p)
        animate(p)
        move(p)
        applyGrav(p, recs)
    }
}

Draw :: proc(p: Player) {
    if p.alive {
        // ray.DrawRectangleRec(p.rec, ray.GREEN)
        // ray.DrawRectangleRec(p.floorColRec, ray.WHITE)
        ray.DrawTexturePro(p.anim.texture, p.anim.rec, p.rec, {0, 0}, 0, ray.WHITE)
    }
}

