class Solution {
    func maxProfit(_ prices: [Int]) -> Int {
        var end = 1
        var start = 0

        var maxProfit = 0
        var currentMin = prices.first

        while end <= prices.count - 1 {
            if prices[end] > prices[start] {
                maxProfit = max(maxProfit, prices[end] - prices[start])
            } else if prices[end] < prices[start] {
                start = end
            }

            end += 1
        }

        return maxProfit
    }
}
