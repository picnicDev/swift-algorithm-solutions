let input = readLine()!.split(separator: " ").compactMap { Int(String($0))! }
var houses: [Int] = []
for i in 0..<input[0] {
    houses.append(Int(readLine()!)!)
}
houses = houses.sorted()
var (small, large) = (1, houses.last! - houses.first!)

while small <= large {
    let distance = (small + large) / 2
    if canInstall(with: distance) {
        small = distance + 1
    } else {
        large = distance - 1
    }
}

print(large)

func canInstall(with distance: Int) -> Bool {
    var remain = input[1]
    var next = houses.first!
    for i in houses {
        if i >= next {
            remain -= 1
            next = (i + distance)
        }
    }
    return remain <= 0
}