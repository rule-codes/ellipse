# ellipse

Use this package when you need an oriented ellipse, or an arc of one, as a plain value over any point type: start from Ellipse<Point, Length, Angular>, take Ellipse.circle for the equal-axis case, and Ellipse.Arc for a swept portion.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ellipse", branch: "main")`
- `.product(name: "Ellipse", package: "ellipse")`
- `.product(name: "Ellipse Test Support", package: "ellipse")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Ellipse` (library)
- `Ellipse Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Ellipse

- `Ellipse` (struct)
- `Ellipse.Arc` (struct)
- `Ellipse.Arc.Extent` (enum)
- `Ellipse.Axis` (enum)
- `Ellipse.Semiaxes` (struct)

### Ellipse_Test_Support

- `Ellipse.Laws` (enum)

## Laws

- `Ellipse.Laws.composition(_:_:then:)`
- `Ellipse.Laws.identity(_:)`
