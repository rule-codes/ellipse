extension Ellipse {
    @frozen
    public enum Axis: Sendable, Hashable, CaseIterable {
        case major
        case minor
    }
}
