//
//  GeometryAdditions
//  Created by Maic Lopez Saenz.
//


import GeometryAdditions

import CoreGraphics
import Testing


struct CGPointAdditionsTests {

    @Test func arrayLiteral() {
        let point: CGPoint = [5, 7]

        #expect(point.x == 5)
        #expect(point.y == 7)
    }


    @Test func initBoth() {
        #expect(CGPoint(both: 5) == [5, 5])
        #expect(CGPoint(both: 7) == [7, 7])
    }


    @Test func initOnAxis() {
        let hPoint: CGPoint = .init(on: .horizontal, along: 5, across: 7)
        #expect(hPoint == [5, 7])

        let vPoint: CGPoint = .init(on: .vertical, along: 5, across: 7)
        #expect(vPoint == [7, 5])
    }


    @Test func setting() {
        let point: CGPoint = [5, 7]

        #expect(point.setting() == [5, 7])

        #expect(point.setting(x: 1) == [1, 7])
        #expect(point.setting(y: 2) == [5, 2])
        #expect(point.setting(x: 1, y: 2) == [1, 2])
    }


    @Test func addingComponents() {
        let point: CGPoint = [5, 7]

        #expect(point.adding()             == [5, 7])
        #expect(point.adding(x: 3)         == [8, 7])
        #expect(point.adding(y: 4)         == [5, 11])
        #expect(point.adding(x: 3, y: 4)   == [8, 11])
        #expect(point.adding(x: -8, y: -9) == [-3, -2])
    }


    @Test func addingPoint() {
        var point: CGPoint = [5, 7]

        #expect(point.adding(point: .zero)    == [5, 7])
        #expect(point.adding(point: [3, 4])   == [8, 11])
        #expect(point.adding(point: [-8, -9]) == [-3, -2])

        point.add(point: [3, 4])
        #expect(point == [8, 11])
    }


    @Test func addingSize() {
        let point: CGPoint = [5, 7]

        #expect(point.adding(size: .zero) == [5, 7])
        #expect(point.adding(size: [6, 9]) == [11, 16])
    }


    @Test func addingAlong() {
        let point: CGPoint = [5, 7]

        #expect(point.adding(.zero, along: .horizontal) == [5, 7])
        #expect(point.adding(.zero, along: .vertical)   == [5, 7])

        #expect(point.adding(6, along: .horizontal) == [11, 7])
        #expect(point.adding(6, along: .vertical)   == [5,  13])

        #expect(point.adding(6, orthogonal: 9, along: .horizontal) == [11, 16])
        #expect(point.adding(6, orthogonal: 9, along: .vertical)   == [14,  13])
    }


    @Test func addingTowards() {
        let point: CGPoint = [5, 7]

        #expect(point.adding(.zero, towards: .top)      == [5, 7])
        #expect(point.adding(.zero, towards: .leading)  == [5, 7])
        #expect(point.adding(.zero, towards: .bottom)   == [5, 7])
        #expect(point.adding(.zero, towards: .trailing) == [5, 7])

        #expect(point.adding(6, towards: .top)      == [5,  1])
        #expect(point.adding(6, towards: .trailing) == [11, 7])
        #expect(point.adding(6, towards: .bottom)   == [5,  13])
        #expect(point.adding(6, towards: .leading)  == [-1, 7])

        #expect(point.adding(6, orthogonal: 9, towards: .top)      == [14, 1])
        #expect(point.adding(6, orthogonal: 9, towards: .trailing) == [11, 16])
        #expect(point.adding(6, orthogonal: 9, towards: .bottom)   == [-4, 13])
        #expect(point.adding(6, orthogonal: 9, towards: .leading)  == [-1, -2])
    }


    @Test func multiplying() {
        let point: CGPoint = [5, 7]

        #expect(point.multiplying(by: 1)     == [5, 7])
        #expect(point.multiplying(by: 2)     == [10, 14])
        #expect(point.multiplying(by: 0.5)   == [2.5, 3.5])
        #expect(point.multiplying(by: -1)    == [-5, -7])
        #expect(point.multiplying(by: .zero) == .zero)
    }


    @Test func rounded() {
        let point: CGPoint = [5.5, 8.5]

        #expect(point.rounded()                         == [6, 9])
        #expect(point.rounded(.toNearestOrAwayFromZero) == [6, 9])
        #expect(point.rounded(.toNearestOrEven)         == [6, 8])
        #expect(point.rounded(.down)                    == [5, 8])
        #expect(point.rounded(.up)                      == [6, 9])
    }


    @Test func hadamardByPoint() {
        let point: CGPoint = [5, 7]

        #expect(point.hadamard(by: .zero)  == .zero)
        #expect(point.hadamard(by: [0, 1]) == [0, 7])
        #expect(point.hadamard(by: [1, 0]) == [5, 0])

        #expect(point.hadamard(by: [1, 1])   == [5, 7])
        #expect(point.hadamard(by: [2, 3])   == [10, 21])
        #expect(point.hadamard(by: [0.5, 2]) == [2.5, 14])
        #expect(point.hadamard(by: [-1, -2]) == [-5, -14])
    }


    @Test func hadamardBySize() {
        let point: CGPoint = [5, 7]

        #expect(point.hadamard(bySize: .zero)    == .zero)
        #expect(point.hadamard(bySize: [0, 1]) == [0, 7])
        #expect(point.hadamard(bySize: [1, 0]) == [5, 0])

        #expect(point.hadamard(bySize: [1, 1])   == [5, 7])
        #expect(point.hadamard(bySize: [2, 3])   == [10, 21])
        #expect(point.hadamard(bySize: [0.5, 2]) == [2.5, 14])
        #expect(point.hadamard(bySize: [-1, -2]) == [-5, -14])
    }

}
