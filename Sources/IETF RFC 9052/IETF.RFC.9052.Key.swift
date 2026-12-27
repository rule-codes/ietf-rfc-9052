extension IETF.RFC.`9052` {

    public struct Key: Sendable, Hashable {

        public let parameters: [IETF.RFC.`8949`.Pair]

        public let keyType: IETF.RFC.`8949`.Value

        public init(_ value: IETF.RFC.`8949`.Value) throws(IETF.RFC.`9052`.Error) {
            guard case .map(let pairs) = value else { throw .structure }
            for pair in pairs {
                switch pair.key {
                case .unsigned, .negative, .text: break
                default: throw .label(pair.key)
                }
            }
            guard let keyType = Self.value(of: Label.keyType, in: pairs) else { throw .missingKeyType }
            guard Self.isIdentifier(keyType) else { throw .parameter(Label.keyType) }
            self.parameters = pairs
            self.keyType = keyType
            if let keyID = self[Label.keyID], keyID.bytes == nil { throw .parameter(Label.keyID) }
            if let algorithm = self[Label.algorithm], !Self.isIdentifier(algorithm) {
                throw .parameter(Label.algorithm)
            }
            if let operations = self[Label.keyOperations] {
                guard let items = operations.array, !items.isEmpty, items.allSatisfy(Self.isIdentifier) else {
                    throw .parameter(Label.keyOperations)
                }
            }
            if let iv = self[Label.baseIV], iv.bytes == nil { throw .parameter(Label.baseIV) }
        }

        public init(decoding bytes: [UInt8]) throws(IETF.RFC.`9052`.Error) {
            let value: IETF.RFC.`8949`.Value
            do {
                value = try IETF.RFC.`8949`.decode(bytes)
            } catch {
                throw .cbor(error)
            }
            try self.init(value)
        }
    }
}

extension IETF.RFC.`9052`.Key {

    private static func isIdentifier(_ value: IETF.RFC.`8949`.Value) -> Bool {
        switch value {
        case .unsigned, .negative, .text: true
        default: false
        }
    }

    private static func value(
        of label: IETF.RFC.`8949`.Value,
        in pairs: [IETF.RFC.`8949`.Pair]
    ) -> IETF.RFC.`8949`.Value? {
        pairs.first { $0.key == label }?.value
    }
}

extension IETF.RFC.`9052`.Key {

    public subscript(label: IETF.RFC.`8949`.Value) -> IETF.RFC.`8949`.Value? {
        Self.value(of: label, in: parameters)
    }

    public var keyID: [UInt8]? { self[Label.keyID]?.bytes }

    public var algorithm: IETF.RFC.`8949`.Value? { self[Label.algorithm] }

    public var keyOperations: [IETF.RFC.`8949`.Value]? { self[Label.keyOperations]?.array }

    public var value: IETF.RFC.`8949`.Value { .map(parameters) }
}
