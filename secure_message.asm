org 100h
jmp main

; ======================== DATA ========================
msg_plain db 82 dup (0)
msg_enc db 82 dup (0)
tamper_buffer db 80 dup (0)
stored_plain db 3200 dup (0)
stored_enc db 3200 dup (0)
stored_lengths dw 40 dup (0)
stored_keys dw 40 dup (0)
stored_unlock_delays dw 40 dup (0)
stored_expiry_delays dw 40 dup (0)
stored_unlock_low dw 40 dup (0)
stored_unlock_high dw 40 dup (0)
stored_expiry_low dw 40 dup (0)
stored_expiry_high dw 40 dup (0)
stored_read_limits dw 40 dup (0)
stored_read_counts dw 40 dup (0)
stored_checksums dw 40 dup (0)
stored_select_starts dw 40 dup (0)
stored_select_ends dw 40 dup (0)
stored_wrong_attempts db 40 dup (0)
stored_locked db 40 dup (0)
stored_integrity_ok db 40 dup (1)
text_len dw 0
text_ready db 0
message_count dw 0
active_message dw 0FFFFh
message_selected db 0
list_index dw 0
selected_message dw 0
key_value dw 29
wrong_attempts db 0
locked db 0
unlock_delay dw 0
expiry_delay dw 1440
unlock_input dw 0
expiry_input dw 0
key_input dw 0
read_limit_input dw 0
new_message_length dw 0
new_unlock_low dw 0
new_unlock_high dw 0
new_expiry_low dw 0
new_expiry_high dw 0
unlock_low dw 0
unlock_high dw 0
expiry_low dw 0
expiry_high dw 0
now_low dw 0
now_high dw 0
days_temp dw 0
year_counter dw 0
month_temp db 0
day_temp db 0
year_temp dw 0
month_days db 31,28,31,30,31,30,31,31,30,31,30,31
is_leap db 0
hour_temp db 0
minute_temp db 0
second_temp db 0
read_limit dw 3
read_count dw 0
checksum dw 0
checksum_new dw 0
integrity_ok db 1
recovering db 0
select_start dw 0
select_end dw 0
select_input_start dw 0
select_input_end dw 0
scope_choice dw 0
hex_digits db '0123456789ABCDEF'
crc_test_text db '123456789'

menu_title db 13,10,'=== SECURE MESSAGE SHARING ===',13,10,'$'
menu_text db 13,10
          db '1. Create new message (settings included)',13,10
          db '2. Select stored message',13,10
          db '3. Read/decrypt message',13,10
          db '4. Change range / recover locked message',13,10
          db '5. CRC-16 verify / temporary tamper demo',13,10
          db '6. Rotate key',13,10
          db '7. List stored messages',13,10
          db '8. Show current DOS date/time',13,10
          db '9. Show selected message status',13,10
          db '0. Exit',13,10,13,10,'Choice: $'

prompt_msg db 13,10,'Enter message (maximum 80 characters):',13,10,'$'
prompt_encrypt_scope db 13,10,'Encrypt whole message (1) or only a portion (2)? $'
prompt_key db 13,10,'Enter 8-bit encryption key (0-255): $'
prompt_accesskey db 13,10,'Enter key to read message (0-255): $'
prompt_unlock db 13,10,'Unlock delay from now in minutes (0-1439): $'
prompt_expiry db 13,10,'Expiry delay from now in minutes (unlock <= expiry <= 1439): $'
prompt_limit db 13,10,'Maximum successful reads for this message (0-99): $'
prompt_start db 13,10,'Enter starting character (1-based): $'
prompt_end db 13,10,'Enter ending character (1-based): $'
prompt_currentkey db 13,10,'Enter current key for this message (0-255): $'
prompt_newkey db 13,10,'Enter new 8-bit key (0-255): $'
prompt_message_id db 13,10,'Select stored message number', '$'
msg_number_range db ' (1-$'
msg_number_end db '): $'
msg_list_item db 13,10,'Message #$'
msg_list_length db ' length=$'
msg_list_reads db ' reads=$'
msg_active_marker db ' [selected]$'
msg_new_created db 13,10,'New message stored. Select it with option 2 before reading.$'
msg_now_active db 13,10,'Message selected and ready to read.$'
msg_select_required db 13,10,'Select a stored message with option 2 before reading.$'
msg_select_for_feature db 13,10,'Select a stored message with option 2 before using this feature.$'
msg_recovery_wrong db 13,10,'Current key is incorrect; message was not recovered.$'
msg_recovered db 13,10,'Message recovered with current key; CRC recalculated and lock cleared.$'
msg_rotate_locked db 13,10,'Message is locked; use option 4 and the current key to recover it.$'
msg_no_messages db 13,10,'No messages have been created.$'
msg_storage_full db 13,10,'Storage is full (maximum 40 messages).$'
msg_invalid_message_id db 13,10,'Invalid message number.$'
msg_bad_scope db 13,10,'Choose 1 for whole message or 2 for a portion.$'

input_buffer db 80,0,80 dup ('$')
dec_buffer db 6,0,6 dup ('$')
choice db 0
number_value dw 0
position dw 0

err_nomsg db 13,10,'Error: No encrypted message exists.$'
err_integrity db 13,10,'Result: INTEGRITY FAILED - message was modified.$'
ok_integrity db 13,10,'Result: INTEGRITY OK.$'
ok_encrypt db 13,10,'Message encrypted successfully.$'
ok_rotate db 13,10,'Key rotated; CRC-16 recalculated.$'
ok_select db 13,10,'Encrypted portion selected.$'
msg_cipher db 13,10,'Ciphertext (hex bytes): $'
msg_plainout db 13,10,'Plain text: $'
msg_tamper_detected db 13,10,'TAMPER DEMO: altered copy failed CRC; stored message is unchanged.$'
msg_tamper_missed db 13,10,'TAMPER DEMO: altered copy unexpectedly passed CRC.$'
msg_no_cipher db 13,10,'Empty message has no ciphertext byte for the tamper demo.$'
msg_notallowed db 13,10,'The message is before unlock time or past expiry.$'
msg_readcount db 13,10,'Successful reads exhausted.$'
msg_wrongkey db 13,10,'Wrong key.$'
msg_locked db 13,10,'Five consecutive wrong keys: ciphertext tampered and message locked.$'
msg_locked_empty db 13,10,'Five wrong keys: message locked; empty message has no ciphertext to tamper.$'
msg_recovery_hint db 'Use option 4 with the current key to recover.$'
msg_lockstate db 13,10,'Access is locked for this session.$'
msg_badkey db 13,10,'Key must be between 0 and 255.$'
msg_badselect db 13,10,'Invalid range. Keep start/end between 1 and message length.$'
msg_badsettings db 13,10,'Invalid settings: delays must be 0-1439 with unlock <= expiry; read limit must be 0-99.$'
msg_crc_test db 13,10,'CRC-16/CCITT-FALSE test for 123456789: $'
msg_crc_pass db ' PASS (expected 29B1h)',13,10,'$'
msg_crc_fail db ' FAIL',13,10,'$'
msg_clock db 13,10,'Current DOS date/time: $'
date_dash db '-$'
time_colon db ':$'

