// The Swift Programming Language
// https://docs.swift.org/swift-book
import Foundation
@main
struct SwiftPlayground {
    static func main() {
        // constants and variables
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
        var incorrectCount = 0
        
        // number of questions right
        var correctCount = 0
        //loop until all questions are asked
        
        while correctCount < vocabulary.count {
        // show questions
        print("Translate '\(vocabulary[correctCount][0])' to Japanese")
        // present possible answers
        print(vocabulary[correctCount][1])
        correctCount = vocabulary.count
        // check if usees are right

        // If not, note it ask it later
        }
    }
}