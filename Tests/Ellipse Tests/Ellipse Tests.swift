import Ellipse
import Ellipse_Test_Support
import Foundation
import Testing

enum `Ellipse Tests` {}

extension `Ellipse Tests` {
    @Suite struct `Ellipse constituent contracts` {
        @Test func `Semiaxes keep their order as given`() throws {
            let semiaxes = Ellipse<Int, Int, Double>.Semiaxes(
                major: try Magnitude(validating: 2),
                minor: try Magnitude(validating: 3)
            )
            #expect(semiaxes.length(.major).value == 2)
            #expect(semiaxes.length(.minor).value == 3)
        }
        @Test func `Semiaxes from lengths validate each length`() throws {
            let (two, three, negative) = (2, 3, -1)
            let semiaxes = try Ellipse<Int, Int, Double>.Semiaxes(major: two, minor: three)
            #expect(semiaxes.major.value == 2)
            #expect(semiaxes.minor.value == 3)
            #expect(throws: Magnitude<Int>.Error.negative) { try Ellipse<Int, Int, Double>.Semiaxes(major: negative, minor: three) }
        }

        @Test func `Semiaxes given as literals need no try`() {
            let semiaxes = Ellipse<Int, Int, Double>.Semiaxes(major: 2, minor: 3)
            #expect(semiaxes.major.value == 2)
            #expect(semiaxes.minor.value == 3)
        }

        @Test func `Zero axes are accepted as degenerate boundary parameters`() throws {
            let ellipse = Ellipse(
                center: "origin",
                semiaxes: .init(major: Magnitude<Int>.zero, minor: .zero),
                orientation: Rotation<2, Double>.identity
            )
            #expect(ellipse.semiaxes.major == .zero)
            #expect(ellipse.semiaxes.minor == .zero)
        }
        @Test func `Circle specialization retains orientation parameterization`() throws {
            let orientation = Rotation(try Rotation<2, Double>.Plane(first: .primary, second: .secondary, angle: .pi.half))
            let circle = Ellipse<Int, Int, Double>.circle(center: 0, radius: try Magnitude(validating: 2), orientation: orientation)
            #expect(circle.semiaxes.major == circle.semiaxes.minor)
            #expect(circle.orientation == orientation)
            #expect(Set([circle, circle]).count == 1)
        }
        @Test func `Elliptical arc reversal reuses the validated interval`() throws {
            let ellipse = Ellipse<Int, Int, Double>.circle(center: 0, radius: .zero)
            let arc = Ellipse.Arc(
                ellipse: ellipse,
                interval: try Angle.Sweep<Double>(start: Angle.Radian.Value(_unchecked: 1), amount: Angle.Radian.Value(_unchecked: 2))
            )
            #expect(try arc.reversed().ellipse == ellipse)
            #expect(try arc.reversed().interval.start.underlying == 3)
        }
        @Test func `Encoding keeps the semiMajor and semiMinor keys`() throws {
            let ellipse = Ellipse<Int, Int, Double>.circle(center: 1, radius: try Magnitude(validating: 2))
            let decoded = try JSONDecoder().decode(
                Ellipse<Int, Int, Double>.self,
                from: Data(#"{"center":1,"semiMajor":2,"semiMinor":2,"orientation":{"planes":[]}}"#.utf8)
            )
            #expect(decoded == ellipse)
            #expect(try JSONDecoder().decode(Ellipse<Int, Int, Double>.self, from: JSONEncoder().encode(ellipse)) == ellipse)
        }
        @Test func `Decoding keeps unordered axes and round trips arcs`() throws {
            let ellipse = Ellipse<Int, Int, Double>.circle(center: 1, radius: try Magnitude(validating: 2))
            let arc = Ellipse.Arc(ellipse: ellipse, interval: try Angle.Sweep<Double>(start: .zero, amount: .pi.two))
            #expect(try JSONDecoder().decode(Ellipse<Int, Int, Double>.Arc.self, from: JSONEncoder().encode(arc)) == arc)
            let tall = try JSONDecoder().decode(
                Ellipse<Int, Int, Double>.self,
                from: Data(#"{"center":0,"semiMajor":1,"semiMinor":2,"orientation":{"planes":[]}}"#.utf8)
            )
            #expect(tall.semiaxes.minor.value == 2)
        }
        @Test func `Mapping the center keeps the shape`() throws {
            let ellipse = Ellipse<Int, Int, Double>.circle(center: 1, radius: try Magnitude(validating: 2))
            let arc = Ellipse.Arc(ellipse: ellipse, interval: try Angle.Sweep<Double>(start: .zero, amount: .pi.half))
            let identity = Ellipse<Int, Int, Double>.Laws.identity(ellipse)
            let composition = Ellipse<Int, Int, Double>.Laws.composition(ellipse, { $0 + 1 }, then: { $0 * 2 })
            let arcIdentity = Ellipse<Int, Int, Double>.Laws.identity(arc)
            #expect(identity)
            #expect(composition)
            #expect(arcIdentity)
            #expect(ellipse.map { $0 * 3 }.center == 3)
        }
    }
}
