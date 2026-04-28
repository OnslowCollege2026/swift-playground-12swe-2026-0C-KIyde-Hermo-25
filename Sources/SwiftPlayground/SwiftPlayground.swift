// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation
@main
struct SwiftPlayground {
    static func main() {
        // constants and variables.
        ///the vocabulary to test the users
        /// 1 target word, 1 right answer and 2 wrong answer
        let vocabulary = [
            ["Hello",        "Konnichiwa", "Konbanwa", "Sayonara", "Arigatoo"],
            ["Good evening", "Konnichiwa", "Konbanwa", "Sayonara", "Arigatoo"],
            ["Good bye",     "Konnichiwa", "Konbanwa", "Sayonara", "Arigatoo"],
            ["Thank you",    "Konnichiwa", "Konbanwa", "Sayonara", "Arigatoo"],
        ]

        /// the indice of the question that the user got wrong
        var incorrectIndice: [Int] = []

        /// the number of wrong questions 1st time around
        let incorrectCount = 0

        // number of questions right
        var correctCount = 0
        
        //loop until all questions are asked
        while correctCount < vocabulary.count {

        // show questions
        let englishWord = vocabulary[incorrectCount][0]
        let correctWord = vocabulary[incorrectCount][1]
        let otherWord = vocabulary[incorrectCount].dropFirst().shuffled()
        // present possible answers
        print("Please translate \(englishWord)")
        otherWord.forEach { answer in
            print("- \(answer)")
        }
        
        if let userInput = readLine(), userInput.lowercased() == correctWord.lowercased() {
            correctCount = correctCount + 1
            print("Correct")
        } else {
            incorrectIndice.append(incorrectCount)
            print("Wrong, answer is \(correctWord)")
        }
        correctCount = correctCount + 1
        }
        
        while incorrectIndice.count > 0 {
        
        let index = incorrectIndice[0]

        let englishWord = vocabulary[index][0]
        let correctWord = vocabulary[index][1]
        let otherWord = vocabulary[index].dropFirst().shuffled()
        // present possible answers
        print("Please translate \(englishWord)")
        otherWord.forEach { answer in
            print("- \(answer)")
        }
        
        if let userInput = readLine(), userInput.lowercased() == correctWord.lowercased() {
            incorrectIndice.removeFirst()
            print("Correct")
        } else {
            
            print("Wrong, answer is \(correctWord)")
        }
        }
        // check if usees are right

        // If not, note it ask it later
        }

    }
