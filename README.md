# Banking Transaction Processing System – COBOL

## 📌 Project Overview

A file-based Banking Transaction Processing System developed using **COBOL (GnuCOBOL)**.

The program reads withdrawal transactions from an external text file, validates each transaction against the available account balance, processes successful withdrawals, rejects invalid transactions, and generates a final banking report.

This project was developed as the Day 20 mini-project of my COBOL learning journey.

## ⚙️ Features

- Reads transaction amounts from `TRANSACTION.TXT`.
- Validates withdrawals against the available balance.
- Accepts transactions when sufficient funds are available.
- Rejects transactions exceeding the remaining balance.
- Calculates total successful withdrawals.
- Maintains accepted and rejected transaction counters.
- Calculates the final account balance.
- Displays a transaction summary.
- Generates `BANK_REPORT.TXT` automatically.

## 🛠️ Technologies Used

- COBOL
- GnuCOBOL 3.x
- Visual Studio Code
- Text files for input and report generation

## 📂 Project Structure

```text
DAY20/
│
├── DAY20.cob
├── TRANSACTION.TXT
└── BANK_REPORT.TXT
```

**TRANSACTION.TXT** contains the withdrawal amounts, one transaction per line.

Example:

```text
10000
15000
25000
50000
200000
5000
```

## 💰 Initial Conditions

- Starting account balance: ₹1,00,000
- Number of transactions: 6

## 📊 Expected Transaction Results

| Transaction | Status | Remaining Balance |
|---:|---|---:|
| ₹10,000 | Accepted | ₹90,000 |
| ₹15,000 | Accepted | ₹75,000 |
| ₹25,000 | Accepted | ₹50,000 |
| ₹50,000 | Accepted | ₹0 |
| ₹2,00,000 | Rejected | ₹0 |
| ₹5,000 | Rejected | ₹0 |

## 📄 Final Banking Report

```text
===== BANK TRANSACTION REPORT =====
TOTAL WITHDRAWALS:   100,000
REMAINING BALANCE:      $0.00
ACCEPTED TRANSACTIONS: 04
REJECTED TRANSACTIONS: 02
```

The report is automatically saved in `BANK_REPORT.TXT`.

## 🧠 COBOL Concepts Applied

This project combines concepts learned throughout the first 20 days:

- File handling: `SELECT`, `FD`, `OPEN INPUT`, `READ`, `CLOSE`
- File writing: `OPEN OUTPUT`, `WRITE`
- File organization: `LINE SEQUENTIAL`
- Conditional statements: `IF`, `ELSE`, `END-IF`
- Looping: `PERFORM UNTIL`, `EXIT PERFORM`
- Arithmetic: `ADD`, `SUBTRACT`, `COMPUTE`
- Variables and numeric PIC clauses
- Numeric editing and formatted output
- Counters and accumulators
- Paragraphs and `PERFORM`
- String handling: `STRING`

## 🐛 Debugging Challenges and Issues Encountered

One of the biggest challenges during this project was an unexpected balance calculation issue.

### 1. Incorrect Remaining Balance

While processing transactions from the external file, the program displayed:

```text
TRANSACTION: 10000
BEFORE PROCESSING: 100000
ACCEPTED: 01
REMAINING BALANCE: 000000
```

The expected remaining balance was `090000`, but the program returned zero.

### 2. Debugging Process

To investigate the issue:

- Added diagnostic DISPLAY statements.
- Verified the starting balance.
- Checked the transaction amount before arithmetic operations.
- Tested `SUBTRACT` and `COMPUTE` separately.
- Created a separate transaction simulation to verify the business logic.
- Tested the project in JDoodle as an alternative compiler.
- Investigated the separation of the COBOL source file and transaction input file.

The hardcoded transaction simulation worked correctly, while the file-driven version initially continued producing unexpected results.

**Important lesson:** A program can have correct business logic but still behave unexpectedly because of file handling, input configuration, or execution environment issues. Debugging requires checking actual variable values instead of repeatedly changing the arithmetic logic.

## ▶️ How to Compile and Run

Make sure GnuCOBOL is installed and the three project files are in the same working directory.

Compile:

```bash
cobc -x DAY20.cob -o DAY20.exe
```

Execute:

```bash
.\DAY20.exe
```

The program reads `TRANSACTION.TXT` and generates `BANK_REPORT.TXT`.

## 🎯 Learning Outcome

This project brought together file reading, file writing, transaction validation, arithmetic operations, conditional logic, loops, counters, and report generation into one practical COBOL application.

It also provided hands-on debugging experience with file-based programs and highlighted the importance of verifying input data and intermediate calculations.

**Day 20 completed — Banking Transaction Processing System.**
