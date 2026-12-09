let input = Int(readLine()!)!

func dfs(n: Int, from: Int, to: Int) -> [(Int, Int)] {    
    if n == 1 { 
        return [(from, to)]
    }

    let temp = [1, 2, 3].filter { $0 != from && $0 != to }.first!
    return  dfs(n: n-1, from: from, to: temp) + [(from, to)] + dfs(n: n-1, from: temp, to: to)

}

let answer = dfs(n: input, from: 1, to: 3)
let sequence = answer.map { "\($0.0) \($0.1)\n"}.joined()
print(answer.count)
print(sequence)

