package light

import ray "vendor:raylib"

Light :: struct {
    rec: ray.Rectangle,
    color: string,
    colorNum: i32,


    texture: ray.Texture2D,
    animRec: ray.Rectangle,
    timer: f32,
    anmimSpd: f32,
    currFrame: i32,
    numFrames: i32,

    alive: bool,
}
