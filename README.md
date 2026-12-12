# Secure Message Sharing with Expiration - EMU8086

## Purpose and limits
An educational 8086 console program demonstrating variable-length messages, a reversible byte transformation, selective encryption, scheduled access, read limits, CRC-16, and key rotation. This is not real cryptography.

## Storage and capacity
The program keeps up to 40 messages, each at most 80 bytes, in its data segment. Every message has its own encryption key, encrypted range, unlock/expiry deadlines, read limit/count, CRC, and wrong-key lock state. Settings are entered when that message is created. Nothing is written to a file; all messages and metadata are lost on exit.

## Encryption
The key is exactly 8 bits (0-255). For each 1-based position `i`:

`cipher[i] = plaintext[i] XOR key XOR (i AND FFh)`

When creating each non-empty message, choose to encrypt the whole message or enter an inclusive 1-based range. Only that range is transformed; the other bytes remain plaintext. Option 4 can change the range later. Decryption uses the same XOR transformation. Ciphertext is printed as two hexadecimal digits per byte, so arbitrary encrypted bytes cannot terminate or corrupt DOS `$`-terminated output.

## Schedule and access control
When each message is created, enter its unlock and expiry delays in minutes from that moment (0-1439), plus its successful-read limit (0-99). The program reads DOS date and time using `INT 21h` functions `2Ah` and `2Ch`, maps the Gregorian date (including leap years) and hour/minute to a monotonically increasing, minute-resolution timestamp, and compares absolute deadlines. A schedule can cross midnight, month-end, and year-end. A read also requires the correct key and an unused per-message read allowance. Five consecutive wrong keys on a selected message tamper with its ciphertext and lock it for the session; a correct key resets the consecutive-failure count.

Use option 2 to select a stored message, and option 7 to list message numbers, lengths, read counts, and the selected message. Option 9 shows the selected message's status. Capacity is fixed at 40 records; creating another message when full is rejected.

Creating a message does not select it for reading. Choose option 2 and its message number before option 3; otherwise the program refuses to read. Creating another message clears the selection until the user selects a message again.

Options 5 (CRC verification/tamper demo) and 6 (key rotation) also require an explicit option 2 selection. Option 5 alters only a temporary ciphertext copy for its tamper demonstration; the stored message remains readable and can be tested repeatedly.

## Integrity and key rotation
Integrity uses CRC-16/CCITT-FALSE: polynomial `1021h`, initial value `FFFFh`, no reflection, and xor-out `0000h`. The built-in check verifies `"123456789" -> 29B1h`. Option 5 verifies the message, then flips one byte in a temporary ciphertext copy to demonstrate detection. The stored message and its CRC remain unchanged, so it can still be read with the same key. Option 6 first requires the message's current key, then encrypts the selected range with the new key and recalculates the CRC. After a five-failure tamper lock, option 4 can recover the message only after the current key is supplied; it rebuilds ciphertext from the retained plaintext and clears the lock.

## Security limitations
This is a teaching demo, not secure messaging. Its 8-bit XOR key is far too small for real protection; the program also keeps plaintext and keys in memory, and any unselected message portion is plaintext. CRC-16 detects changes against a saved checksum but is not keyed authentication: someone who can modify data could also recalculate the CRC. The five-failure tamper rule can be abused to deny service; recovery requires the current key, but plaintext is retained in memory. DOS time, in-memory read limits, and lock state are not protected from a user who controls the environment.

## Run in EMU8086
1. Open `secure_message.asm`.
2. Compile the source and run it in EMU8086. Recompile after source changes; the existing `.com` and listing files may be from an earlier version.
3. Use the numeric menu. The program uses DOS and BIOS interrupts; option 8 shows the current DOS date/time.

## Suggested demo
1. Create `HELLO`, choose whole-message encryption, then enter key `29` (decimal), unlock delay `0`, expiry delay `10`, and read limit `2`. Its ciphertext should display as `54 5A 52 55 57`.
2. Create a second message with different delays and read limit, then use options 7 and 2 to list and switch between records. Confirm each retains its own settings/count.
3. Use option 2 to select the message, then read with the correct key and observe the selected encrypted range highlighted.
4. Create another message and choose portion encryption with characters 2-4, select it with option 2, then read to show only that range encrypted and highlighted. Option 4 can also change the range of an existing message.
5. Select the message with option 2, then choose option 5: the CRC vector and message validate, and the temporary tamper is detected. Read the original message with the same key afterward, or repeat option 5; it remains unchanged.
6. Create a fresh message, select it with option 2, provide its current key, then rotate to a new key. Read successfully with the new key and verify integrity with option 5.
7. Enter five consecutive wrong keys on one selected message to demonstrate tampering and lockout. Recover it with option 4 and its current key, or select another message. Option 9 shows the selected message's colored status.

## Feature ownership
See [feature_assignment.md](./feature_assignment.md) for the agreed split and shared presentation responsibilities. [Std1.txt](./Std1.txt), [Std2.txt](./Std2.txt), and [Std3.txt](./Std3.txt) each include the student's task, responsibilities, assembly locations, presentation plan, relevant data declarations, and verbatim code excerpts. The excerpts are references; the complete runnable program remains in `secure_message.asm`.
