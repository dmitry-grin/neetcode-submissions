class Solution {
    func hasDuplicate(_ nums: [Int]) -> Bool {
        var mapCount: [Int: Int] = [:]
        
        var hasDuplicate = false
        
        for num in nums {
            mapCount[num, default: 0] += 1
            
            if mapCount[num, default: 0] > 1 {
                hasDuplicate = true
            }
        }
        
        return hasDuplicate
    }
}
