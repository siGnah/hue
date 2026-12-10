package solid

import ray "vendor:raylib"

Solid :: struct {
    rec: ray.Rectangle,

    anim : struct {
        tileNum: i32,
        texture: ray.Texture2D,
        rec: ray.Rectangle,
        numTiles: i32,
        numOfTiles: i32,
    }
}

Load :: proc(s: ^Solid) {
    s.rec = {0, 200, f32(ray.GetScreenWidth()), 50}
}

Draw :: proc(s: ^Solid) {
    ray.DrawRectangleRec(s.rec, ray.BLACK)
}
