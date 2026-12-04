class Solution {
    func isValidSudoku(_ board: [[Character]]) -> Bool {
        var rows = Array(repeating: Set<Character>(), count: 9)
        var columns = Array(repeating: Set<Character>(), count: 9)
        var boxes = Array(repeating: Set<Character>(), count: 9)
        
        for r in 0..<board.count {
            for c in 0..<board[r].count {
                
                let box = (r / 3) * 3 + c / 3
                let value = board[r][c]
                
                if value == "." {
                    continue
                }
                
                let hasRowsDuplicate = rows[r].contains(value)
                let hasColDuplicate = columns[c].contains(value)
                let hasBoxDuplicate = boxes[box].contains(value)
                
                if hasRowsDuplicate || hasColDuplicate || hasBoxDuplicate {
                    return false
                }
                
                rows[r].insert(value)
                columns[c].insert(value)
                boxes[box].insert(value)
                
            }
        }
        
        return true
    }
}
