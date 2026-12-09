let input = readLine()!.split(separator: " ").compactMap { Int(String($0))! }
let goal = input[1]
var lines: [Int] = []
for _ in 0..<input[0] {
    lines.append(Int(String(readLine()!))!)
}
var answer = 1

var (small, large) = (1, lines.max()!)

while small <= large {
    let middle = (small + large) / 2
    let n = lines.reduce(0) { $0 + $1 / middle }

    if n < goal {
        large = middle - 1
    } else {
        answer = max(answer, middle)
        small = middle + 1
    }
}

print(answer)
