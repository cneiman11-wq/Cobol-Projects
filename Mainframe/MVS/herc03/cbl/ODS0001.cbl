       IDENTIFICATION DIVISION.
       PROGRAM-ID.    ODS0001.
      *****************************************************************
      * PROGRAM NAME:    ODS0001
      * ORIGINAL AUTHOR: DASTAGG
      * PORTED TO MVS 3.8J
      *****************************************************************

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT ACCT-REC
           ASSIGN TO DA-S-ACCTREC
           ORGANIZATION IS SEQUENTIAL.

           SELECT PRINT-LINE
           ASSIGN TO DA-S-PRTLINE
           ORGANIZATION IS SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.

       FD  ACCT-REC
           LABEL RECORDS ARE STANDARD
           RECORDING MODE IS F
           BLOCK CONTAINS 0 RECORDS.
       01  ACCT-FIELDS.
           05  ACCT-NO            PIC X(8).
           05  ACCT-LIMIT         PIC S9(7)V99 COMP-3.
           05  ACCT-BALANCE       PIC S9(7)V99 COMP-3.
           05  LAST-NAME          PIC X(20).
           05  FIRST-NAME         PIC X(15).
           05  CLIENT-ADDR.
               10  STREET-ADDR    PIC X(25).
               10  CITY-COUNTY    PIC X(20).
               10  USA-STATE      PIC X(15).
           05  RESERVED           PIC X(7).
           05  COMMENTS           PIC X(50).

       FD  PRINT-LINE
           LABEL RECORDS ARE STANDARD
           RECORDING MODE IS F
           BLOCK CONTAINS 0 RECORDS.
       01  FD-PRINT-REC.
           05  ACCT-NO-O      PIC X(8).
           05  ACCT-LIMIT-O   PIC $$,$$$,$$9.99.
           05  ACCT-BALANCE-O PIC $$,$$$,$$9.99.
           05  LAST-NAME-O    PIC X(20).
           05  FIRST-NAME-O   PIC X(15).
           05  COMMENTS-O     PIC X(50).

       WORKING-STORAGE SECTION.

       01  WS-FILE-STATUS.
           12 WS-EOF           PIC X(1) VALUE 'N'.
           12 WS-WRTEOF        PIC X(1) VALUE 'N'.

       PROCEDURE DIVISION.

       0000-MAINLINE.
           PERFORM 1000-BEGIN-JOB.
           PERFORM 2000-PROCESS.
           PERFORM 3000-END-JOB.
           STOP RUN.

       1000-BEGIN-JOB.
           OPEN INPUT  ACCT-REC.
           OPEN OUTPUT PRINT-LINE.
           PERFORM READ-ACCT-REC.

       2000-PROCESS.
           PERFORM 2010-PROCESS-RECORDS UNTIL WS-EOF = 'Y'.

       2010-PROCESS-RECORDS.
           PERFORM 2100-MOVE-FIELDS.
           PERFORM WRITE-RECORD.
           PERFORM READ-ACCT-REC.

       2100-MOVE-FIELDS.
           MOVE ACCT-NO      TO  ACCT-NO-O.
           MOVE ACCT-LIMIT   TO  ACCT-LIMIT-O.
           MOVE ACCT-BALANCE TO  ACCT-BALANCE-O.
           MOVE LAST-NAME    TO  LAST-NAME-O.
           MOVE FIRST-NAME   TO  FIRST-NAME-O.
           MOVE COMMENTS     TO  COMMENTS-O.

       3000-END-JOB.
           CLOSE ACCT-REC
                 PRINT-LINE.

       READ-ACCT-REC.
           READ ACCT-REC
              AT END MOVE 'Y' TO WS-EOF.

       WRITE-RECORD.
           WRITE FD-PRINT-REC.
