let N = Int(readLine()!)!
let numbers = Set(readLine()!.split(separator: " ").map { Int(String($0))! })
let M = Int(readLine()!)!
let givenNumbers = readLine()!.split(separator: " ").map {
    Int(String($0))! }
var result: [String] = []

for i in givenNumbers {
    result.append(numbers.contains(i) ? "1" : "0")
}

print(result.joined(separator: " "))