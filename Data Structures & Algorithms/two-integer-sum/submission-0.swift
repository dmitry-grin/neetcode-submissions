class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var seen = [Int: Int]()
        var match = [Int]()
        
        for (idx, value) in nums.enumerated() {
            let needed = target - value
            
            if let matchVal = seen[needed] {
                return [matchVal, idx]
            } else {
                seen[value] = idx
            }
        }
        
        return match
    }
}