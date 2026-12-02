import Algorithms

let puzzle = "rybryb"

// Part 1
let distance = puzzle
    .compactMap { [order = Dictionary(uniqueKeysWithValues: zip("roygbv", 0...))] in
        order[$0]
    }
    .reduce(0) { distance, p in
        ((distance + 1)...)
            .first {
                $0 % 6 == p
            } ?? .max
    }

// Part 2
let maxDistance = ("r" + puzzle)
    .compactMap { [order = Dictionary(uniqueKeysWithValues: zip("oygbvr", 1...))] in
        order[$0]
    }
    .grouped(by: \.self)
    .sorted {
        $0.key > $1.key
    }
    .flatMap(\.value)
    .adjacentPairs()
    .map { (p0: Int, p1: Int) -> Int in
        p1 - p0 + 6
    }
    .reduce(0, +)
