package background

import ray "vendor:raylib"

Background :: struct {
    color: string,
    colorNum: i32,

    animRec: ray.Rectangle,
    texture: ray.Texture2D,
    timer: f32,
    spd: f32,
    currFrame: i32,
    numFrames: i32
}


