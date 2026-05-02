# Secure File Sharing Tool

This tool is built for a small no-profit organization where field researchers can share sensitive data or documents such as witness statements, photos and videos, location notes, and reports. This is a simple and secure way to share files between team members of organization using basic tools they already have(Linux, SSH, Command line). The system ensures that the file is protected using cryptographic techniques (like key generation and hashing), so that only the intended receiver can access it.

Follow these steps one-by-one before running the system:

# Secure File Sharing Tool

# Project Description

This project implements a simple and secure command-line file sharing system designed for sensitive data handling. It allows users to encrypt, transfer, and verify files using standard Linux tools.

The system simulates two users:

**Alice (Sender)** → encrypts and sends files
**Bob (Receiver)** → decrypts and verifies files

The goal is to ensure that:

Only the intended recipient can read or access the file
Files are not modified during transfer
All operations are logged for accountability

---

# Tools Used

`age` → file encryption and decryption
`sha256sum` → checksum generation for integrity verification
`bash` → scripting
`scp` (optional) → secure file transfer

---

# Project Structure
Follow these steps one-by-one before running the system: 

Ensure that you have the project structure as given below

```
secure-share/
├── send.sh
├── receive.sh
├── setup_keys.sh
├── transfer.log
├── README.md
├── alice/
│   └── notes.txt
├── bob/
│   ├── key.txt
│   └── notes.txt.age
```

---

# Key Setup

Generate keys for Bob (receiver):

```
age-keygen -o bob/key.txt
```

Extract Bob’s public key:

```
grep "public key:" bob/key.txt
```

Use this public key when sending files.

---

# How to Send a File (Alice)

```
./send.sh notes.txt <BOB_PUBLIC_KEY>
```

Example:

```
./send.sh notes.txt age1xxxxxxxxxxxxxxxxxxxx
```

This will:

1. Generate checksum
2. Encrypt the file
3. Store encrypted file in `bob/`
4. Log the operation

---

# How to Receive a File (Bob)

First, get checksum from Alice:

```
sha256sum alice/notes.txt
```

Then run:

```
./receive.sh notes.txt.age <CHECKSUM>
```

Example:

```
./receive.sh notes.txt.age 0c15e883dee85bb2f3540a47ec58f617a2547117f9096417ba5422268029f501
```

---

# Expected Output

```
Decrypting file...
Generating checksum...
Integrity check PASSED
```

---

# Logging

All transfers are recorded in `transfer.log`:

```
TIMESTAMP | SENDER | RECIPIENT | FILENAME | CHECKSUM | STATUS
```

Example:

```
2026-05-02T05:32:10+00:00 | alice | bob | notes.txt | sha256:abc123... | SUCCESS
```

Failure example:

```
2026-05-02T05:40:00+00:00 | alice | bob | wrongfile.txt | sha256:NA | FAILED (file not found)
```

---

# Error Handling

The system handles:

Missing files
Encryption failure
Decryption failure
Checksum mismatch

Clear error messages are shown and logged.

---

# Testing

# Successful transfer

Send valid file
Decrypt and verify → PASSED

# Failure case

Send non-existent file → FAILED (logged)
Use wrong checksum → verification fails

---

# Security Notes

Never share the private key (`bob/key.txt`)
Always verify checksum before trusting a file
Only encrypted files (`.age`) are transferred

---

# Conclusion

This system demonstrates a simple but effective secure file-sharing workflow using standard tools. It ensures confidentiality, integrity, and traceability of sensitive data.
