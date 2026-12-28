# ietf-rfc-9052

An independent implementation of IETF RFC 9052. Not affiliated with, endorsed by or certified by the IETF.

Use this package to read COSE keys (RFC 9052, section 7), the CBOR form in which WebAuthn authenticators and other COSE users hand over public keys.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-9052", branch: "main")`
- `.product(name: "IETF RFC 9052", package: "ietf-rfc-9052")`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 9052` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_9052

- `IETF.RFC.9052` (enum)
- `IETF.RFC.9052.Error` (enum)
- `IETF.RFC.9052.Key` (struct)
- `IETF.RFC.9052.Key.Label` (enum)
- `IETF.RFC.9052.KeySet` (struct)
