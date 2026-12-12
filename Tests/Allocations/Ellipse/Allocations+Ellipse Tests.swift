#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Ellipse
    import Foundation
    import Testing

    extension Allocations {
        @Test
        func `Ellipse counted by hand`() throws {
            let major = try Magnitude<Swift.Double>(validating: 2)
            let minor = try Magnitude<Swift.Double>(validating: 1)
            let semiaxes = Ellipse<Swift.Double, Swift.Double, Swift.Double>.Semiaxes(major: major, minor: minor)
            let ellipse = Ellipse<Swift.Double, Swift.Double, Swift.Double>(
                center: 1,
                semiaxes: semiaxes,
                orientation: .identity
            )
            let interval = try Angle.Sweep<Swift.Double>(start: .pi.half, amount: .pi.full)
            let arc = Ellipse<Swift.Double, Swift.Double, Swift.Double>.Arc(ellipse: ellipse, interval: interval)
            Self.record("Ellipse.init(center:semiaxes:orientation:)", expected: 0) {
                Benchmark.consume(
                    Ellipse<Swift.Double, Swift.Double, Swift.Double>(center: 1, semiaxes: semiaxes, orientation: .identity)
                )
            }
            Self.record("Ellipse.circle(center:radius:orientation:)", expected: 0) {
                Benchmark.consume(Ellipse<Swift.Double, Swift.Double, Swift.Double>.circle(center: 1, radius: major))
            }
            Self.record("Ellipse.map(_:)", expected: 0) { Benchmark.consume(ellipse.map { $0 * 2 }) }
            Self.record("Ellipse.Semiaxes.init(major:minor:)", expected: 0) {
                Benchmark.consume(Ellipse<Swift.Double, Swift.Double, Swift.Double>.Semiaxes(major: major, minor: minor))
                do {
                    Benchmark.consume(try Ellipse<Swift.Double, Swift.Double, Swift.Double>.Semiaxes(major: major.value, minor: minor.value))
                } catch {}
            }
            Self.record("Ellipse.Semiaxes.init(radius:)", expected: 0) {
                Benchmark.consume(Ellipse<Swift.Double, Swift.Double, Swift.Double>.Semiaxes(radius: major))
            }
            Self.record("Ellipse.Semiaxes.length(_:)", expected: 0) {
                Benchmark.consume(semiaxes.length(.major))
                Benchmark.consume(semiaxes.length(.minor))
            }
            Self.record("Ellipse.Arc.init(ellipse:interval:)", expected: 0) {
                Benchmark.consume(Ellipse<Swift.Double, Swift.Double, Swift.Double>.Arc(ellipse: ellipse, interval: interval))
            }
            Self.record("Ellipse.Arc.map(_:)", expected: 0) { Benchmark.consume(arc.map { $0 * 2 }) }
            Self.record("Ellipse.Arc.reversed()", expected: 0) {
                do { Benchmark.consume(try arc.reversed()) } catch {}
            }
            let encoder = JSONEncoder()
            let decoder = JSONDecoder()
            let data = try encoder.encode(ellipse)
            Self.record("Ellipse.encode(to:)", expected: 19) {
                do { Benchmark.consume(try encoder.encode(ellipse)) } catch {}
            }
            Self.record("Ellipse.init(from:)", expected: 21) {
                do {
                    Benchmark.consume(try decoder.decode(Ellipse<Swift.Double, Swift.Double, Swift.Double>.self, from: data))
                } catch {}
            }
        }
    }
#endif
