      * Copybook WSFST - File Status Tracking
      * Version: 2.0
      * Cross-platform: gnuCOBOL, z/OS, MVS
      *
      * Usage:
      *   01  WS-FILE-STATUS.
      *       COPY WSFST REPLACING ==:tag:== BY ==MyFile==.
      *
      * Provides standard file status fields and 88-level conditions
      * for consistent EOF and status checking across all programs.
      *
           12 WS-:tag:-Status            PIC X(2).
              88 WS-:tag:-EOF            VALUE "10".
              88 WS-:tag:-Good           VALUE "00".
              88 WS-:tag:-Okay           VALUES "00" "10".
