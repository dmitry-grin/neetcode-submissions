class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        var maxLength = 0
        var dict = [Character: Int]()
        let charsArr = Array(s)
        var start = 0
        var end = 0
        
        while end < charsArr.count {
            let incomingChar = charsArr[end]
            
            if let savedIdx = dict[incomingChar] {
                start = max(start, savedIdx + 1)
            }
            
            dict[incomingChar] = end
            maxLength = max(maxLength, end - start + 1)
            end += 1
        }
        
        return maxLength
    }
}