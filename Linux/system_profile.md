# System Profile

## Hardware and Software Specifications

| Component | Specification |
|---|---|
| CPU Model | Qualcomm Oryon |
| Architecture | ARM64 (aarch64) |
| Number of CPU Cores | 8 |
| Total RAM | 7.5 GiB |
| Used RAM | 583 MiB |
| Available RAM | 7.0 GiB |
| Primary Storage | 1 TB Virtual Disk |
| Storage Type | Virtual Disk (physical SSD/HDD type not exposed by WSL) |
| Operating System | Ubuntu 26.04.1 LTS |
| Kernel Version | 6.18.58.1-microsoft-standard-WSL2 |

## Binary Number Representation

### 1. Decimal to Binary Conversion (75)

Divide the decimal number by 2 and record each remainder.

| Division | Quotient | Remainder |
|---|---:|---:|
| 75 / 2 | 37 | 1 |
| 37 / 2 | 18 | 1 |
| 18 / 2 | 9 | 0 |
| 9 / 2 | 4 | 1 |
| 4 / 2 | 2 | 0 |
| 2 / 2 | 1 | 0 |
| 1 / 2 | 0 | 1 |

Reading the remainders from bottom to top:

**75 (Decimal) = 1001011 (Binary)**

### 2. Binary to Decimal Conversion (110101)

Using positional weights:

110101 = (1 x 2^5) + (1 x 2^4) + (0 x 2^3) + (1 x 2^2) + (0 x 2^1) + (1 x 2^0)

= 32 + 16 + 0 + 4 + 0 + 1

**110101 (Binary) = 53 (Decimal)**

### 3. Why Computers Use Binary

Computers use binary because their electronic circuits can reliably represent two states, ON (1) and OFF (0), making data processing and storage efficient.
