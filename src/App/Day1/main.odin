package main

import "core:fmt"
import "core:slice"
import "core:os"
import "core:strings"
import "core:strconv"

Entry :: struct {
    key: int,
    value: int,
}

main :: proc() {
    bytes, _ := os.read_entire_file_from_path("res/day1.txt", context.allocator)
    defer delete(bytes)

    input := input_lines_to_int(strings.split_lines(string(bytes)))
    fmt.println("part1: ", part1(&input))
    fmt.println("part2: ", part2(&input))
}

part1 :: proc(ids: ^[]int) -> int {
    id_counts := count_by_value(ids)
    defer delete(id_counts)

    top_3 := take_top_3(&id_counts)

    return top_3[0] * top_3[1] * top_3[2]
}

part2 :: proc(ids: ^[]int) -> int {
    id_counts := count_by_value(ids)
    defer delete(id_counts)

    bottom_3 := take_3(&id_counts, false)

    return bottom_3[0] * bottom_3[1] * bottom_3[2]
}

input_lines_to_int :: proc(lines: []string) -> []int {
    ints := make([]int, len(lines))
    for i in 0..<len(lines) {
        num, _ := strconv.parse_int(lines[i])
        ints[i] = num
    }
    return ints[:len(lines)-1]
}

count_by_value :: proc(ids: ^[]int) -> map[int]int {
    res := make(map[int]int)

    for id in ids {
        res[id] = res[id] + 1;
    }

    return res
}

take_3 :: proc(id_counts: ^map[int]int, top: bool) -> [3]int {
    entries := make([dynamic]Entry, 0, len(id_counts))
    defer delete(entries)

    for k, v in id_counts {
        append(&entries, Entry{key = k, value = v})
    }

    cmp := proc(x, y: Entry) -> bool {
        return x.value > y.value
    }

    if !top {
        cmp = proc(x, y: Entry) -> bool {
            return x.value < y.value
        }
    }

    slice.sort_by(entries[:], cmp)

    return [3]int{
        entries[0].key,
        entries[1].key,
        entries[2].key,
    }
}

take_top_3 :: proc(id_counts: ^map[int]int) -> [3]int {
    return take_3(id_counts, true)
}
