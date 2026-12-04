extension IETF.RFC.`9052`.Key {

    /// The labels of the common key parameters (section 7.1, Table 4).
    public enum Label {}
}

extension IETF.RFC.`9052`.Key.Label {

    /// `kty`: the key type.
    public static let keyType: IETF.RFC.`8949`.Value = 1

    /// `kid`: the key identifier.
    public static let keyID: IETF.RFC.`8949`.Value = 2

    /// `alg`: the one algorithm the key may be used with.
    public static let algorithm: IETF.RFC.`8949`.Value = 3

    /// `key_ops`: the operations the key may be used for.
    public static let keyOperations: IETF.RFC.`8949`.Value = 4

    /// `Base IV`.
    public static let baseIV: IETF.RFC.`8949`.Value = 5
}
