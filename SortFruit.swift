import Foundation

func sortFruit(_ fruit: [String]) -> Int {
    var fruit = fruit // creating a local copy for inplace array modifications
    var swaps = 0 // output of total swaps needed
    // using a 2 pointer solution
    for i in 0..<fruit.count { // i pointer moves from left to right
      if fruit[i] == "a" {
        var j = i // j pointer moves from right to left
        while j > 0 && fruit[j - 1] == "o" {
          fruit.swapAt(j - 1, j) // swaps values corresponding to the 2 pointers
          swaps += 1
          j -= 1
        }
      }
    }
    return swaps
}

// --- Do not modify below this line ---
if let line = readLine() {
    // Cleans brackets, quotes, and commas so both `o a a` and `["o", "a", "a"]` work
    let cleaned = line.replacingOccurrences(of: "[", with: "")
                      .replacingOccurrences(of: "]", with: "")
                      .replacingOccurrences(of: "\"", with: "")
                      .replacingOccurrences(of: "'", with: "")
                      .replacingOccurrences(of: ",", with: " ")
    
    let fruit = cleaned.split(separator: " ").map { String($0) }
    print(sortFruit(fruit))
} else {
    print(sortFruit([]))
}

// [o, a, a]
// i = 0, f[0] = o
// i = 1, f[1] = a
// j = 1
// f = [a, o, a]
// swaps = 1
// i = 2, f[2] = a
// j = 2
// f = [a, a, o]
// swaps = 2
