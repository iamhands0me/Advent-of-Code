import Algorithms
import Foundation

let puzzle = """
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
"""

let product = puzzle
    .components(separatedBy: .newlines)
    .compactMap(Int.init)
    .grouped(by: \.self)
    .mapValues(\.count)
    .max(count: 3) { $0.value < $1.value }
    .map(\.key)
    .reduce(1, *)
