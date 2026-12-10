package colorBlock

import ray "vendor:raylib"

ColorBlockManager :: struct {
    list: [dynamic]ColorBlock
}

AddBlock :: proc(cbM: ^ColorBlockManager, cb: ^ColorBlock, x: f32, y: f32, color:string){
    New(cb, x, y, color)

    append(&cbM.list, cb^)
}

Update :: proc(cbM: ^ColorBlockManager, color:string) {
    drawColor(cbM^)
    chekIfDrawble(cbM, color)
}

Draw :: proc(cbM: ColorBlockManager){
    for cb in cbM.list {
        if cb.drawble {
            ray.DrawTexturePro(cb.texture, cb.animRec, cb.rec, ray.Vector2(0), 0, ray.WHITE)
        }
    }
}
