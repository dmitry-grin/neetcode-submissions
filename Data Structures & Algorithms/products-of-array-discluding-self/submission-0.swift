class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
        var ans = [Int]()
        
        var prefix = [Int]()
        var suffix = [Int](repeating: 1, count: nums.count + 1)
        // assume the most left and right is 1 to compute first and last values from input
        prefix.append(1)
        
        for (idx, num) in nums.enumerated() {
            let current = idx + 1
            let left = prefix[current - 1]
            prefix.append(left * num)
        }
        
        for i in stride(from: nums.count, through: 1, by: -1) {
            suffix[i - 1] = suffix[i] * nums[i - 1]
        }
        
        for i in 0..<nums.count {
            ans.append(prefix[i] * suffix[i + 1])
        }
        
        return ans
    }
}
