public import Ellipse

extension Ellipse {
    @frozen
    public enum Laws {}
}

extension Ellipse.Laws where Point: Equatable {
    public static func identity(_ ellipse: Ellipse) -> Bool {
        ellipse.map { $0 } == ellipse
    }

    public static func composition<Middle, Result: Equatable>(
        _ ellipse: Ellipse,
        _ first: (Point) -> Middle,
        then second: (Middle) -> Result
    ) -> Bool {
        ellipse.map(first).map(second) == ellipse.map { second(first($0)) }
    }

    public static func identity(_ arc: Ellipse.Arc) -> Bool {
        arc.map { $0 } == arc
    }
}
