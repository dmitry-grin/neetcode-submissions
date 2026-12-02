class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        var count = [Int: Int]()
        var topFreq = [Int]()
        
        for num in nums {
            count[num, default: 0] += 1
        }
        
        var lifes = k
        
        while lifes > 0 {
            let entry = count.max(by: { $0.value < $1.value })
            
            topFreq.append(entry?.key ?? 0)
            
            count.removeValue(forKey: entry?.key ?? 0)
            lifes -= 1
        }
        
        return topFreq
    }
}
