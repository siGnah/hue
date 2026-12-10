#+private
package player

import ray "vendor:raylib"

animate :: proc(p: ^Player){
    states(p)

    p.anim.rec.width = 32 * f32(p.dir)
    p.anim.rec.height = 48 

    p.anim.timer += 1

    if p.anim.timer > 60/p.anim.spd {
        p.anim.timer = 0
        p.anim.currFrame += 1

        if p.anim.currFrame >= p.anim.numFrames {
            p.anim.currFrame = 0
        }

        
        p.anim.rec.x = f32(p.anim.currFrame) * f32(p.anim.texture.width) / f32(p.anim.numFrames)
    }

    p.anim.rec.y = f32(p.state.num) * f32(p.anim.texture.height) / 4 
}

states :: proc(p: ^Player){
    if p.spd == ray.Vector2(0){
        p.state.name = "Idle"
    }

    if p.spd.y < 0 {
        p.state.name = "Jumping"
    }

    if p.spd.y > 0 {
        p.state.name = "Falling"
    }

    if p.spd.x != 0 && p.spd.y == 0 {
        p.state.name = "Walking"
    }

    switch p.state.name{
    case "Idle":
        p.anim.spd = 2
        p.state.num = 0
        p.anim.numFrames = 4
    case "Walking":
        p.anim.spd = 8
        p.state.num = 1
        p.anim.numFrames = 4
    case "Jumping":
        p.anim.rec.x = 0
        p.state.num = 2
        p.anim.numFrames = 1
    case "Falling":
        p.anim.rec.x = 0
        p.state.num = 3
        p.anim.numFrames = 1
    }
}
