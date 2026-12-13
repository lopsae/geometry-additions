Release Notes
=============

v0.6.3 - More Additions
-----------------------
In development.


v0.6.3 - More Additions
-----------------------
Released 2026 December 12th.
+ Added `CGPoint.init(on:along:across:)` and `init(both:)`.
+ Added `CGPoint` functions:
    + `setting(x:y:)`.
    + `adding(_:orthogonal:along:)`.
    + `adding(_:orthogonal:towards:)`.
    + `rounded(_:)`.
+ Added `CGSize.init(on:along:across:)`
+ Added `CGSize` functions:
    + `length(along:)`.
    + `mappingComponents(_:)`.
+ Added `CGRect/edgeCenterPoint(on:)` function.
+ Added `EdgeInsets.init(arrayLiteral:)`, `zero`, and `negative`.
+ Renamed the `HorizontalEdge`/`VerticalEdge` overloads of `EdgeInsets/subscript(edge:)` into `subscript(horizontal:)` and `subscript(vertical:)`.


v0.6.2 - More Additions
-----------------------
Released 2026 October 29th.
+ Renamed `CGPoint/offset` functions to `adding`.
+ Renamed `CGRect/offset` function to `offsetting`.
+ Added `CGPoint/add(point:)` function.
+ Added `CGRect/topCenterPoint`, `leadingCenterPoint`, `bottomCenterPoint`, and `trailingCenterPoint` properties.
+ Added `CGRect/horizontalBisector` and `verticalBisector` properties.
+ Added `CGRect/envelop` and `enveloping` functions.


v0.6.1 - Publicize API
----------------------
Released 2026 September 20th.
+ Documented and publicized APIs for `CGPoint`, `CGSize`, and `CGRect`.


v0.6.0 - Initial Release
------------------------
Released 2026 August 26th.
+ Initial package release.
+ Moved additions for `CGPoint`, `CGSize`, `CGRect`, `EdgeInsets`, and `UIEdgeInsets` from `PreviewUtilities`.
