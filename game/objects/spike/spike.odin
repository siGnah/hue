#+private
package spike

import ray "vendor:raylib"

onCollision :: proc(sp: Spike, rec: ray.Rectangle, alive: ^bool){
    collisionNormal := ray.GetCollisionRec(sp.rec, rec)


    if collisionNormal.width != 0 {
       alive^ = false
    }
}

animate :: proc(sp: ^Spike){
    sp.anim.rec.width = 32
    sp.anim.rec.height = 32
    
    sp.anim.spd = 2
    sp.anim.numFrames = 2

    sp.anim.timer += 1

   if sp.anim.timer > 60/ sp.anim.spd {
        sp.anim.currFrame += 1
        sp.anim.timer = 0

        if sp.anim.currFrame >= sp.anim.numFrames {
            sp.anim.currFrame = 0
        }

        sp.anim.rec.x = f32(sp.anim.currFrame) * f32(sp.anim.texture.width) / f32(sp.anim.numFrames)
   }
}
