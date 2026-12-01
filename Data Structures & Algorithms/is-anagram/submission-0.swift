class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        var charMap = [Character : Int ]()
        
        for char in s {
            charMap[char, default: 0] += 1
        }
        
        for char in t {
            charMap[char, default: 0] -= 1
        }
        
        var isAnagram = true
        
        for value in charMap.values {
            if value != 0 {
                isAnagram = false
            }
        }
        
        return isAnagram
    }
}
