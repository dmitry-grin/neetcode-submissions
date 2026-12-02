class Solution {

    func encode(_ strs: [String]) -> String {
        var output = ""
        
        for str in strs {
            output += "\(str.count)#"
            output += str
        }
        
        return output
    }

    func decode(_ str: String) -> [String] {
        let chars = Array(str)
        var decoded = [String]()
        var i = 0
        
        while i < str.count {
            var j = i
            
            while chars[j] != "#" {
                j += 1
            }
            
            let length = Int(String(chars[i..<j]))!
            
            i = j + 1
            let end = i + length
            
            let substr = String(chars[i..<end])
            decoded.append(substr)
            i = end
        }
        
        return decoded
    }
}
