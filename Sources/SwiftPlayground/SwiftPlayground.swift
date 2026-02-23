// The Swift Programming Language
// https://docs.swift.org/swift-book

@main
struct SwiftPlayground {
    static func main() {

func myFirstFunc(){

}

func eggStoreMenu() {
    print("==== Egg Shop ====")
    print("1.   Add eggs")
    print("2.   Sell eggs")
    print("3.   Show current stock")
    print("4.   Show total eggs sold")
    print("5.   Exit")
    print("Choose an option:")
    return
}
eggStoreMenu()
if let userInput = readLine(), let option = Int(userInput) {
    print("Option \(option) has been seclected")
} else {
    print("Please selcect a number")
    
}

}
}