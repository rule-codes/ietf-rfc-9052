import IETF_RFC_9052
import Testing

extension IETF.RFC.`9052` {

    @Suite
    struct Test {

        @Test
        func `the Appendix C.7 key sets encode to the sizes the RFC gives`() throws {
            #expect(try IETF.RFC.`8949`.encode(Appendix.publicKeys).count == 481)
            #expect(try IETF.RFC.`8949`.encode(Appendix.privateKeys).count == 816)
        }

        @Test
        func `the Appendix C.7.1 public key set is read`() throws {
            let set = try IETF.RFC.`9052`.KeySet(Appendix.publicKeys)
            #expect(set.keys.count == 4)
            #expect(set.keys.map(\.keyType) == [2, 2, 2, 2])
            #expect(set.keys[0].keyID == Array("meriadoc.brandybuck@buckland.example".utf8))
            #expect(set.keys[1].keyID == Array("11".utf8))
            #expect(set.keys[2][-1] == 3)
            #expect(set.keys[0].algorithm == nil)
            #expect(set.keys[0].keyOperations == nil)
        }

        @Test
        func `the Appendix C.7.2 private key set is read`() throws {
            let set = try IETF.RFC.`9052`.KeySet(Appendix.privateKeys)
            #expect(set.keys.map(\.keyType) == [2, 2, 2, 4, 2, 4, 4])
            #expect(set.keys[3].keyID == Array("our-secret".utf8))
        }

        @Test
        func `a key decodes from its encoding and keeps its parameters in order`() throws {
            let set = try IETF.RFC.`9052`.KeySet(Appendix.publicKeys)
            let first = set.keys[0]
            let decoded = try IETF.RFC.`9052`.Key(decoding: try IETF.RFC.`8949`.encode(first.value))
            #expect(decoded == first)
            #expect(decoded.parameters.map(\.key) == [-1, -2, -3, 1, 2])
        }

        @Test
        func `common parameters of the wrong type are refused`() {
            #expect(throws: IETF.RFC.`9052`.Error.structure) { try IETF.RFC.`9052`.Key([1, 2]) }
            #expect(throws: IETF.RFC.`9052`.Error.missingKeyType) {
                try IETF.RFC.`9052`.Key([2: .bytes([1])])
            }
            #expect(throws: IETF.RFC.`9052`.Error.parameter(1)) {
                try IETF.RFC.`9052`.Key([1: .bytes([2])])
            }
            #expect(throws: IETF.RFC.`9052`.Error.parameter(2)) {
                try IETF.RFC.`9052`.Key([1: 2, 2: "text"])
            }
            #expect(throws: IETF.RFC.`9052`.Error.parameter(3)) {
                try IETF.RFC.`9052`.Key([1: 2, 3: .bytes([])])
            }
            #expect(throws: IETF.RFC.`9052`.Error.parameter(4)) {
                try IETF.RFC.`9052`.Key([1: 2, 4: []])
            }
            #expect(throws: IETF.RFC.`9052`.Error.parameter(4)) {
                try IETF.RFC.`9052`.Key([1: 2, 4: [.bytes([])]])
            }
            #expect(throws: IETF.RFC.`9052`.Error.parameter(5)) { try IETF.RFC.`9052`.Key([1: 2, 5: 1]) }
            #expect(throws: IETF.RFC.`9052`.Error.label(.bytes([1]))) {
                try IETF.RFC.`9052`.Key([1: 2, .bytes([1]): 1])
            }
            #expect(throws: IETF.RFC.`9052`.Error.structure) { try IETF.RFC.`9052`.KeySet([1: 2]) }
        }

        @Test
        func `text identifiers are accepted for kty, alg and key_ops`() throws {
            let key = try IETF.RFC.`9052`.Key([1: "private-type", 3: "private-alg", 4: [1, "sign"]])
            #expect(key.keyType == "private-type")
            #expect(key.algorithm == "private-alg")
            #expect(key.keyOperations == [1, "sign"])
        }

        @Test
        func `integer and text labels are accepted and parameters it does not interpret are kept`() throws {
            let key = try IETF.RFC.`9052`.Key([1: 2, -7: 1, "custom": "kept", 99: .bytes([1])])
            #expect(key.parameters.map(\.key) == [1, -7, "custom", 99])
            #expect(key["custom"] == "kept")
            #expect(key[99] == .bytes([1]))
        }

        @Test
        func `a map that repeats a label is refused by CBOR decoding`() {
            #expect(throws: IETF.RFC.`9052`.Error.cbor(.duplicateKey(at: 3))) {
                try IETF.RFC.`9052`.Key(decoding: [0xa2, 0x01, 0x02, 0x01, 0x02])
            }
        }

        @Test
        func `a key that holds two different NaN labels is read again from what was written`() throws {
            let bytes: [UInt8] = [0xa2, 0x01, 0x01, 0x00, 0xa2, 0xf9, 0x7e, 0x00, 0x00, 0xf9, 0x7e, 0x01, 0x00]
            let key = try IETF.RFC.`9052`.Key(decoding: bytes)
            #expect(try IETF.RFC.`8949`.encode(key.value) == bytes)
            #expect(try IETF.RFC.`9052`.Key(decoding: try IETF.RFC.`8949`.encode(key.value)) == key)
        }

        @Test
        func `bytes that are not CBOR are refused with the CBOR error`() {
            #expect(throws: IETF.RFC.`9052`.Error.cbor(.truncated(at: 1))) {
                try IETF.RFC.`9052`.Key(decoding: [0xa1])
            }
        }
    }
}
