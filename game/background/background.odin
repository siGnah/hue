package background

import ray "vendor:raylib"

Load :: proc(bg: ^Background) {
    bg.numFrames = 7
	bg.currFrame = 0
	bg.timer = 0
	bg.spd = 3

    bg.texture = ray.LoadTexture("assets/BackgroundSprites.png")

    bg.animRec.width = 800
	bg.animRec.height = 600

    bg.color = "gray"
}

Animate :: proc(bg: ^Background) {
    bg.timer += 1

    if bg.timer > 60/bg.spd {
        bg.currFrame += 1

        bg.timer = 0

        if bg.currFrame >= bg.numFrames {
            bg.currFrame = 0
        }

        bg.animRec.y = f32(bg.currFrame * bg.texture.height / bg.numFrames)
    }
    
    colors(bg)

    bg.animRec.x = f32(bg.colorNum * bg.texture.width / bg.numFrames)
}

Draw :: proc(bg:Background) {
    ray.DrawTextureRec(bg.texture, bg.animRec, ray.Vector2(0), ray.WHITE)
}

Unload :: proc(bg: Background) {
    ray.UnloadTexture(bg.texture)
}

@private
colors :: proc(bg: ^Background) {
    switch bg.color {
        case "blue":
            bg.colorNum = 0
        case "red":
            bg.colorNum = 1
        case "orange":
            bg.colorNum = 2
        case "yellow":
            bg.colorNum = 3
        case "green":
            bg.colorNum = 4
        case "purple":
            bg.colorNum = 5
        case "gray":
            bg.colorNum = 6
        }
}
