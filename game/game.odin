package game

import ray "vendor:raylib"


import bg "background"
import p "player"
import s "objects/solid"
import l "objects/light"
import cb "objects/colorBlock"
import sp "objects/spike"
import "objects/camera"

cam: camera.Camera 
background: bg.Background

player: p.Player
solid: s.Solid
light: l.Light
lightM: l.LightManager

colorB: cb.ColorBlock
colorBM: cb.ColorBlockManager

spike: sp.Spike

Load :: proc() {
    camera.Load(&cam, player.rec.x, player.rec.y)

    bg.Load(&background)
    p.Load(&player)
    s.Load(&solid)
    l.AddLight(&lightM, &light, 500, 150, "purple")
    l.AddLight(&lightM, &light, 50, 150, "blue")
    l.AddLight(&lightM, &light, 600, 150, "red")
    cb.AddBlock(&colorBM, &colorB, 200, 150, "red")
    // sp.Load(&spike)
}

Update :: proc() {
    camera.Update(&cam, player.rec)

    bg.Animate(&background)

    p.Update(&player, list)
    l.Update(&lightM, player.rec,&background.color)
    cb.Update(&colorBM, background.color)
    sp.Update(&spike, player.rec, &player.alive)

    cleanUprects()
}

DrawOnCamera :: proc() {
    p.Draw(player)
    s.Draw(&solid)
    l.Draw(lightM)
    cb.Draw(colorBM)
    sp.Draw(spike)
}

DrawOfCamera :: proc(){
    bg.Draw(background)
}

Unload :: proc() {
    bg.Unload(background)
    l.Unload(&light)
    cb.Unload(colorB)
}
