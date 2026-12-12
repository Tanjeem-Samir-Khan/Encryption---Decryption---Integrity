# Team Feature Assignment

## Std1
- Dynamic encryption and decryption using an 8-bit key and position-dependent XOR.
- At message creation, choose whole-message encryption or an inclusive character range; option 4 can change the range later.
- Presents the colored message-status table and highlights encrypted plaintext with BIOS `INT 10h`.

## Std2
- Scheduled decryption using DOS date/time (`INT 21h`, functions `2Ah` and `2Ch`) and absolute timestamps that remain comparable across midnight.
- Limited-access reads and ciphertext tampering/session lock after five consecutive wrong keys.
- Owns storage decisions: up to 40 messages, each up to 80 bytes; each message's schedule, read limits/count, and lock metadata are session-memory-only and lost on exit.

## Std3
- CRC-16/CCITT-FALSE integrity verification (polynomial `1021h`, initial `FFFFh`).
- Demonstrates `"123456789" -> 29B1h`, one-byte tamper detection, and CRC recalculation after key rotation.
- Requires the current key of the selected message before rotating it.

## Shared presentation responsibility
Each student explains their assigned implementation, the shared encryption/storage concepts, and the final demonstration flow. Menu navigation, integration, testing, documentation, and report preparation are shared.
