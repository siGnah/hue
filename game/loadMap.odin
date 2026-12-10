package game

import l "objects/light"
import cb "objects/colorBlock"
import sp "objects/spike"

LoadMap :: proc(level: []i32, levelWidth: i32){
    lightM: l.LightManager
    colorBM: cb.ColorBlockManager

    tileSize :i32= 32

    for i in level {
        light: l.Light
        colorB: cb.ColorBlock
        //spike: sp.Spike

        x := f32((i % levelWidth) * tileSize)
        y := f32((i / levelWidth) * tileSize)

        switch i {
        case 14:
            l.AddLight(&lightM, &light, x, y, "blue")
        }
    }
}
