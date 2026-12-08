class Solution {
    func maxArea(_ heights: [Int]) -> Int {
        var maxWater = 0

        var l = 0
        var r = heights.count - 1

        while l < r {
            let leftBar = heights[l]
            let rightBar = heights[r]

            let minBar = min(leftBar, rightBar)
            let width = r - l

            maxWater = max(maxWater, minBar*width)

            if leftBar > rightBar {
                r -= 1
            } else {
                l += 1
            }
        }

        return maxWater
    }
}
