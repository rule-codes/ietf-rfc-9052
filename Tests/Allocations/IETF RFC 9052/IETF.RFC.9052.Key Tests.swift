#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_9052
    import Testing

    extension Allocations {
        @Test
        func `IETF.RFC.9052.Key.init(decoding:) decodes a map and keeps its pairs`() {
            // CEILING: the CBOR decoder of IETF RFC 8949 builds the map and its pairs; the key keeps the pairs.
            Self.record("IETF.RFC.`9052`.Key.init(decoding:)", expected: 5) {
                do throws(IETF.RFC.`9052`.Error) {
                    Benchmark.consume(try IETF.RFC.`9052`.Key(decoding: [0xA1, 0x01, 0x04]))
                } catch {
                }
            }
        }
    }
#endif
