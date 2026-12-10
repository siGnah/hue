#+private
package colorBlock

import ray "vendor:raylib"

drawColor :: proc(cbM: ColorBlockManager){
    for &cb in cbM.list{
        colors(&cb)
        cb.animRec.x = f32(cb.colorNum) * f32(cb.texture.width) / f32(cb.numImg)
    }
}

chekIfDrawble :: proc(cbM: ^ColorBlockManager, color: string){
    for &cb in cbM.list {
        if cb.color != color {
            cb.drawble = true 
        } else {
            cb.drawble = false
        }
    }
}

onCollision :: proc(cbM: ColorBlockManager, rec: ^ray.Rectangle){
    for &cb in cbM.list {

        if cb.drawble {

            collisionNormal := ray.GetCollisionRec(cb.rec, rec^)

            if collisionNormal.width != 0 && collisionNormal.height !=0 {
                if collisionNormal.width > collisionNormal.height {
                    if rec.y > collisionNormal.y {
                        rec.y += collisionNormal.height
                    } else {
                        rec.y -= collisionNormal.height
                    }
                }

                if collisionNormal.height > collisionNormal.width {
                    if rec.x >= collisionNormal.x {
                        rec.x += collisionNormal.width
                    } else {
                        rec.x -= collisionNormal.width
                    }
                }
            }
        }
    }
}
