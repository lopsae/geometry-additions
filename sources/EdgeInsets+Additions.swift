//
//  GeometryAdditions
//  Created by Maic Lopez Saenz.
//


public import SwiftUI


// MARK: - ArrayLiteral


extension EdgeInsets: @retroactive ExpressibleByArrayLiteral {

    /// Creates an instance from a two- or four-element array literal.
    ///
    /// For a two-element array, the first element is used for the _horizontal_ edges, and the
    /// second for the _vertical_.
    ///
    /// For a four-element array, the elements are used in order for the `top`, `leading`, `bottom`,
    /// and `trailing` edges.
    ///
    /// - Parameter elements: A two- or four-element array literal containing the edge inset values.
    ///
    /// - Note:
    /// The array literal **must** contain two or four elements; otherwise the call will trigger a
    /// precondition failure.
    public init(arrayLiteral elements: CGFloat...) {
        if elements.count == 2 {
            self.init(
                horizontal: elements[0],
                vertical:   elements[1]
            )
            return
        }
        if elements.count == 4 {
            self.init(
                top:      elements[0],
                leading:  elements[1],
                bottom:   elements[2],
                trailing: elements[3]
            )
            return
        }
        preconditionFailure("EdgeInsets expressed as an array literal must have exactly 2 or 4 elements: \(elements)")
    }

}


// MARK: - Initializers


extension EdgeInsets {

    @inlinable
    public init(all value: CGFloat) {
        self.init(top: value, leading: value, bottom: value, trailing: value)
    }


    @inlinable
    public init(horizontal: CGFloat, vertical: CGFloat) {
        self.init(
            top:      vertical,
            leading:  horizontal,
            bottom:   vertical,
            trailing: horizontal)
    }

}


// MARK: - Static Accessors


extension EdgeInsets {

    public static let zero: Self = .all(.zero)


    @inlinable
    public static func all(_ value: CGFloat) -> Self {
        .init(top: value, leading: value, bottom: value, trailing: value)
    }


    @inlinable
    public static func horizontal(_ value: CGFloat) -> Self {
        .init(
            top:      .zero,
            leading:  value,
            bottom:   .zero,
            trailing: value)
    }


    @inlinable
    public static func vertical(_ value: CGFloat) -> Self {
        .init(
            top:      value,
            leading:  .zero,
            bottom:   value,
            trailing: .zero)
    }

}


// MARK: - Properties


extension EdgeInsets {

    public var negative: Self {
        .init(
            top:    -top,    leading:  -leading,
            bottom: -bottom, trailing: -trailing
        )
    }

}



// MARK: - Edges


extension EdgeInsets {

    public subscript(edge edge: Edge) -> CGFloat {
        switch edge {
        case .top:      top
        case .leading:  leading
        case .bottom:   bottom
        case .trailing: trailing
        }
    }

    public subscript(horizontal edge: HorizontalEdge) -> CGFloat {
        switch edge {
        case .leading:  leading
        case .trailing: trailing
        }
    }

    public subscript(vertical edge: VerticalEdge) -> CGFloat {
        switch edge {
        case .top:    top
        case .bottom: bottom
        }
    }

}
