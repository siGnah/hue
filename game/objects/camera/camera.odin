package camera

import ray "vendor:raylib"

Camera :: struct {
    rec: ray.Rectangle
}

Load :: proc(c: ^Camera, x: f32, y:f32) {
    c.rec = {x + 8, y - 64, 16, 16}
}

Update :: proc(c: ^Camera, rec: ray.Rectangle) {
    spd:f32: 0.1

    c.rec.x = ray.Lerp(c.rec.x, rec.x + 8, spd)
    c.rec.y = ray.Lerp(c.rec.y, rec.y - 48, spd)
}

