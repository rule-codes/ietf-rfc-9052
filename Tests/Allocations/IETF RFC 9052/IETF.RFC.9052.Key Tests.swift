#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_9052
    import Testing

    extension Allocations {
        @Test
        func `IETF.RFC.9052.Key.init(decoding:) keeps the pairs of the decoded map`() {
            Self.record("IETF.RFC.`9052`.Key.init(decoding:)", expected: 1) {
                Benchmark.consume(try? IETF.RFC.`9052`.Key(decoding: [0xA1, 0x01, 0x04]))
            }
        }
    }
#endif