status_title db '--- MESSAGE STATUS TABLE ---$'
status_storage db 'Storage: session memory; up to 40 messages, 80 bytes each; lost on exit',13,10,'$'
status_key db 'Key size: 8 bits (value hidden)$'
status_total db 'Stored messages: $'
status_active db 'Selected message number: $'
status_no_active db 'NONE$'
status_not_selected db 'NOT SELECTED$'
status_delay_unlock db 'Unlock delay (minutes): $'
status_delay_expiry db 'Expiry delay (minutes): $'
status_limit db 'Read limit: $'
status_reads db 'Successful reads: $'
status_len db 'Message length: $'
status_select db 'Encrypted range (1-based): $'
status_lock db 'Access lock: $'
status_unlocked db 'UNLOCKED$'
status_locked db 'LOCKED$'
status_integrity db 'CRC-16 state: $'
status_valid db 'VALID$'
status_invalid db 'MODIFIED$'
status_message db 'Message state: $'
status_ready db 'READY$'
status_empty db 'EMPTY$'
newline db 13,10,'$'
comma db ', $'
slash db '/$'

; ======================== CODE ========================
; The Std1.txt, Std2.txt, and Std3.txt files contain feature-specific source
; excerpts. The integrated, runnable program remains this assembly file.
; Review or place Student 1 changes in the marked STD1 blocks below.
; Review or place Student 2 changes in the marked STD2 blocks below.
; Review or place Student 3 changes in the marked STD3 blocks below.

main:
    mov ax, cs
    mov ds, ax

menu_loop:
    mov dx, offset menu_title
    mov ah, 09h
    int 21h

    mov dx, offset menu_text
    mov ah, 09h
    int 21h

    mov ah, 01h
    int 21h
    mov choice, al

    cmp choice, '1'
    je encrypt_menu
    cmp choice, '2'
    je select_message_menu
    cmp choice, '3'
    je read_menu
    cmp choice, '4'
    je select_menu
    cmp choice, '5'
    je integrity_menu
    cmp choice, '6'
    je rotate_menu
    cmp choice, '7'
    je list_messages_menu
    cmp choice, '8'
    je clock_menu
    cmp choice, '9'
    je status_menu
    cmp choice, '0'
    je exit_program

    jmp menu_loop

; ======================== STD1: DYNAMIC ENCRYPTION ========================
; Student 1 code location: encryption input, key handling, byte transform,
; hex ciphertext output, and the shared selected-range encryptor.
; Each new record also captures its own access schedule and read limit.
; 8-bit XOR transform: cipher[i] = plain[i] XOR key XOR (i + 1).
; >>> STD1 CODE BLOCK: see Std1.txt, "MESSAGE CREATION AND ENCRYPTION".
encrypt_menu:
    mov ax, message_count
    cmp ax, 40
    jae encrypt_storage_full

    mov dx, offset prompt_msg
    mov ah, 09h
    int 21h

    mov dx, offset input_buffer
    mov ah, 0ah
    int 21h

    mov bl, input_buffer[1]
    mov bh, 0
    mov new_message_length, bx
    cmp bx, 0
    je encrypt_empty_message

    mov dx, offset prompt_encrypt_scope
    mov ah, 09h
    int 21h
    call read_decimal
    cmp number_value, 1
    je encrypt_whole_message
    cmp number_value, 2
    jne encrypt_bad_scope

    mov dx, offset prompt_start
    mov ah, 09h
    int 21h
    call read_decimal
    mov ax, number_value
    mov select_input_start, ax

    mov dx, offset prompt_end
    mov ah, 09h
    int 21h
    call read_decimal
    mov ax, number_value
    mov select_input_end, ax

    mov ax, select_input_start
    cmp ax, 1
    jb encrypt_bad_range
    cmp ax, new_message_length
    ja encrypt_bad_range
    mov ax, select_input_end
    cmp ax, 1
    jb encrypt_bad_range
    cmp ax, new_message_length
    ja encrypt_bad_range
    mov ax, select_input_start
    cmp ax, select_input_end
    ja encrypt_bad_range
    jmp encrypt_scope_done

encrypt_whole_message:
    mov select_input_start, 1
    mov ax, new_message_length
    mov select_input_end, ax
    jmp encrypt_scope_done

encrypt_empty_message:
    mov select_input_start, 1
    mov select_input_end, 0

encrypt_scope_done:
    mov dx, offset prompt_key
    mov ah, 09h
    int 21h
    call read_decimal
    cmp number_value, 255
    ja encrypt_bad_key
    mov ax, number_value
    mov key_input, ax

; >>> STD2 EMBEDDED CODE: capture this message's access settings (see Std2.txt).
    mov dx, offset prompt_unlock
    mov ah, 09h
    int 21h
    call read_decimal
    mov ax, number_value
    cmp ax, 1439
    ja encrypt_bad_settings
    mov unlock_input, ax

    mov dx, offset prompt_expiry
    mov ah, 09h
    int 21h
    call read_decimal
    mov ax, number_value
    cmp ax, 1439
    ja encrypt_bad_settings
    mov expiry_input, ax
    mov ax, unlock_input
    cmp ax, expiry_input
    ja encrypt_bad_settings

    mov dx, offset prompt_limit
    mov ah, 09h
    int 21h
    call read_decimal
    mov ax, number_value
    cmp ax, 99
    ja encrypt_bad_settings
    mov read_limit_input, ax
; <<< END STD2 ACCESS-SETTINGS INPUT.

