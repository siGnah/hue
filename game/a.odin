package game

import ray "vendor:raylib"

list: [dynamic]ray.Rectangle

cleanUprects :: proc(){
    newList: [dynamic]ray.Rectangle

    for &cb in colorBM.list {
        if cb.drawble {
            append(&newList, cb.rec)
        }
    }

    append(&newList, solid.rec)

    list = newList
}
