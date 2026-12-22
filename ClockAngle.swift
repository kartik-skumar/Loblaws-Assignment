import Foundation

func clockAngle(hour: Int, minute: Int) -> Double {
    // Write your code here
    //output
    var angle = 0.0 
    // normalizing to a 12 hour clock
    let normalizedHour = hour % 12 
    // validation
    if hour < 0 && hour > 23 {
      return angle
    }
    if minute < 0 && minute > 59 {
      return angle
    }
    
    // calculating hand positions
    let hourAngle = Double(normalizedHour) * 30.0 + (0.5 * Double(minute))
    let minuteAngle = Double(minute) * 6.0
    // calcuate absolute difference (should be positive number)
    let diff = abs(hourAngle - minuteAngle)
    // calcualte smallest angle
    angle = min(diff, 360 - diff)
    return angle
}

// --- Do not modify below this line ---
if let line = readLine() {
    let parts = line.split(separator: " ").compactMap { Int($0) }
    if parts.count >= 2 {
        let result = clockAngle(hour: parts[0], minute: parts[1])
        // Formats whole numbers without ".0" (e.g., 75) and keeps decimals (e.g., 157.5)
        if result.truncatingRemainder(dividingBy: 1) == 0 {
            print(Int(result))
        } else {
            print(result)
        }
    }
}

// h = 3, m = 30
// nh = 3 % 12 = 3
// hourAngle = 90 + 15 = 105
// minAngle = 30 *6 = 180
// diff = 105 - 180 = 75
// min(75, 285) = 75