; >>> STD2 EMBEDDED CODE: turn delays into this message's absolute deadlines.
; Snapshot once after all settings have been entered.
    call get_current_timestamp
    mov ax, now_low
    add ax, unlock_input
    mov new_unlock_low, ax
    mov ax, now_high
    adc ax, 0
    mov new_unlock_high, ax
    mov ax, now_low
    add ax, expiry_input
    mov new_expiry_low, ax
    mov ax, now_high
    adc ax, 0
    mov new_expiry_high, ax
; <<< END STD2 DEADLINE CALCULATION.

; Commit only after every input has been validated.
    call save_current_message
    mov ax, message_count
    mov active_message, ax
    inc message_count
    mov message_selected, 0

    mov bl, input_buffer[1]
    mov bh, 0
    mov text_len, bx
    mov si, 0
clear_message:
    cmp si, 82
    jae copy_plain
    mov msg_plain[si], 0
    mov msg_enc[si], 0
    inc si
    jmp clear_message

copy_plain:
    mov si, 0
copy_loop:
    cmp si, text_len
    jae copy_done
    mov al, input_buffer[si+2]
    mov msg_plain[si], al
    mov msg_enc[si], al
    inc si
    jmp copy_loop
copy_done:
    mov si, text_len
    mov msg_plain[si], 0
    mov msg_enc[si], 0
    mov ax, key_input
    mov key_value, ax
    mov ax, unlock_input
    mov unlock_delay, ax
    mov ax, expiry_input
    mov expiry_delay, ax
    mov ax, new_unlock_low
    mov unlock_low, ax
    mov ax, new_unlock_high
    mov unlock_high, ax
    mov ax, new_expiry_low
    mov expiry_low, ax
    mov ax, new_expiry_high
    mov expiry_high, ax
; >>> STD2 EMBEDDED CODE: initialize per-message access state.
    mov ax, read_limit_input
    mov read_limit, ax
    mov read_count, 0
; <<< END STD2 ACCESS-STATE INITIALIZATION.
    mov wrong_attempts, 0
    mov locked, 0
    mov ax, select_input_start
    mov select_start, ax
    mov ax, select_input_end
    mov select_end, ax
    mov integrity_ok, 1
    mov text_ready, 1
    call encrypt_selected_range
    call calculate_checksum
    mov checksum, ax
    call save_current_message

    mov dx, offset msg_new_created
    mov ah, 09h
    int 21h
    mov dx, offset msg_cipher
    mov ah, 09h
    int 21h
    call print_cipher
    jmp menu_loop

encrypt_bad_key:
    mov dx, offset msg_badkey
    mov ah, 09h
    int 21h
    jmp menu_loop

encrypt_bad_scope:
    mov dx, offset msg_bad_scope
    mov ah, 09h
    int 21h
    jmp menu_loop

encrypt_bad_range:
    mov dx, offset msg_badselect
    mov ah, 09h
    int 21h
    jmp menu_loop

encrypt_storage_full:
    mov dx, offset msg_storage_full
    mov ah, 09h
    int 21h
    jmp menu_loop

encrypt_bad_settings:
    mov dx, offset msg_badsettings
    mov ah, 09h
    int 21h
    jmp menu_loop

; Encrypt bytes in [start,end] using key XOR 1-based position.
encrypt_selected_range:
    mov ax, select_start
    cmp ax, 1
    jb encrypt_range_done
    mov bx, text_len
    cmp ax, bx
    ja encrypt_range_done

    mov ax, select_end
    cmp ax, 1
    jb encrypt_range_done
    mov bx, text_len
    cmp ax, bx
    ja encrypt_range_done

    mov ax, select_start
    mov bx, select_end
    cmp ax, bx
    ja encrypt_range_done

    mov position, ax
encrypt_range_loop:
    mov ax, position
    cmp ax, select_end
    ja encrypt_range_done

    mov si, position
    dec si
    mov al, msg_enc[si]
    mov ah, 0
    mov bx, position
    mov cx, key_value
    xor cx, bx
    xor al, cl
    mov msg_enc[si], al

    inc position
    jmp encrypt_range_loop
encrypt_range_done:
    ret
; <<< END STD1 CODE BLOCK.

; ======================== STD2: SCHEDULED AND LIMITED ACCESS ========================
; Student 2 code location: message read gate, time-window checks, read limit,
; and repeated-wrong-key lock.
; >>> STD2 CODE BLOCK: see Std2.txt, "READ GATE AND WRONG-KEY LOCK".
read_menu:
    cmp message_count, 0
    je read_no_message
    cmp message_selected, 1
    jne read_select_required
    cmp text_ready, 1
    jne read_no_message

    cmp locked, 1
    je read_locked

    mov ax, read_count
    cmp ax, read_limit
    jae read_limit_reached

    call get_current_timestamp
    mov ax, now_high
    cmp ax, unlock_high
    jb read_not_allowed
    ja read_check_expiry
    mov ax, now_low
    cmp ax, unlock_low
    jb read_not_allowed
read_check_expiry:
    mov ax, now_high
    cmp ax, expiry_high
    ja read_not_allowed
    jb read_check_key
    mov ax, now_low
    cmp ax, expiry_low
    ja read_not_allowed

read_check_key:
    call calculate_checksum
    cmp dx, checksum
    jne read_integrity_error

    mov dx, offset prompt_accesskey
    mov ah, 09h
    int 21h
    call read_decimal
    cmp number_value, 255
    ja read_wrong_key
    mov ax, number_value
    cmp ax, key_value
    jne read_wrong_key
    mov wrong_attempts, 0

    mov dx, offset msg_plainout
    mov ah, 09h
    int 21h
    call print_plain

    inc read_count
    call save_current_message
    jmp menu_loop

read_no_message:
    mov dx, offset err_nomsg
    mov ah, 09h
    int 21h
    jmp menu_loop

read_select_required:
    mov dx, offset msg_select_required
    mov ah, 09h
    int 21h
    jmp menu_loop

read_limit_reached:
    mov dx, offset msg_readcount
    mov ah, 09h
    int 21h
    jmp menu_loop

read_locked:
    mov dx, offset msg_lockstate
    mov ah, 09h
    int 21h
    jmp menu_loop

read_wrong_key:
    call record_wrong_key
    jmp menu_loop

