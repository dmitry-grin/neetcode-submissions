class Solution {
    func isPalindrome(_ s: String) -> Bool {
        let charArray = Array(s.lowercased().filter { $0.isLetter || $0.isNumber })
        
        
        var left = 0
        var right = charArray.count - 1
        
        while left < right {
            let leftChar = charArray[left]
            let rightChar = charArray[right]
            
            if leftChar != rightChar {
                return false
            }
            
            left += 1
            right -= 1
        }
        
        return true
    }
}