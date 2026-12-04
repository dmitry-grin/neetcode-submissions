class Solution {
    func longestConsecutive(_ nums: [Int]) -> Int {
        let numsSet = Set(nums)
        
        var longestSequence = 0
        
        for num in numsSet {
            guard !numsSet.contains(num - 1) else { continue }
            
            var next = num + 1
            var currentLongest = 1
            
            while numsSet.contains(next) {
                next += 1
                currentLongest += 1
            }
            
            longestSequence = max(longestSequence, currentLongest)
        }
        
        return longestSequence
    }
}