record_wrong_key:
    inc wrong_attempts
    mov dx, offset msg_wrongkey
    mov ah, 09h
    int 21h
    cmp wrong_attempts, 5
    jb record_wrong_save
    mov locked, 1
    cmp text_len, 0
    je record_wrong_empty
    mov integrity_ok, 0
    mov si, select_start
    dec si
    mov al, msg_enc[si]
    xor al, 1
    mov msg_enc[si], al
    mov dx, offset msg_locked
    mov ah, 09h
    int 21h
    mov dx, offset msg_recovery_hint
    mov ah, 09h
    int 21h
    jmp record_wrong_save
record_wrong_empty:
    mov dx, offset msg_locked_empty
    mov ah, 09h
    int 21h
record_wrong_save:
    call save_current_message
    ret

read_not_allowed:
    mov dx, offset msg_notallowed
    mov ah, 09h
    int 21h
    jmp menu_loop

read_integrity_error:
    mov integrity_ok, 0
    call save_current_message
    mov dx, offset err_integrity
    mov ah, 09h
    int 21h
    jmp menu_loop

; Selecting a stored message restores its independent message/access record.
; <<< END STD2 READ-GATE BLOCK.
; >>> STD2 CODE BLOCK: see Std2.txt, "MESSAGE SELECTION AND LISTING".
select_message_menu:
    cmp message_count, 0
    je select_message_none
    mov dx, offset prompt_message_id
    mov ah, 09h
    int 21h
    mov ax, 1
    call print_decimal
    mov dx, offset msg_number_range
    mov ah, 09h
    int 21h
    mov ax, message_count
    call print_decimal
    mov dx, offset msg_number_end
    mov ah, 09h
    int 21h
    call read_decimal
    cmp number_value, 1
    jb select_message_invalid
    mov ax, number_value
    cmp ax, message_count
    ja select_message_invalid

    mov ax, number_value
    dec ax
    mov selected_message, ax
    call save_current_message
    mov ax, selected_message
    mov active_message, ax
    call load_current_message
    mov message_selected, 1
    mov dx, offset msg_now_active
    mov ah, 09h
    int 21h
    jmp menu_loop

select_message_none:
    mov dx, offset msg_no_messages
    mov ah, 09h
    int 21h
    jmp menu_loop

select_message_invalid:
    mov dx, offset msg_invalid_message_id
    mov ah, 09h
    int 21h
    jmp menu_loop

list_messages_menu:
    cmp message_count, 0
    je select_message_none
    call save_current_message
    mov list_index, 0
list_messages_loop:
    mov ax, list_index
    cmp ax, message_count
    jae list_messages_done
    mov dx, offset msg_list_item
    mov ah, 09h
    int 21h
    mov ax, list_index
    inc ax
    call print_decimal

    mov dx, offset msg_list_length
    mov ah, 09h
    int 21h
    mov ax, list_index
    shl ax, 1
    mov si, ax
    mov ax, stored_lengths[si]
    call print_decimal

    mov dx, offset msg_list_reads
    mov ah, 09h
    int 21h
    mov ax, list_index
    shl ax, 1
    mov si, ax
    mov ax, stored_read_counts[si]
    call print_decimal
    mov dx, offset slash
    mov ah, 09h
    int 21h
    mov ax, stored_read_limits[si]
    call print_decimal

    mov ax, list_index
    cmp ax, active_message
    jne list_messages_newline
    cmp message_selected, 1
    jne list_messages_newline
    mov dx, offset msg_active_marker
    mov ah, 09h
    int 21h
list_messages_newline:
    mov dx, offset newline
    mov ah, 09h
    int 21h
    inc list_index
    jmp list_messages_loop
list_messages_done:
    jmp menu_loop

clock_menu:
    call print_current_datetime
    jmp menu_loop
; <<< END STD2 SELECTION/LISTING BLOCK.

; ======================== STD1: SELECTIVE MESSAGE ENCRYPTION ========================
; Student 1 code location: validate the inclusive range, restore plaintext,
; then encrypt only the selected bytes. Recovery also calls Student 2 and 3
; helpers for authentication, lock state, and CRC recalculation.
; >>> STD1 CODE BLOCK: see Std1.txt, "RANGE SELECTION AND RECOVERY".
select_menu:
    cmp text_ready, 1
    jne select_no_message
    cmp message_selected, 1
    jne select_message_required

    mov recovering, 0
    cmp locked, 1
    je select_recovery_auth
    cmp integrity_ok, 1
    jne select_recovery_auth
    call calculate_checksum
    cmp dx, checksum
    jne select_detected_corruption
    jmp select_range_prompt
select_detected_corruption:
    mov integrity_ok, 0
    call save_current_message

select_recovery_auth:
    mov recovering, 1
    mov dx, offset prompt_currentkey
    mov ah, 09h
    int 21h
    call read_decimal
    cmp number_value, 255
    ja select_recovery_wrong
    mov ax, number_value
    cmp ax, key_value
    jne select_recovery_wrong
    cmp text_len, 0
    je select_recover_empty
    jmp select_range_prompt

select_range_prompt:
    mov dx, offset prompt_start
    mov ah, 09h
    int 21h
    call read_decimal
    mov ax, number_value
    mov select_input_start, ax

    mov dx, offset prompt_end
    mov ah, 09h
    int 21h
    call read_decimal
    mov ax, number_value
    mov select_input_end, ax

    mov ax, select_input_start
    cmp ax, 1
    jb select_invalid
    mov bx, text_len
    cmp ax, bx
    ja select_invalid

    mov ax, select_input_end
    cmp ax, 1
    jb select_invalid
    mov bx, text_len
    cmp ax, bx
    ja select_invalid

    mov ax, select_input_start
    cmp ax, select_input_end
    ja select_invalid

    mov ax, select_input_start
    mov select_start, ax
    mov ax, select_input_end
    mov select_end, ax
    mov si, 0
restore_loop:
    cmp si, text_len
    jae restore_done
    mov al, msg_plain[si]
    mov msg_enc[si], al
    inc si
    jmp restore_loop
restore_done:
    call encrypt_selected_range
    call calculate_checksum
    mov checksum, ax
    mov integrity_ok, 1
    cmp recovering, 1
    jne select_save
    mov locked, 0
    mov wrong_attempts, 0
    mov recovering, 0
    mov dx, offset msg_recovered
    mov ah, 09h
    int 21h
