class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var anagramMap = [String: [String]]()

        for str in strs {
            let sortedKey = String(str.sorted())
            
            anagramMap[sortedKey, default: []].append(str)
        }
        
        return Array(anagramMap.values)
    }
}
