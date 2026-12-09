let n = Int(readLine()!)!
var board: [[Int]] = []
var answer = [0, 0]

for _ in 0..<n {
    board.append(readLine()!.split(separator: " ").map { Int(String($0))! })
}

let result = cut(board: board)
print(result[0])
print(result[1])

func cut(board: [[Int]]) -> [Int] {
    var isWhiteBoard: Bool {
        for line in board {
            for box in line {
                if box == 1 { return false }
            }
        }

        return true
    }
    var isBlueBoard: Bool {
        for line in board {
            for box in line {
                if box == 0 { return false }
            }
        }

        return true
    }
    if isWhiteBoard { return [answer[0] + 1, answer[1]] }
    if isBlueBoard { return [answer[0], answer[1] + 1] }

    let quater1 = board[0..<board.count/2].map { Array($0[0..<board.count/2]) }
    let quater2 = board[0..<board.count/2].map { Array($0[(board.count/2)...]) }
    let quater3 = board[(board.count/2)...].map { Array($0[0..<board.count/2]) }
    let quater4 = board[(board.count/2)...].map { Array($0[(board.count/2)...]) }
    let result1 = cut(board: quater1)
    let result2 = cut(board: quater2)
    let result3 = cut(board: quater3)
    let result4 = cut(board: quater4)
    
    return [result1[0] + result2[0] + result3[0] + result4[0], result1[1] + result2[1] + result3[1] + result4[1]]
}