select_save:
    call save_current_message

    mov dx, offset ok_select
    mov ah, 09h
    int 21h
    jmp menu_loop

select_recover_empty:
    mov locked, 0
    mov wrong_attempts, 0
    mov integrity_ok, 1
    call calculate_checksum
    mov checksum, ax
    mov recovering, 0
    call save_current_message
    mov dx, offset msg_recovered
    mov ah, 09h
    int 21h
    jmp menu_loop

select_recovery_wrong:
    cmp locked, 1
    je select_recovery_locked_wrong
    call record_wrong_key
    jmp menu_loop
select_recovery_locked_wrong:
    mov dx, offset msg_recovery_wrong
    mov ah, 09h
    int 21h
    jmp menu_loop

select_no_message:
    mov dx, offset err_nomsg
    mov ah, 09h
    int 21h
    jmp menu_loop

select_message_required:
    mov dx, offset msg_select_for_feature
    mov ah, 09h
    int 21h
    jmp menu_loop

select_invalid:
    mov dx, offset msg_badselect
    mov ah, 09h
    int 21h
    jmp menu_loop
; <<< END STD1 RANGE-SELECTION BLOCK.

; ======================== STD3: INTEGRITY VERIFICATION ========================
; Student 3 code location: CRC self-test, message verification, and tamper demo.
; >>> STD3 CODE BLOCK: see Std3.txt, "INTEGRITY TEST AND KEY ROTATION".
integrity_menu:
    cmp message_count, 0
    je integrity_no_message
    cmp message_selected, 1
    jne integrity_select_required
    cmp text_ready, 1
    jne integrity_no_message

    call crc_self_test

; Verify first
    call calculate_checksum
    cmp dx, checksum
    jne integrity_failed

    mov dx, offset ok_integrity
    mov ah, 09h
    int 21h
    mov integrity_ok, 1
    call save_current_message
    jmp damage_prompt

integrity_failed:
    mov dx, offset err_integrity
    mov ah, 09h
    int 21h
    mov integrity_ok, 0
    call save_current_message
    jmp menu_loop

damage_prompt:
; Test detection using a temporary copy so the stored message remains readable.
    cmp text_len, 0
    je integrity_empty_message
    mov si, 0
    mov cx, text_len
integrity_copy_loop:
    mov al, msg_enc[si]
    mov tamper_buffer[si], al
    inc si
    loop integrity_copy_loop

    mov si, select_start
    dec si
    mov al, tamper_buffer[si]
    xor al, 1
    mov tamper_buffer[si], al
    mov si, offset tamper_buffer
    mov cx, text_len
    call crc16
    cmp ax, checksum
    je integrity_tamper_missed
    mov dx, offset msg_tamper_detected
    jmp integrity_tamper_report

integrity_tamper_missed:
    mov dx, offset msg_tamper_missed
integrity_tamper_report:
    mov ah, 09h
    int 21h
    mov si, 0
    mov cx, 80
    xor al, al
integrity_clear_tamper:
    mov tamper_buffer[si], al
    inc si
    loop integrity_clear_tamper
    jmp menu_loop

integrity_empty_message:
    mov dx, offset msg_no_cipher
    mov ah, 09h
    int 21h
    jmp menu_loop

integrity_no_message:
    mov dx, offset err_nomsg
    mov ah, 09h
    int 21h
    jmp menu_loop

integrity_select_required:
    mov dx, offset msg_select_for_feature
    mov ah, 09h
    int 21h
    jmp menu_loop

; Student 3 code location: rotate the selected range's key and update its CRC.
rotate_menu:
    cmp message_count, 0
    je rotate_no_message
    cmp message_selected, 1
    jne rotate_select_required
    cmp text_ready, 1
    jne rotate_no_message
    cmp locked, 1
    je rotate_locked

    mov dx, offset prompt_currentkey
    mov ah, 09h
    int 21h
    call read_decimal
    cmp number_value, 255
    ja rotate_wrong_current
    mov ax, number_value
    cmp ax, key_value
    jne rotate_wrong_current
    mov wrong_attempts, 0
    call save_current_message

    call calculate_checksum
    cmp dx, checksum
    jne rotate_integrity_error

    mov dx, offset prompt_newkey
    mov ah, 09h
    int 21h
    call read_decimal
    cmp number_value, 255
    ja rotate_bad_key

    mov si, select_start
    dec si
rotate_restore_loop:
    mov ax, select_end
    cmp si, ax
    jae rotate_restore_done
    mov al, msg_plain[si]
    mov msg_enc[si], al
    inc si
    jmp rotate_restore_loop
rotate_restore_done:

    mov ax, number_value
    mov key_value, ax

    call encrypt_selected_range
    call calculate_checksum
    mov checksum, ax
    mov integrity_ok, 1
    call save_current_message

    mov dx, offset ok_rotate
    mov ah, 09h
    int 21h
    jmp menu_loop

rotate_bad_key:
    mov dx, offset msg_badkey
    mov ah, 09h
    int 21h
    jmp menu_loop

rotate_wrong_current:
    call record_wrong_key
    jmp menu_loop

rotate_integrity_error:
    mov integrity_ok, 0
    call save_current_message
    mov dx, offset err_integrity
    mov ah, 09h
    int 21h
    jmp menu_loop

rotate_no_message:
    mov dx, offset err_nomsg
    mov ah, 09h
    int 21h
    jmp menu_loop

rotate_select_required:
    mov dx, offset msg_select_for_feature
    mov ah, 09h
    int 21h
    jmp menu_loop

rotate_locked:
    mov dx, offset msg_rotate_locked
    mov ah, 09h
    int 21h
    jmp menu_loop
; <<< END STD3 INTEGRITY/ROTATION BLOCK.

; ======================== STATUS ========================
; Student 1 display code location: colored message-status table.
; >>> STD1 CODE BLOCK: see Std1.txt, "COLORED MESSAGE-STATUS TABLE".
status_menu:
    mov dx, offset newline
    mov ah, 09h
    int 21h
    mov dx, offset status_title
    mov bl, 0Bh
    call print_colored_string
    mov dx, offset newline
    mov ah, 09h
    int 21h

    mov dx, offset status_storage
    mov ah, 09h
    int 21h

    mov dx, offset status_total
    mov bl, 0Bh
    call print_colored_string
    mov ax, message_count
    call print_decimal
    mov dx, offset newline
    mov ah, 09h
    int 21h

    mov dx, offset status_active
    mov bl, 0Bh
    call print_colored_string
    cmp message_selected, 1
    jne status_no_active_row
    cmp active_message, 0FFFFh
    je status_no_active_row
    mov ax, active_message
    inc ax
    call print_decimal
    mov dx, offset newline
    mov ah, 09h
    int 21h
    jmp status_active_done
