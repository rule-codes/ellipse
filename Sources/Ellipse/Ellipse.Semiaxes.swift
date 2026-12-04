public import Magnitude

extension Ellipse {
    /// The semi-major and semi-minor lengths of an ellipse, the major never shorter than the minor.
    public struct Semiaxes {
        public let major: Magnitude<Length>
        public let minor: Magnitude<Length>

        public init(major: Magnitude<Length>, minor: Magnitude<Length>) throws(Error) {
            guard major.value >= minor.value else { throw .unorderedAxes }
            self.major = major
            self.minor = minor
        }
    }
}

extension Ellipse.Semiaxes {
    /// The semiaxes of a circle: both lengths are the radius.
    public init(radius: Magnitude<Length>) {
        self.major = radius
        self.minor = radius
    }
}

extension Ellipse.Semiaxes: Equatable {}
extension Ellipse.Semiaxes: Hashable where Length: Hashable {}
extension Ellipse.Semiaxes: Sendable where Length: Sendable {}
