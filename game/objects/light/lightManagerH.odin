package light

import ray "vendor:raylib"

LightManager :: struct {
    list: [dynamic]Light
}

AddLight :: proc(lM: ^LightManager, l: ^Light, x:f32, y:f32, color:string) {
    l.rec = ray.Rectangle{x=x, y=y, width=32, height=32}
    l.color = color




    Load(l)
    append(&lM.list, l^)
}

Update :: proc(lM: ^LightManager, rec: ray.Rectangle, color: ^string) {
    animate(lM)
    cleanUp(lM)
    onCollision(lM, rec,color)
}

Draw :: proc(lM :LightManager) {
    for l in lM.list {
        ray.DrawTexturePro(l.texture, l.animRec, l.rec,ray.Vector2(0), 0, ray.WHITE)
    }
}
