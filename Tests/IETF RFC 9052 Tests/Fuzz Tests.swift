import IETF_RFC_9052
import Random
import Standard_Library_Extensions_Test_Support
import Testing

extension Random.Splitmix64 {
    mutating func bytes(upTo limit: Int) -> [UInt8] {
        (0..<Int.random(in: 0...limit, using: &self)).map { _ in UInt8.random(in: .min ... .max, using: &self) }
    }
}

@Suite(.hang)
struct `Fuzz Tests` {
    @Test
    func `random bytes are read as a key or refused, never crash`() {
        var random = Random.Splitmix64(seed: 0xc05e)
        for _ in 0..<50_000 {
            _ = Result { () throws(IETF.RFC.`9052`.Error) in try IETF.RFC.`9052`.Key(decoding: random.bytes(upTo: 96)) }
        }
    }

    @Test
    func `random maps of small labels are read as a key or refused, never crash`() {
        var random = Random.Splitmix64(seed: 0x6a9)
        for _ in 0..<20_000 {
            let count = Int.random(in: 0...6, using: &random)
            var bytes: [UInt8] = [0xa0 | UInt8(count)]
            for _ in 0..<count {
                bytes.append(UInt8.random(in: 0x00...0x17, using: &random) | (Bool.random(using: &random) ? 0x20 : 0))
                bytes += random.bytes(upTo: 8)
            }
            _ = Result { () throws(IETF.RFC.`9052`.Error) in try IETF.RFC.`9052`.Key(decoding: bytes) }
        }
    }
}
