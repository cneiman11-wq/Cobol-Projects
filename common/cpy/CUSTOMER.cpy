      * Copybook CUSTOMER - Customer Record Layout
      * Version: 2.0
      * Cross-platform: gnuCOBOL, z/OS, MVS
      *
      * Usage:
      *   COPY CUSTOMER REPLACING ==:tag:== BY ==XX==.
      *
       01  :tag:-Customer-Record.
           12 :tag:-Cust-ID             PIC 9(4).
           12 :tag:-Cust-First-Name     PIC X(12).
           12 :tag:-Cust-Last-Name      PIC X(21).
           12 :tag:-Cust-Address        PIC X(29).
           12 :tag:-Cust-City           PIC X(25).
           12 :tag:-Cust-State          PIC X(20).
           12 :tag:-Cust-Postal-Code    PIC X(5).
           12 :tag:-Cust-CCard          PIC X(25).
           12 :tag:-Cust-Product        PIC X(11).
           12 :tag:-Cust-Price          PIC 9(3)V99.
