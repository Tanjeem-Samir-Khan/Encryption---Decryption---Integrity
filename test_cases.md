# Test Cases

| Test | Input / steps | Expected result |
|---|---|---|
| Empty message state | Choose 3 before option 1 | No-message error |
| Exact encryption | Message `HELLO`, key `29` decimal | Hex ciphertext `54 5A 52 55 57` |
| Hex-safe output | Encrypt `A` with key `100` (cipher byte `$`), then with key `64` (cipher byte `00h`) | Ciphertext is rendered as `24` and `00`, not as DOS string terminators/control output |
| Whole-message choice | At creation choose whole-message encryption | Range is set to 1 through message length; all characters are encrypted |
| Selective encryption at creation | At creation choose portion and enter positions 2-4, then read | Only the inclusive selected range is encrypted/decrypted and highlighted with `INT 10h`; other characters remain plaintext |
| Change encrypted range | Use option 4 to choose a new valid range, then read | New range replaces the prior range and CRC is recalculated |
| Invalid encrypted range | During creation enter 0, a position beyond message length, or start after end | Message is not stored; user sees the range error |
| Explicit selection required | Create a message and choose option 3 without option 2; then select it with option 2 and read | First read attempt is refused with a selection prompt; reading is allowed to proceed only after selecting a stored message |
| CRC/rotation selection required | Create a message and choose options 5 and 6 before option 2 | Both actions are refused with a selection prompt; after selecting a message, the actions may proceed |
| Per-message rules | Create two messages with different unlock delays, expiry delays, and read limits; switch between them | Each message retains its own schedule and limit |
| Unlock deadline | Create a message with unlock delay 1 minute and expiry delay 10 minutes | Read is refused before unlock and allowed within the window |
| Midnight rollover | Set a schedule before midnight with a deadline after midnight, including month/year rollover | Gregorian DOS date/time comparison remains correctly ordered |
| Expiry deadline | Read after the saved expiry timestamp | Read is refused |
| Read limit | Create a message with limit 2; read twice, then try a third time | Third read is refused for that message only |
| Correct key | Enter configured key | Message is displayed and successful-read count increases |
| Wrong-key tamper and lock | Enter five consecutive wrong keys while reading or rotating a selected message | Fifth failure flips a ciphertext byte, marks CRC integrity failed, and locks that message |
| Correct key resets failures | Enter four wrong keys, then the correct read/current rotation key, then four wrong keys | Correct key resets the consecutive-failure count; message is not tampered until five new consecutive failures |
| Recover after wrong-key tamper | Trigger five wrong keys, then use option 4 with the correct current key and restore the range | Ciphertext is rebuilt from retained plaintext, CRC recalculated, and lock cleared; read is possible if access rules permit |
| Key rotation requires current key | Select a message and try option 6 with an incorrect current key, then with the correct current key | Incorrect key is rejected/counts toward five; rotation proceeds only after current key is correct |
| CRC reference vector | Encrypt a message, then choose option 5 | CRC-16/CCITT-FALSE reports `123456789 -> 29B1h` |
| Tamper detection without damaging stored message | Select an unmodified message and choose option 5 | CRC test passes; altered temporary copy fails comparison; stored ciphertext and CRC remain unchanged |
| Read after integrity test | Run option 5, then choose option 3 and enter the correct key | Original message remains readable without changing its encrypted portion, subject to schedule/read limits |
| Repeat integrity test | Choose option 5 multiple times on the selected message | Each run verifies the same stored message and reports the temporary-copy tamper detection |
| Rotate after integrity test | Run option 5, then choose option 6 and enter a new key | Rotation succeeds because the original ciphertext and CRC remain unchanged |
| Key rotation | Select an unmodified message, then rotate it to a new key | Selected range remains readable with new key and CRC is recalculated |
| Session storage | Create two messages, list them, then exit/restart | Capacity/status indicate up to 40 messages of 80 bytes each in memory; records are lost on exit |
| Colored status | Choose option 9 | Status table shows colored fields, lock state, and integrity state |
