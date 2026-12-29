import IETF_RFC_9052

/// Reads a COSE key, and the same bytes as a key set. A key that was read is written again, and the written bytes
/// read as the same key.
@c(LLVMFuzzerTestOneInput)
public func fuzz(_ data: UnsafePointer<UInt8>?, _ size: Int) -> CInt {
    var bytes: [UInt8] = []
    bytes.reserveCapacity(size)
    for index in 0..<size {
        // SAFETY: libFuzzer gives `size` bytes at `data`, alive for this call.
        if let byte = unsafe data?[index] { bytes.append(byte) }
    }

    if let value = try? IETF.RFC.`8949`.decode(bytes) {
        _ = Result { () throws(IETF.RFC.`9052`.Error) in try IETF.RFC.`9052`.KeySet(value) }
    }

    let key: IETF.RFC.`9052`.Key
    do throws(IETF.RFC.`9052`.Error) {
        key = try IETF.RFC.`9052`.Key(decoding: bytes)
    } catch {
        return 0
    }

    let written = write(key)
    do throws(IETF.RFC.`9052`.Error) {
        let again = try IETF.RFC.`9052`.Key(decoding: written)
        precondition(write(again) == written, "a written key is written otherwise when read again")
    } catch {
        preconditionFailure("a written key is refused: \(error)")
    }
    return 0
}

private func write(_ key: IETF.RFC.`9052`.Key) -> [UInt8] {
    do throws(IETF.RFC.`8949`.Error) {
        return try IETF.RFC.`8949`.encode(key.value)
    } catch {
        preconditionFailure("a key that was read is not written: \(error)")
    }
}
