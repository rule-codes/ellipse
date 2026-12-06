public import Magnitude
public import Rotation

public struct Ellipse<Point, Length: Magnitude.Scalar, Angular: BinaryFloatingPoint> {
    public var center: Point
    public let semiaxes: Semiaxes
    public var orientation: Rotation<2, Angular>

    public init(center: Point, semiaxes: Semiaxes, orientation: Rotation<2, Angular>) {
        self.center = center
        self.semiaxes = semiaxes
        self.orientation = orientation
    }
}

extension Ellipse {
    public static func circle(
        center: Point,
        radius: Magnitude<Length>,
        orientation: Rotation<2, Angular> = .identity
    ) -> Self {
        Self(center: center, semiaxes: Semiaxes(radius: radius), orientation: orientation)
    }
}

extension Ellipse: Equatable where Point: Equatable {}
extension Ellipse: Hashable where Point: Hashable, Length: Hashable, Angular: Hashable {}
extension Ellipse: Sendable where Point: Sendable, Length: Sendable, Angular: Sendable {}

#if !hasFeature(Embedded)
    extension Ellipse {
        private enum CodingKeys: String, CodingKey {
            case center
            case major = "semiMajor"
            case minor = "semiMinor"
            case orientation
        }
    }
    extension Ellipse: Encodable where Point: Encodable, Length: Encodable, Angular: Encodable {
        public func encode(to encoder: any Encoder) throws {
            var c = encoder.container(keyedBy: CodingKeys.self)
            try c.encode(center, forKey: .center)
            try c.encode(semiaxes.major, forKey: .major)
            try c.encode(semiaxes.minor, forKey: .minor)
            try c.encode(orientation, forKey: .orientation)
        }
    }
    extension Ellipse: Decodable where Point: Decodable, Length: Decodable, Angular: Decodable {
        public init(from decoder: any Decoder) throws {
            let c = try decoder.container(keyedBy: CodingKeys.self)
            let center = try c.decode(Point.self, forKey: .center)
            let major = try c.decode(Magnitude<Length>.self, forKey: .major)
            let minor = try c.decode(Magnitude<Length>.self, forKey: .minor)
            let orientation = try c.decode(Rotation<2, Angular>.self, forKey: .orientation)
            let semiaxes: Semiaxes
            do { semiaxes = try Semiaxes(major: major, minor: minor) } catch {
                throw DecodingError.dataCorrupted(
                    .init(
                        codingPath: decoder.codingPath,
                        debugDescription: "Ellipse semi-major length must be at least its semi-minor length"
                    )
                )
            }
            self.init(center: center, semiaxes: semiaxes, orientation: orientation)
        }
    }
#endif
