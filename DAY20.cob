
       IDENTIFICATION DIVISION.
       PROGRAM-ID. DAY20.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT MY-FILE ASSIGN TO "TRANSACTION.TXT"
               ORGANIZATION IS LINE SEQUENTIAL.

           SELECT REPORT-FILE ASSIGN TO "BANK_REPORT.TXT"
               ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.

       FD MY-FILE.
       01 FILE-RECORD PIC 9(6).

       FD REPORT-FILE.
       01 REPORT-RECORD PIC X(80).

       WORKING-STORAGE SECTION.
       01 ACCEPTED-COUNTER PIC 99 VALUE 0.
       01 REJECTED-COUNTER PIC 99 VALUE 0.

       01 STARTING-BALANCE PIC 9(6) VALUE 100000.
       01 REMAINING-BALANCE PIC 9(6).
       01 TRANSACTION-AMOUNT PIC 9(6).

       01 TOTAL-WITHDRAWALS PIC 9(7) VALUE 0.

       01 DISPLAY-REMAINING PIC $$$,$$9.99.
       01 DISPLAY-TOTAL PIC Z,ZZZ,ZZ9.

       PROCEDURE DIVISION.

           MOVE STARTING-BALANCE TO REMAINING-BALANCE

           OPEN INPUT MY-FILE

           PERFORM UNTIL 1 = 2
               READ MY-FILE
                   AT END
                       EXIT PERFORM
                   NOT AT END

                       MOVE FILE-RECORD TO TRANSACTION-AMOUNT

                       DISPLAY "TRANSACTION: "
                           TRANSACTION-AMOUNT

                       IF TRANSACTION-AMOUNT
                           <= REMAINING-BALANCE

                           SUBTRACT TRANSACTION-AMOUNT
                               FROM REMAINING-BALANCE

                           ADD TRANSACTION-AMOUNT
                               TO TOTAL-WITHDRAWALS

                           ADD 1 TO ACCEPTED-COUNTER

                           DISPLAY "STATUS: ACCEPTED"

                       ELSE

                           ADD 1 TO REJECTED-COUNTER

                           DISPLAY "STATUS: REJECTED"

                       END-IF

                       DISPLAY "REMAINING BALANCE: "
                           REMAINING-BALANCE

                       DISPLAY "----------------------"

               END-READ
           END-PERFORM

           CLOSE MY-FILE

           MOVE REMAINING-BALANCE TO DISPLAY-REMAINING
           MOVE TOTAL-WITHDRAWALS TO DISPLAY-TOTAL

           DISPLAY " "
           DISPLAY "===== BANK TRANSACTION REPORT ====="
           DISPLAY "TOTAL WITHDRAWALS: " DISPLAY-TOTAL
           DISPLAY "REMAINING BALANCE: " DISPLAY-REMAINING
           DISPLAY "ACCEPTED TRANSACTIONS: "
               ACCEPTED-COUNTER
           DISPLAY "REJECTED TRANSACTIONS: "
               REJECTED-COUNTER

           OPEN OUTPUT REPORT-FILE

           MOVE "===== BANK TRANSACTION REPORT ====="
               TO REPORT-RECORD
           WRITE REPORT-RECORD

           MOVE SPACES TO REPORT-RECORD
           STRING "TOTAL WITHDRAWALS: "
               DELIMITED BY SIZE
               DISPLAY-TOTAL
               DELIMITED BY SIZE
               INTO REPORT-RECORD
           END-STRING
           WRITE REPORT-RECORD

           MOVE SPACES TO REPORT-RECORD
           STRING "REMAINING BALANCE: "
               DELIMITED BY SIZE
               DISPLAY-REMAINING
               DELIMITED BY SIZE
               INTO REPORT-RECORD
           END-STRING
           WRITE REPORT-RECORD

           MOVE SPACES TO REPORT-RECORD
           STRING "ACCEPTED TRANSACTIONS: "
               DELIMITED BY SIZE
               ACCEPTED-COUNTER
               DELIMITED BY SIZE
               INTO REPORT-RECORD
           END-STRING
           WRITE REPORT-RECORD

           MOVE SPACES TO REPORT-RECORD
           STRING "REJECTED TRANSACTIONS: "
               DELIMITED BY SIZE
               REJECTED-COUNTER
               DELIMITED BY SIZE
               INTO REPORT-RECORD
           END-STRING
           WRITE REPORT-RECORD

           CLOSE REPORT-FILE

           DISPLAY " "
           DISPLAY "BANK REPORT SAVED SUCCESSFULLY!"

           STOP RUN.
