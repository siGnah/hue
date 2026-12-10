package colorBlock

import ray "vendor:raylib"

ColorBlock :: struct {
    rec: ray.Rectangle,
    color: string,
    colorNum: i32,
    drawble: bool,

    texture: ray.Texture2D,
    animRec: ray.Rectangle,
    numImg: i32
}

Load :: proc(cb: ^ColorBlock){
    cb.numImg = 6
    cb.texture = ray.LoadTexture("assets/ColorBlockSprites.png")
}

New :: proc(cb: ^ColorBlock, x:f32, y:f32, color:string) {
    cb.rec = ray.Rectangle{x,y,32,64}

    Load(cb)
    cb.animRec.width = 32 
    cb.animRec.height = 64 

    cb.color = color
}

Unload :: proc(cb: ColorBlock){
    ray.UnloadTexture(cb.texture)
}
