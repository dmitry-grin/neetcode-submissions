class Solution {
    func threeSum(_ nums: [Int]) -> [[Int]] {
        var result = Set<[Int]>()
        let items = nums.sorted()
        
        for i in 0..<items.count {
            var left = i + 1
            var right = items.count - 1
            
            while left < right {
                let first = items[i]
                let second = items[left]
                let third = items[right]
                
                let sum = first + second + third
                
                if sum < 0 {
                    left += 1
                } else if sum > 0 {
                    right -= 1
                } else {
                    result.insert([first, second, third])
                    left += 1
                    right -= 1
                }
            }
        }
        
        return Array(result)
    }
}