status_no_active_row:
    mov dx, offset status_no_active
    mov bl, 08h
    call print_colored_string
    mov dx, offset newline
    mov ah, 09h
    int 21h
    jmp status_message_row
status_active_done:

    mov dx, offset status_key
    mov bl, 0Eh
    call print_colored_string
    mov dx, offset newline
    mov ah, 09h
    int 21h

    mov dx, offset status_delay_unlock
    mov bl, 0Bh
    call print_colored_string
    mov ax, unlock_delay
    call print_decimal
    mov dx, offset newline
    mov ah, 09h
    int 21h

    mov dx, offset status_delay_expiry
    mov bl, 0Bh
    call print_colored_string
    mov ax, expiry_delay
    call print_decimal
    mov dx, offset newline
    mov ah, 09h
    int 21h

    mov dx, offset status_limit
    mov bl, 0Bh
    call print_colored_string
    mov ax, read_limit
    call print_decimal
    mov dx, offset newline
    mov ah, 09h
    int 21h

    mov dx, offset status_reads
    mov bl, 0Bh
    call print_colored_string
    mov ax, read_count
    call print_decimal
    mov dx, offset newline
    mov ah, 09h
    int 21h

    mov dx, offset status_len
    mov bl, 0Bh
    call print_colored_string
    mov ax, text_len
    call print_decimal
    mov dx, offset newline
    mov ah, 09h
    int 21h

    mov dx, offset status_select
    mov bl, 0Bh
    call print_colored_string
    mov ax, select_start
    call print_decimal
    mov dx, offset comma
    mov ah, 09h
    int 21h
    mov ax, select_end
    call print_decimal
    mov dx, offset newline
    mov ah, 09h
    int 21h

    mov dx, offset status_lock
    mov bl, 0Bh
    call print_colored_string
    cmp locked, 1
    je status_is_locked
    mov dx, offset status_unlocked
    mov bl, 0Ah
    call print_colored_string
    mov dx, offset newline
    mov ah, 09h
    int 21h
    jmp status_integrity_row
status_is_locked:
    mov dx, offset status_locked
    mov bl, 0Ch
    call print_colored_string
    mov dx, offset newline
    mov ah, 09h
    int 21h

status_integrity_row:
    mov dx, offset status_integrity
    mov bl, 0Bh
    call print_colored_string
    cmp integrity_ok, 1
    je status_integrity_valid
    mov dx, offset status_invalid
    mov bl, 0Ch
    call print_colored_string
    mov dx, offset newline
    mov ah, 09h
    int 21h
    jmp status_message_row
status_integrity_valid:
    mov dx, offset status_valid
    mov bl, 0Ah
    call print_colored_string
    mov dx, offset newline
    mov ah, 09h
    int 21h

status_message_row:
    mov dx, offset status_message
    mov bl, 0Bh
    call print_colored_string
    cmp message_selected, 1
    jne status_not_selected_row
    cmp text_ready, 1
    jne status_is_empty
    mov dx, offset status_ready
    mov bl, 0Ah
    call print_colored_string
    jmp status_message_done
status_is_empty:
    mov dx, offset status_empty
    mov bl, 08h
    call print_colored_string
    jmp status_message_done
status_not_selected_row:
    mov dx, offset status_not_selected
    mov bl, 08h
    call print_colored_string
status_message_done:
    mov dx, offset newline
    mov ah, 09h
    int 21h
    jmp menu_loop
; <<< END STD1 STATUS-TABLE BLOCK.

; ======================== MULTI-MESSAGE STORAGE ========================
; >>> STD2 CODE BLOCK: see Std2.txt, "PER-MESSAGE STORAGE".
; Save the active workspace into its fixed 80-byte in-memory slot.
save_current_message:
    cmp active_message, 0FFFFh
    je save_current_done
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    mov ax, active_message
    mov bx, 80
    mul bx
    mov bx, ax
    mov si, 0
    mov cx, 80
save_message_bytes:
    mov al, msg_plain[si]
    mov stored_plain[bx+si], al
    mov al, msg_enc[si]
    mov stored_enc[bx+si], al
    inc si
    loop save_message_bytes

    mov ax, active_message
    shl ax, 1
    mov si, ax
    mov ax, text_len
    mov stored_lengths[si], ax
    mov ax, key_value
    mov stored_keys[si], ax
    mov ax, unlock_delay
    mov stored_unlock_delays[si], ax
    mov ax, expiry_delay
    mov stored_expiry_delays[si], ax
    mov ax, unlock_low
    mov stored_unlock_low[si], ax
    mov ax, unlock_high
    mov stored_unlock_high[si], ax
    mov ax, expiry_low
    mov stored_expiry_low[si], ax
    mov ax, expiry_high
    mov stored_expiry_high[si], ax
    mov ax, read_limit
    mov stored_read_limits[si], ax
    mov ax, read_count
    mov stored_read_counts[si], ax
    mov ax, checksum
    mov stored_checksums[si], ax
    mov ax, select_start
    mov stored_select_starts[si], ax
    mov ax, select_end
    mov stored_select_ends[si], ax

    mov si, active_message
    mov al, wrong_attempts
    mov stored_wrong_attempts[si], al
    mov al, locked
    mov stored_locked[si], al
    mov al, integrity_ok
    mov stored_integrity_ok[si], al
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
save_current_done:
    ret

; Restore a selected message and all of its per-message access metadata.
load_current_message:
    push ax
    push bx
    push cx
    push dx
    push si
    push di
    mov ax, active_message
    mov bx, 80
    mul bx
    mov bx, ax
    mov si, 0
    mov cx, 80
