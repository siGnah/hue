package spike

import ray "vendor:raylib"

Spike :: struct {
    rec: ray.Rectangle,

    anim : struct {
        rec: ray.Rectangle,
        texture: ray.Texture2D,
        currFrame: i32,
        numFrames: i32,
        timer: f32,
        spd: f32,
    }
}

Load :: proc(sp: ^Spike){
    sp.rec = {500, 150, 32, 32}
    sp.anim.texture = ray.LoadTexture("assets/SpikeSprites.png")
}

Update :: proc(sp: ^Spike, rec: ray.Rectangle, alive: ^bool){
    animate(sp)
    onCollision(sp^, rec, alive)
}

Draw :: proc(sp: Spike){
    ray.DrawTexturePro(sp.anim.texture, sp.anim.rec, sp.rec, ray.Vector2(0), 0, ray.WHITE)
}
