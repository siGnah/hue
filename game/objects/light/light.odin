package light

import ray "vendor:raylib"

Load :: proc(l: ^Light) {


    l.texture = ray.LoadTexture("assets/LightSprites.png")
    l.animRec.width = 32
    l.animRec.height = 32

    l.timer = 0
    l.anmimSpd = 5

    l.currFrame = 0
    l.numFrames = 4

    l.alive = true
}

Unload :: proc(l: ^Light) {
    ray.UnloadTexture(l.texture)
}

@private
colors :: proc(l: ^Light) {
    switch l.color {
    case "blue":
        l.colorNum = 0
    case "red":
        l.colorNum = 1
    case "orange":
        l.colorNum = 2
    case "yellow":
        l.colorNum = 3
    case "green":
        l.colorNum = 4
    case "purple":
        l.colorNum = 5
    }
}

