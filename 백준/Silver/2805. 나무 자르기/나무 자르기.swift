let goal = readLine()!.split(separator: " ").map { Int(String($0))! }[1]
let trees = readLine()!.split(separator: " ").map { Int(String($0))! }
var minHeight = 0
var maxHeight = trees.max()!
var middleHeight: Int {
    (minHeight + maxHeight) / 2
}
var answer = 0

while minHeight <= maxHeight {
    if cut(height: middleHeight) < goal {
        maxHeight = middleHeight - 1
    } else {
        answer = max(answer, middleHeight)
        minHeight = middleHeight + 1
    }
}

print(answer)

func cut(height: Int) -> Int {
    var sum = 0
    trees.forEach {
        sum += ($0 - height >= 0) ? ($0 - height) : 0
    }

    return sum
}