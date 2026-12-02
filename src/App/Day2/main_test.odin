package main

import "core:testing"

@(test)
test_part1 :: proc(t: ^testing.T) {
    // Arrange
    testCase :: struct {
        input: string,
        expected: int,
    }

    cases := []testCase{
        {input = "roygbv", expected = 11},
        {input = "vbgyor", expected = 30},
        {input = "vvvvvv", expected = 35},
    }

    // Act
    for testcase in cases {

        // Assert
        actual := part1(testcase.input)
        testing.expect(t, testcase.expected == actual)
    }
}

@(test)
test_optimize_instructions :: proc(t: ^testing.T) {
    // Arrange
    program := "vrvbvg"
    expected := "rvvvbg"

    // Act
    actual := optimize_instructions(program)

    // Assert
    testing.expect(t, expected == actual)
}
