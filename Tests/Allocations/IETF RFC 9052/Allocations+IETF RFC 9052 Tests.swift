#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_9052
    import Testing

    extension Allocations {
        // CEILING: counted by hand; each call only reads or shares the pairs of the key, and a read that returns an array may copy it once.
        @Test
        func `IETF RFC 9052 key calls counted by hand`() throws {
            let map: IETF.RFC.`8949`.Value = [1: 4]
            let key = try IETF.RFC.`9052`.Key(map)
            let label: IETF.RFC.`8949`.Value = 1
            Self.record("IETF.RFC.`9052`.Key.init(_:)", expected: 2) {
                do throws(IETF.RFC.`9052`.Error) {
                    Benchmark.consume(try IETF.RFC.`9052`.Key(map))
                } catch {
                }
            }
            Self.record("IETF.RFC.`9052`.Key.subscript(_:)", expected: 1) {
                Benchmark.consume(key[label])
            }
            Self.record("IETF.RFC.`9052`.Key.keyType", expected: 1) {
                Benchmark.consume(key.keyType)
            }
            Self.record("IETF.RFC.`9052`.Key.keyID", expected: 1) {
                Benchmark.consume(key.keyID)
            }
            Self.record("IETF.RFC.`9052`.Key.algorithm", expected: 1) {
                Benchmark.consume(key.algorithm)
            }
            Self.record("IETF.RFC.`9052`.Key.keyOperations", expected: 1) {
                Benchmark.consume(key.keyOperations)
            }
            Self.record("IETF.RFC.`9052`.Key.value", expected: 1) {
                Benchmark.consume(key.value)
            }
        }

        @Test
        func `IETF RFC 9052 key set counted by hand`() throws {
            let set: IETF.RFC.`8949`.Value = [[1: 4]]
            Self.record("IETF.RFC.`9052`.KeySet.init(_:)", expected: 3) {
                do throws(IETF.RFC.`9052`.Error) {
                    Benchmark.consume(try IETF.RFC.`9052`.KeySet(set))
                } catch {
                }
            }
        }
    }
#endif
