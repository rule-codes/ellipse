extension Ellipse.Arc {
    @frozen
    public enum Extent: Sendable, Hashable, CaseIterable {
        case minor
        case major
    }
}
