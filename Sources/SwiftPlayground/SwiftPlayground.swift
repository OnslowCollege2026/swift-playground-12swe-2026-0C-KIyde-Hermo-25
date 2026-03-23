// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct SwiftPlayground {
    static func main() throws {
        let size = 6
        
        //the board you are playing on
        var ocean = Array(repeating: Array(repeating: "~", count: size), count: size)
        
        // A record of guesses that have made
        var guesses = Array(repeating: Array(repeating: "~", count: size), count: size)
        
        //Manually place the ships
        ocean[1][3] = "S"
        ocean[2][3] = "S"
        ocean[4][0] = "S"
        ocean[5][4] = "S"
        
    }
}
        /// Parameter:
        /// - board: The 2D grid to display.
        func printBoard(_ board: [[String]]) {
            var columnLabels = ""
            for i in 1...board.count {
        columnLabels = columnLabels + "\(i)"
        }
        print(columnLabels)

        for (index, row) in board.enumerated() {
            var rowString = "\(index)"
        }
}

/// Parameters:
/// - row: The row index for the guess.
/// - col: The column index for the guess.
/// - ocean: The hidden ships grid.
/// - guesses: The player's current guesses grid.
///
/// Returns: The updated guesses grid after the guess is applied.
func processGuess(row: Int, col: Int, ocean: [[String]], guesses: [[String]]) -> [[String]] {
    guard row >= 1, row <= ocean.count, col >= 1, col <= ocean[0].count else {
        print("Your guess is invalid. Try again.")
        return guesses
    }

    guard guesses[row - 1][col - 1] == "O" || guesses[row - 1][col - 1] == "X" else {
        print("You've already guessed")
        return guesses
    }

    guard guesses[row - 1][row - 1] != "~" else {
        print("You've missed")
        return guesses
    }

    print("You've sunken my ship")
    var newGuesses = guesses
    newGuesses[row - 1][col - 1]
    return newGuesses
}

