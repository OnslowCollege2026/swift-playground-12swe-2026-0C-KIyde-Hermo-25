// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct SwiftPlayground {
    static func main() {
        
let temperature = [
    [10, 20, 30, 40],
    [50, 60, 70, 80],
    [90, 100, 110, 120]
]
let totalTemperature = temperature[1][0] + temperature[1][1] + temperature[1][2] + temperature[1][3]
let averageTemperature = totalTemperature / 4
print(temperature[0])
print(temperature[1][3])
print(temperature[2][1])
print(averageTemperature)

let table = [
    [2, 4, 6],
    [8, 10, 12],
    [14, 16, 18]
]
var numTable = 0
for row in table {
    for value in row {
        print(value)
        numTable += 1
    }
}
print("Value is: \(numTable)")

let desk = [
    [3, 5, 7, 9],
    [2, 4],
    [8, 6, 1],
    [10]
]
print(desk)
func columnTotal(in desk: [[Int]], column: Int) {
    
}
}
}