load_message_bytes:
    mov al, stored_plain[bx+si]
    mov msg_plain[si], al
    mov al, stored_enc[bx+si]
    mov msg_enc[si], al
    inc si
    loop load_message_bytes

    mov ax, active_message
    shl ax, 1
    mov si, ax
    mov ax, stored_lengths[si]
    mov text_len, ax
    mov ax, stored_keys[si]
    mov key_value, ax
    mov ax, stored_unlock_delays[si]
    mov unlock_delay, ax
    mov ax, stored_expiry_delays[si]
    mov expiry_delay, ax
    mov ax, stored_unlock_low[si]
    mov unlock_low, ax
    mov ax, stored_unlock_high[si]
    mov unlock_high, ax
    mov ax, stored_expiry_low[si]
    mov expiry_low, ax
    mov ax, stored_expiry_high[si]
    mov expiry_high, ax
    mov ax, stored_read_limits[si]
    mov read_limit, ax
    mov ax, stored_read_counts[si]
    mov read_count, ax
    mov ax, stored_checksums[si]
    mov checksum, ax
    mov ax, stored_select_starts[si]
    mov select_start, ax
    mov ax, stored_select_ends[si]
    mov select_end, ax

    mov si, active_message
    mov al, stored_wrong_attempts[si]
    mov wrong_attempts, al
    mov al, stored_locked[si]
    mov locked, al
    mov al, stored_integrity_ok[si]
    mov integrity_ok, al
    mov ax, text_len
    mov si, ax
    mov msg_plain[si], 0
    mov msg_enc[si], 0
    mov text_ready, 1
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    ret
; <<< END STD2 STORAGE BLOCK.

; ======================== UTILITIES ========================
; Shared input/number helpers used by all three students' feature blocks.
read_decimal:
    mov dx, offset dec_buffer
    mov ah, 0ah
    int 21h

    mov bl, dec_buffer[1]
    mov bh, 0
    mov number_value, 0
    mov si, 0
read_dec_loop:
    cmp si, bx
    jae read_dec_done
    mov al, dec_buffer[si+2]
    cmp al, '0'
    jb read_dec_invalid
    cmp al, '9'
    ja read_dec_invalid

    sub al, '0'
    mov ah, 0
    mov cx, number_value
    cmp cx, 6553
    ja read_dec_invalid
    jb read_dec_accumulate
    cmp al, 5
    ja read_dec_invalid
read_dec_accumulate:
    mov dx, 10
    push ax
    mov ax, cx
    mul dx
    pop cx
    add ax, cx
    mov number_value, ax
    inc si
    jmp read_dec_loop
read_dec_invalid:
    mov number_value, 0FFFFh
read_dec_done:
    mov ah, 02h
    mov dl, 13
    int 21h
    mov dl, 10
    int 21h
    ret

print_decimal:
    mov cx, 0
    mov bx, 10
print_push:
    mov dx, 0
    div bx
    push dx
    inc cx
    cmp ax, 0
    jne print_push
print_pop:
    pop dx
    add dl, '0'
    mov ah, 02h
    int 21h
    loop print_pop
    ret

; >>> STD1 CODE BLOCK: see Std1.txt, "HEX CIPHERTEXT OUTPUT".
print_cipher:
    cmp text_len, 0
    je print_cipher_done
    mov si, 0
print_cipher_loop:
    cmp si, text_len
    jae print_cipher_done
    mov al, msg_enc[si]
    call print_hex_byte
    mov dl, ' '
    mov ah, 02h
    int 21h
    inc si
    jmp print_cipher_loop
print_cipher_done:
    mov dx, offset newline
    mov ah, 09h
    int 21h
    ret
; <<< END STD1 HEX-OUTPUT BLOCK.

; >>> STD1 CODE BLOCK: see Std1.txt, "DECRYPTED DISPLAY AND HIGHLIGHT".
print_plain:
    cmp text_len, 0
    je print_plain_done
    mov si, 0
print_plain_loop:
    cmp si, text_len
    jae print_plain_done
    mov al, msg_enc[si]

    mov bx, si
    inc bx
    cmp bx, select_start
    jb print_plain_direct
    cmp bx, select_end
    ja print_plain_direct

; Student 1 display code location: decrypt and highlight the selected range.
; Decrypt only the selected cipher range.
    mov dl, al
    mov ax, key_value
    mov cl, al
    xor cl, bl
    xor dl, cl
    mov al, dl

print_plain_direct:
    cmp bx, select_start
    jb print_plain_unhighlighted
    cmp bx, select_end
    ja print_plain_unhighlighted
    mov bl, 0Eh
    call print_color_char
    jmp print_plain_advance
print_plain_unhighlighted:
    mov ah, 02h
    mov dl, al
    int 21h
print_plain_advance:
    inc si
    jmp print_plain_loop
print_plain_done:
    mov dx, offset newline
    mov ah, 09h
    int 21h
    ret
; <<< END STD1 DISPLAY BLOCK.

; >>> STD3 SUPPORT CODE: checksum wrapper, CRC-16, reference test, hex output.
calculate_checksum:
    mov si, offset msg_enc
    mov cx, text_len
    call crc16
    mov checksum_new, ax
    mov dx, ax
    ret

; Student 3 code location: CRC-16/CCITT-FALSE and the reference-vector check.
; CRC-16/CCITT-FALSE: poly=1021h, init=FFFFh, refin/refout=false, xorout=0.
; Input DS:SI and CX byte count; returns CRC in AX.
crc16:
    push bx
    push cx
    push si
    push di
    mov di, cx
    mov ax, 0FFFFh
crc16_byte:
    cmp di, 0
    je crc16_done
    mov bl, [si]
    xor ah, bl
    mov cx, 8
crc16_bit:
    shl ax, 1
    jnc crc16_no_poly
    xor ax, 1021h
crc16_no_poly:
    loop crc16_bit
    inc si
    dec di
    jmp crc16_byte
crc16_done:
    pop di
    pop si
    pop cx
    pop bx
    ret

crc_self_test:
    mov dx, offset msg_crc_test
    mov ah, 09h
    int 21h
    mov si, offset crc_test_text
    mov cx, 9
    call crc16
    call print_hex_word
    cmp ax, 29B1h
    jne crc_self_test_failed
    mov dx, offset msg_crc_pass
    mov ah, 09h
    int 21h
    ret
crc_self_test_failed:
    mov dx, offset msg_crc_fail
    mov ah, 09h
    int 21h
    ret

print_hex_word:
    push ax
    mov al, ah
    call print_hex_byte
    pop ax
    call print_hex_byte
    ret

