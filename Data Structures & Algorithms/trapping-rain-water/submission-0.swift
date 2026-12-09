class Solution {
    func trap(_ height: [Int]) -> Int {
        var l = 0
        var r = height.count - 1

        var lMax = 0
        var rMax = 0

        var water = 0

        while l < r {
            let lBar = height[l]
            let rBar = height[r]

            if lBar > rBar {

                if rBar < rMax {
                    water += rMax - rBar
                } else {
                    rMax = rBar
                }

                r -= 1
            } else {
                if lBar < lMax {
                    water += lMax - lBar
                } else {
                    lMax = lBar
                }

                l += 1
            }
        }

        return water
    }
}
