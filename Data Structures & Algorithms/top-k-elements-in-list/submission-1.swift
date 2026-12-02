class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        var count = [Int: Int]()
        
        for num in nums {
            count[num, default: 0] += 1
        }
        
        var topFreq = [Int]()
        
        var buckets = [Int: [Int]]()
        
        for idx in 1..<nums.count + 1 {
            buckets[idx] = []
        }
        
        for (key, value) in count {
            buckets[value]?.append(key)
        }
        
        for freq in stride(from: nums.count, through: 1, by: -1) {
            if let bucket = buckets[freq] {
                for num in bucket {
                    if topFreq.count == k {
                        return topFreq
                    }
                    topFreq.append(num)
                }
            }
        }
        
       
        
        return topFreq
    }
}