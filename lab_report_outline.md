# Lab Report Outline

## 1. Title
Secure Message Sharing with Expiration using EMU8086

## 2. Objective
To implement dynamic encryption, scheduled access, read limits, selective encryption, integrity verification, and key rotation using 8086 assembly.

## 3. Problem Statement
Create an 8086 console application that stores a message, applies a reversible transformation, controls access through DOS date/time deadlines and a read count, and detects modification.

## 4. Features
Include the Std1/Std2/Std3 feature assignment from [feature_assignment.md](./feature_assignment.md), the implementation procedure(s), and each member's explanation of the shared encryption/storage model and final demo.

## 5. Algorithm
1. Create a message of at most 80 bytes; choose whole-message encryption or enter an inclusive 1-based range, then enter the key, unlock delay, expiry delay, and read limit.
2. Encrypt the chosen range using `cipher[i] = plaintext[i] XOR key XOR i`, where `i` is 1-based; display ciphertext in hexadecimal.
3. Keep up to 40 messages and their independent access metadata in session memory only; select and list records by message number.
4. Convert DOS date and time (`INT 21h` functions `2Ah` and `2Ch`) to comparable timestamps; check unlock, expiry, read allowance, and key before decrypting.
5. Highlight the decrypted selected range using BIOS `INT 10h`.
6. Calculate CRC-16/CCITT-FALSE (polynomial `1021h`, init `FFFFh`); verify the reference vector and detect a modified byte.
7. Rotate the key over the selected range and recalculate CRC-16.

## 6. 8086 Concepts Used
Arrays, strings, procedures, stack, registers, branches, loops, arithmetic, XOR, DOS/BIOS interrupts, input/output buffers, 16-bit values, and split-word 32-bit timestamps.

## 7. Testing
Provide screenshots for hex encryption, selective highlighted read, access before unlock/after expiry, read-limit and five-wrong-key tamper/lock recovery, CRC reference vector and temporary-copy tamper detection while the original remains readable, key rotation with current-key verification and CRC recalculation, and the colored status table.

## 8. Limitations
No real cryptographic security. The 8-bit XOR key is weak, plaintext and keys remain in memory, and CRC-16 is not keyed authentication. Up to 40 messages of 80 bytes each and their metadata are volatile and are lost at exit. Scheduling uses DOS system date/time; it is not an operating-system enforcement mechanism.

## 9. Conclusion
Describe the result and individual contributions.
