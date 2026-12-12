public import Magnitude

extension Ellipse {
    @frozen
    public struct Semiaxes {
        public var major: Magnitude<Length>
        public var minor: Magnitude<Length>

        public init(major: Magnitude<Length>, minor: Magnitude<Length>) {
            self.major = major
            self.minor = minor
        }
    }
}

extension Ellipse.Semiaxes {
    @_disfavoredOverload
    public init(major: Length, minor: Length) throws(Magnitude<Length>.Error) {
        self.major = try Magnitude(validating: major)
        self.minor = try Magnitude(validating: minor)
    }

    public init(radius: Magnitude<Length>) {
        self.major = radius
        self.minor = radius
    }

    public func length(_ axis: Ellipse.Axis) -> Magnitude<Length> {
        switch axis {
        case .major: major
        case .minor: minor
        }
    }
}

extension Ellipse.Semiaxes: Equatable {}
extension Ellipse.Semiaxes: Hashable where Length: Hashable {}
extension Ellipse.Semiaxes: Sendable where Length: Sendable {}
