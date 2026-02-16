// The Swift Programming Language
// https://docs.swift.org/swift-book

func readNumber(prompt: String) -> Double {
    print(prompt)
        var returnValue = -1.0
        guard let userInputLength = readLine(), let number = Double(userInputLength), number >= 0 else{
            print("Invalid number")
            return readNumber(prompt: prompt)
        }
        returnValue = number
        return returnValue
}
@main
struct SwiftPlayground {
    static func main() {
        let maximunFurnitureVolume = 2.0 
        //part three & one askes and store data that the user inputs

let roomLength = readNumber(prompt: "Enter the room lenght:")
let roomWidth = readNumber(prompt: "Enter the room width:")
let roomHeight = readNumber(prompt: "Enter the room heigth:")

                        //part five creates a list of arrays of furnitures (Items list starts with "0")
                        let furnitureVolumes = [1.2, 0.8, 2.5, 0.6, 1.0]
                        var totalFurnitureVolume: Double = 0.0
                        var volume: Double = 0.0


                            for (items, furnitureVolumes) in furnitureVolumes.enumerated() {
                            print("Item \(items + 1): \(furnitureVolumes)m³")
                            //part six checks if the items are over
                            if furnitureVolumes >= maximunFurnitureVolume {
                                print("Oversized items detected")
                            }
                            totalFurnitureVolume = totalFurnitureVolume + furnitureVolumes
                            print(" Total furniture volume: \(totalFurnitureVolume)m³") //half of part seven
                            }


                                //part two calculates the area
                                let area = roomLength * roomWidth
                                print("Room area: \(area)m²")  
                                //part four calculates the volume
                                volume = roomLength * roomWidth * roomHeight
                                print("Room volume: \(volume)m³")


                                let usableVolume = volume - totalFurnitureVolume 
                                print("Usable volume: \(usableVolume)m³")
                }
            }

