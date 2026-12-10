#+private
package light

import ray "vendor:raylib"

animate :: proc(lM: ^LightManager) {
    for &l in lM.list {
        l.timer += 1

        if l.timer >= 60/l.anmimSpd {
            l.currFrame += 1
            
            l.timer = 0

            if l.currFrame >= l.numFrames {
                l.currFrame = 0
            }

            l.animRec.y = f32(l.currFrame * l.texture.height / l.numFrames)
        }

       
       colors(&l)
       l.animRec.x = f32(l.colorNum) * f32(l.texture.height) / f32(l.numFrames)
    }
}

cleanUp :: proc(lM: ^LightManager) {
    newList: [dynamic]Light

    for l in lM.list {
        if l.alive {
            append(&newList, l)
        }
    }

    lM.list = newList
}

onCollision :: proc(lM: ^LightManager, rec: ray.Rectangle,color: ^string) {
    for &l in lM.list {
        collisionNormal := ray.GetCollisionRec(l.rec, rec)

        if collisionNormal.width != 0 {
            l.alive = false
            color^ = l.color
        }
    }
}
