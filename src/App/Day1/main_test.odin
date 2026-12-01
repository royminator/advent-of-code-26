#+feature dynamic-literals

package main

import "core:testing"

example := []int{
    57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76, 
}

@(test)
test_count_by_value :: proc(t: ^testing.T) {
    // Arrange
    expected := map[int]int{
        57 = 6,
        55 = 1,
        76 = 4,
        78 = 3,
        45 = 2,
        43 = 5,
    }
    defer delete(expected)

    // Act
    actual := count_by_value(&example)
    defer delete(actual)

    // Assert
    testing.expect(t, len(expected) == len(actual))

    for k, v in actual {
        testing.expect(t, actual[k] == expected[k])
    }
}

@(test)
test_take_top_3 :: proc(t: ^testing.T) {
    // Arrange
    input := map[int]int{
        20 = 2,
        82 = 41,
        6 = 30,
        100 = 809,
        22 = 4,
    }
    defer delete(input)

    expected := []int{100, 82, 6}

    // Act
    actual := take_top_3(&input)

    // Assert
    for i in 0..<3 {
        testing.expect(t, expected[i] == actual[i])
    }
}

@(test)
test_part1 :: proc(t: ^testing.T) {
    // Arrange
    expected := 186276

    // Act
    actual := part1(&example)

    // Assert
    testing.expect(t, expected == actual)
}

@(test)
test_part2 :: proc(t: ^testing.T) {
    // Arrange
    expected := 193050

    // Act
    actual := part2(&example)

    // Assert
    testing.expect(t, expected == actual)
}
