let input = readLine()!.split(separator: " ").compactMap { Int($0) }
let N = input[0]
let choice = input[1]

let arr = Array(1...N)
let combinationResult = combinations(arr, r: choice)
var result: [String] = []

for item in combinationResult {
    let permutationResult = permutations(item)
    permutationResult.forEach {
        result.append($0.map { String($0) }.joined(separator: " "))
    }
}

result = result.sorted()
let printResult = result.joined(separator: "\n")

print(printResult)



func combinations<T>(_ arr: [T], r: Int) -> [[T]] {
    var selected: [T] = []
    var result: [[T]] = []

    func backtrack(_ start: Int) {
        if selected.count == r {
            result.append(selected)
            return
        }

        let needed = r - selected.count
        let lastCandidate = arr.count - needed

        guard start <= lastCandidate else { return }

        for index in start...lastCandidate {
            selected.append(arr[index])
            backtrack(index+1)
            selected.removeLast()
        }
    }

    backtrack(0)
    return result    
}

func permutations<T>(_ arr: [T]) -> [[T]] {
    var arr = arr
    var result: [[T]] = []

    func backtrack(_ position: Int) {
        if position == arr.count {
            result.append(arr)
            return
        }

        for index in position..<arr.count {
            arr.swapAt(index, position)
            backtrack(position+1)
            arr.swapAt(index, position)
        }
    }


    backtrack(0)
    return result
}