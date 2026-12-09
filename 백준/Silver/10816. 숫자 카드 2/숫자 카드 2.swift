let _ = readLine()
let numbers = readLine()!.split(separator: " ").map { Int(String($0))! }
var numbersDic: [Int: Int] = [:]
let _ = readLine()
let givenNumbers = readLine()!.split(separator: " ").map { Int(String($0))! }
var result: [String] = []

for i in numbers {
    numbersDic[i, default: 0] += 1
}

givenNumbers.forEach {
    result.append(numbersDic[$0] == nil ? "0" : String(numbersDic[$0]!))
}

print(result.joined(separator: " "))