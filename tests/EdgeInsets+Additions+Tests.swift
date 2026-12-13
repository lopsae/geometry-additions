//
//  GeometryAdditions
//  Created by Maic Lopez Saenz.
//


import GeometryAdditions

import Testing
import SwiftUI


struct EdgeInsetsAdditionsTests {

    @Test func arrayLiteral() {
        let twoValues: EdgeInsets = [5, 7]
        #expect(twoValues.top      == 7)
        #expect(twoValues.leading  == 5)
        #expect(twoValues.bottom   == 7)
        #expect(twoValues.trailing == 5)
        #expect(twoValues == [5, 7])

        let fourValues: EdgeInsets = [4, 5, 7, 9]
        #expect(fourValues.top      == 4)
        #expect(fourValues.leading  == 5)
        #expect(fourValues.bottom   == 7)
        #expect(fourValues.trailing == 9)
        #expect(fourValues == [4, 5, 7, 9])
    }


    @Test func inits() {
        #expect(EdgeInsets(all: 7) == [7, 7, 7, 7])
        #expect(EdgeInsets(horizontal: 5, vertical: 7) == [5, 7])
    }


    @Test func staticAccessors() {
        #expect(EdgeInsets.zero == [0, 0, 0, 0])

        #expect(EdgeInsets.horizontal(7) == [0, 7, 0, 7])
        #expect(EdgeInsets.vertical(7)   == [7, 0, 7, 0])
    }


    @Test func properties() {
        let positive: EdgeInsets = [4, 5, 7, 9]
        #expect(positive.negative == [-4, -5, -7, -9])

        let negative: EdgeInsets = [-4, -5, -7, -9]
        #expect(negative.negative == [4, 5, 7, 9])
    }


    @Test func subscriptEdge() {
        let insets: EdgeInsets = [4, 5, 7, 9]

        #expect(insets[edge: .top]      == 4)
        #expect(insets[edge: .leading]  == 5)
        #expect(insets[edge: .bottom]   == 7)
        #expect(insets[edge: .trailing] == 9)

        #expect(insets[horizontal: .leading]  == 5)
        #expect(insets[horizontal: .trailing] == 9)

        #expect(insets[vertical: .top]    == 4)
        #expect(insets[vertical: .bottom] == 7)
    }

}
