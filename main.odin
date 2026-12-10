package main

import ray "vendor:raylib"
import "core:math"
import "game"

ScreenWidth:i32:800
ScreenHeight:i32:600
ScreenTitle:cstring:"hue"
Fps:i32:60

camera:ray.Camera2D

main :: proc() {
    ray.InitWindow(ScreenWidth, ScreenHeight, ScreenTitle)
    ray.SetTargetFPS(Fps)

    camera.zoom = 1.5 
    camera.offset = ray.Vector2{f32(ScreenWidth) / 2, f32(ScreenHeight) / 2}

    game.Load()

    for !ray.WindowShouldClose() {
        game.Update()

        camera.target = {game.cam.rec.x - game.cam.rec.width /2, game.cam.rec.y - game.cam.rec.height /2}

        ray.BeginDrawing()
        
        game.DrawOfCamera()

        ray.BeginMode2D(camera)

    
        game.DrawOnCamera()

        ray.EndMode2D()

        ray.DrawFPS(10, 10)

        ray.EndDrawing()
    }

    defer game.Unload()
    defer ray.CloseWindow()
}
