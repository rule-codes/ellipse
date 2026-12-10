public import Rotation

extension Ellipse {
    @frozen
    public struct Arc {
        public var ellipse: Ellipse
        public var interval: Angle.Sweep<Angular>
        public init(ellipse: Ellipse, interval: Angle.Sweep<Angular>) {
            self.ellipse = ellipse
            self.interval = interval
        }
    }
}

extension Ellipse.Arc {
    public func reversed() throws(Angle.Sweep<Angular>.Error) -> Self {
        Self(ellipse: ellipse, interval: try interval.reversed())
    }
}

extension Ellipse.Arc {
    public func map<Result, Failure: Swift::Error>(
        _ transform: (Point) throws(Failure) -> Result
    ) throws(Failure) -> Ellipse<Result, Length, Angular>.Arc {
        Ellipse<Result, Length, Angular>.Arc(ellipse: try ellipse.map(transform), interval: interval)
    }
}

extension Ellipse.Arc: Equatable where Point: Equatable {}
extension Ellipse.Arc: Hashable where Point: Hashable, Length: Hashable, Angular: Hashable {}
extension Ellipse.Arc: Sendable where Point: Sendable, Length: Sendable, Angular: Sendable {}

#if !hasFeature(Embedded)
    extension Ellipse.Arc: Encodable where Point: Encodable, Length: Encodable, Angular: Encodable {}
    extension Ellipse.Arc: Decodable where Point: Decodable, Length: Decodable, Angular: Decodable {}
#endif
