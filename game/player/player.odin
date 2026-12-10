#+private
package player

import ray "vendor:raylib"
import "core:fmt"

move :: proc(p: ^Player) {
    acc:f32 = 1 
    fric:f32 = 0.8
    maxSpd:f32 = 3 

    if ray.IsKeyDown(.LEFT) {
        p.spd.x = max(p.spd.x - acc, -maxSpd - fric)
        p.dir = -1
    }

    if ray.IsKeyDown(.RIGHT) {
        p.spd.x = min(p.spd.x + acc, maxSpd + fric)
        p.dir = 1
    }

    if p.spd.x > 0 {
        p.spd.x = max(p.spd.x - fric,0)
    } else {
        p.spd.x = min(p.spd.x + fric, 0)
    }

    p.rec.x += p.spd.x
}

applyGrav :: proc(p: ^Player, recs: [dynamic]ray.Rectangle) {
    grav:f32 = 0.65

    if isOnFloor(p, recs) {
        p.spd.y = 0
        jump(p)
    } else {
        p.spd.y += grav
    }

    collide(p, recs)
    p.rec.y += p.spd.y
}

collide :: proc(p: ^Player, recs: [dynamic]ray.Rectangle) {
    for rec in recs {
        collisionNormal:= ray.GetCollisionRec(p.rec, rec)

        //vertical collision
        if collisionNormal.width > collisionNormal.height {
            if p.rec.y > collisionNormal.y {
                p.rec.y += collisionNormal.height
            } else {
                p.rec.y -= collisionNormal.height
            }
        }

        // horizontal collision
        if collisionNormal.height > collisionNormal.width {
            if p.rec.x >= collisionNormal.x {
                p.rec.x += collisionNormal.width
            } else {
                p.rec.x -= collisionNormal.width
            }
        }
    }
}

isOnFloor :: proc(p: ^Player, recs: [dynamic]ray.Rectangle) -> bool {
    for rec in recs {
        collisionNormal := ray.GetCollisionRec(p.floorColRec, rec)

        if collisionNormal.width != 0 {
            return true // Immediately return if a collision is found
        }
    }
    
    return false // If no collision is found, return false
}

jump :: proc(p: ^Player) {
    jSpd:f32 = -12

    if ray.IsKeyPressed(.SPACE) {
        p.spd.y = jSpd
    }
}

setFloorCollider :: proc(p: ^Player){
    if p.spd.y >= 0 {
        p.floorColRec = ray.Rectangle{
            x=p.rec.x, y=p.rec.y + 33,
            width = 32, height = 16
        }

    } else {
        p.floorColRec = {}
    }
}
