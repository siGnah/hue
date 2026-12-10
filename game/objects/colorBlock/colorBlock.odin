#+private
package colorBlock

import ray "vendor:raylib"

colors :: proc(cb: ^ColorBlock){
    switch cb.color {
    case "blue":
        cb.colorNum = 0
    case "red":
        cb.colorNum = 1
    case "orange":
        cb.colorNum = 2
    case "yellow":
        cb.colorNum = 3
    case "green":
        cb.colorNum = 4
    case "purple":
        cb.colorNum = 5
    }
}

