extension IETF.RFC.`9052` {

    public enum Error: Swift.Error, Equatable {

        case cbor(IETF.RFC.`8949`.Error)

        case structure

        case missingKeyType

        case label(IETF.RFC.`8949`.Value)

        case parameter(IETF.RFC.`8949`.Value)
    }
}

extension IETF.RFC.`9052`.Error: Swift.Hashable {}
