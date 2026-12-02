#+feature dynamic-literals

package main

import "core:strings"
import "core:fmt"
import "core:os"
import "core:slice"
import "core:unicode/utf8"
import "../../Lib"

waypoints := map[rune]int{
    'r' = 0,
    'o' = 1,
    'y' = 2,
    'g' = 3,
    'b' = 4,
    'v' = 5,
}
n_waypoints := len(waypoints)

sorting_values := map[rune]int{
    'r' = 5,
    'o' = 0,
    'y' = 1,
    'g' = 2,
    'b' = 3,
    'v' = 4,
}

main :: proc() {
    Lib.with_tracking_allocator(day2)
}

day2 :: proc() {
    input := load_input("res/day2.txt")
    defer delete(input)

    fmt.println("part1", part1(input))
    fmt.println("part2", part2(input))
}

load_input :: proc(path: string) -> string {
    bytes, _ := os.read_entire_file_from_path(path, context.allocator)
    defer delete(bytes)
    return strings.clone_from_bytes(bytes[:len(bytes)-1])
}

part1 :: proc(program: string) -> int {
    return run_program(program)
}

part2 :: proc(program: string) -> int {
    optimized := optimize_instructions(program)
    defer delete(optimized)
    return run_program(optimized)
}

run_program :: proc(program: string) -> int {
    distance := 0
    location := 'r'

    for instruction, i in program {
        new_dist := execute_instruction(instruction, location)
        distance += new_dist
        location = instruction
    }

    return distance
}

execute_instruction :: proc(instruction: rune, loc: rune) -> int {
    new_dist := waypoints[instruction] - waypoints[loc]
    if new_dist <= 0 {
        new_dist += n_waypoints
    }

    return new_dist
}

optimize_instructions :: proc(program: string) -> string {
    runes := utf8.string_to_runes(program)
    defer delete(runes)

    slice.sort_by(runes, proc(a, b: rune) -> bool {
        return sorting_values[a] > sorting_values[b]
    })

    return utf8.runes_to_string(runes)
}