print_hex_byte:
    push ax
    push bx
    push si
    mov bl, al
    mov cl, 4
    shr al, cl
    and al, 0Fh
    xor ah, ah
    mov si, ax
    mov dl, hex_digits[si]
    mov ah, 02h
    int 21h
    mov al, bl
    and al, 0Fh
    xor ah, ah
    mov si, ax
    mov dl, hex_digits[si]
    mov ah, 02h
    int 21h
    pop si
    pop bx
    pop ax
    ret
; <<< END STD3 CRC SUPPORT BLOCK.

; Student 1 display helper: write highlighted characters with BIOS INT 10h.
; Input AL character and BL text attribute. Advance cursor after INT 10h/09h.
; >>> STD1 CODE BLOCK: see Std1.txt, "BIOS COLOR HELPERS".
print_color_char:
    push bx
    push cx
    push dx
    mov bh, 0
    mov cx, 1
    mov ah, 09h
    int 10h
    mov bh, 0
    mov ah, 03h
    int 10h
    inc dl
    cmp dl, 80
    jb print_color_set_cursor
    mov dl, 0
    inc dh
print_color_set_cursor:
    mov bh, 0
    mov ah, 02h
    int 10h
    pop dx
    pop cx
    pop bx
    ret

; Input DS:DX points to a '$'-terminated string, BL is its color attribute.
print_colored_string:
    push ax
    push bx
    push dx
    push si
    mov si, dx
print_colored_loop:
    mov al, [si]
    cmp al, '$'
    je print_colored_done
    call print_color_char
    inc si
    jmp print_colored_loop
print_colored_done:
    pop si
    pop dx
    pop bx
    pop ax
    ret
; <<< END STD1 BIOS-COLOR BLOCK.

; Student 2 time helper: convert DOS date/time to a comparable timestamp.
; Convert Gregorian date/time to minutes since 1980-01-01. Minute precision
; matches the schedule input. Retry if the date changes while sampling time.
; >>> STD2 CODE BLOCK: see Std2.txt, "DOS DATE/TIME CONVERSION".
get_current_timestamp:
    push bx
    push cx
    push si
    push di
timestamp_retry:
    mov ah, 2Ah
    int 21h
    mov month_temp, dh
    mov day_temp, dl
    mov year_temp, cx

    mov ax, year_temp
    sub ax, 1980
    mov bx, 365
    mul bx
    mov days_temp, ax
    mov year_counter, 1980
timestamp_year_loop:
    mov ax, year_counter
    cmp ax, year_temp
    jae timestamp_years_done
    mov bx, 4
    xor dx, dx
    div bx
    cmp dx, 0
    jne timestamp_next_year
    mov ax, year_counter
    mov bx, 100
    xor dx, dx
    div bx
    cmp dx, 0
    jne timestamp_leap_day
    mov ax, year_counter
    mov bx, 400
    xor dx, dx
    div bx
    cmp dx, 0
    jne timestamp_next_year
timestamp_leap_day:
    inc days_temp
timestamp_next_year:
    inc year_counter
    jmp timestamp_year_loop

timestamp_years_done:
    mov is_leap, 0
    mov ax, year_temp
    mov bx, 4
    xor dx, dx
    div bx
    cmp dx, 0
    jne timestamp_months
    mov is_leap, 1
    mov ax, year_temp
    mov bx, 100
    xor dx, dx
    div bx
    cmp dx, 0
    jne timestamp_months
    mov ax, year_temp
    mov bx, 400
    xor dx, dx
    div bx
    cmp dx, 0
    je timestamp_months
    mov is_leap, 0

timestamp_months:
    xor cx, cx
    mov cl, month_temp
    dec cx
    mov si, 0
    cmp cx, 0
    je timestamp_months_done
timestamp_month_loop:
    mov al, month_days[si]
    cmp si, 1
    jne timestamp_add_month_days
    cmp is_leap, 1
    jne timestamp_add_month_days
    inc al
timestamp_add_month_days:
    xor ah, ah
    add days_temp, ax
    inc si
    loop timestamp_month_loop
timestamp_months_done:
    xor ax, ax
    mov al, day_temp
    dec ax
    add days_temp, ax

    mov ax, days_temp
    mov bx, 1440
    mul bx
    mov now_low, ax
    mov now_high, dx

    mov ah, 2Ch
    int 21h
    mov hour_temp, ch
    mov minute_temp, cl
    xor ax, ax
    mov al, hour_temp
    mov bx, 60
    mul bx
    mov di, ax
    xor ax, ax
    mov al, minute_temp
    add di, ax
    add now_low, di
    adc now_high, 0

    mov ah, 2Ah
    int 21h
    cmp cx, year_temp
    jne timestamp_retry
    cmp dh, month_temp
    jne timestamp_retry
    cmp dl, day_temp
    jne timestamp_retry
    pop di
    pop si
    pop cx
    pop bx
    ret

print_current_datetime:
    mov dx, offset msg_clock
    mov ah, 09h
    int 21h
    mov ah, 2Ah
    int 21h
    mov year_temp, cx
    mov month_temp, dh
    mov day_temp, dl
    mov ax, year_temp
    call print_decimal
    mov dx, offset date_dash
    mov ah, 09h
    int 21h
    xor ax, ax
    mov al, month_temp
    call print_two_digits
    mov dx, offset date_dash
    mov ah, 09h
    int 21h
    xor ax, ax
    mov al, day_temp
    call print_two_digits
    mov dl, ' '
    mov ah, 02h
    int 21h

    mov ah, 2Ch
    int 21h
    mov hour_temp, ch
    mov minute_temp, cl
    mov second_temp, dh
    xor ax, ax
    mov al, hour_temp
    call print_two_digits
    mov dx, offset time_colon
    mov ah, 09h
    int 21h
    xor ax, ax
    mov al, minute_temp
    call print_two_digits
    mov dx, offset time_colon
    mov ah, 09h
    int 21h
    xor ax, ax
    mov al, second_temp
    call print_two_digits
    mov dx, offset newline
    mov ah, 09h
    int 21h
    ret

print_two_digits:
    cmp ax, 10
    jae print_two_digits_value
    push ax
    mov dl, '0'
    mov ah, 02h
    int 21h
    pop ax
print_two_digits_value:
    call print_decimal
    ret
; <<< END STD2 DATE/TIME BLOCK.

exit_program:
    mov ah, 4ch
    int 21h
