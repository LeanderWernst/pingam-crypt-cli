# AM Crypt CLI

Encrypts and decrypts PingAM (ForgeRock AM) password values using the configured **Password Encryption Key** (`am.encryption.pwd`).

## Requirements

* Java
* PingAM `WEB-INF/lib` JARs (either copied into a local `lib` directory or referenced directly)
* The correct Password Encryption Key

> Use the **same PingAM version** as the deployment that created the encrypted values to avoid compatibility issues.

## Usage

### Windows

Run:

```text
amcrypt.bat
```

or

```text
java -cp ".;<PATH_TO_WEB-INF_LIB>\*" AmCryptCli <encrypt|decrypt> "<PasswordEncryptionKey>" "<Value>"
```

### Linux / macOS

Run:


```bash
java -cp ".:<PATH_TO_WEB-INF_LIB>/*" AmCryptCli <encrypt|decrypt> "<PasswordEncryptionKey>" "<Value>"
```

Where:

* `encrypt` encrypts a plaintext value.
* `decrypt` decrypts an `AQIC...` value.
* `<PasswordEncryptionKey>` is `am.encryption.pwd`.
