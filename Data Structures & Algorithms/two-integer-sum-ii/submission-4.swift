class Solution {
    func twoSum(_ numbers: [Int], _ target: Int) -> [Int] {
        var dummy = [Int]()
        
        var l = 0
        var r = numbers.count - 1
        
        while l < r {
            let left = numbers[l]
            let right = numbers[r]
            
            if left + right > target {
                r -= 1
            }
            
            if left + right < target {
                l += 1
            }
            
            if  left + right == target {
                return [l + 1, r + 1]
            }
        }
        
        return dummy
    }
}
