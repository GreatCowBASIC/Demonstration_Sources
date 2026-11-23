'    Version 1.2 (2026-11-09)
'    FAT16 / FAT32 file system routines for the GCBASIC compiler
'    Copyright (C) 2014-2026 Hugh Considine and Evan R. Venn
'    Licence: LGPL 2.1 for everyone, or a commercial licence for products that do not want the LGPL's conditions.
'    Licensor: Evan R. Venn, on behalf of the GCBASIC project.
'    For commercial inquiries and licensing, email: license_management AT anobium.co.uk
'
'    This file is free software; you can redistribute it and/or modify it under the terms of the GNU Lesser General
'    Public License as published by the Free Software Foundation; either version 2.1 of the License, or (at your
'    option) any later version. It is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY;
'    without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU Lesser
'    General Public License for more details.
'
'    Files and folders on an SD card, through sd_card.h: change folder, make and remove
'    folders, list a folder, create, append to, read and delete files.
'
'    Volumes: FAT16 and FAT32, on a card with a partition table (first partition) or
'    without one ("superfloppy", as Windows formats small cards). 512-byte sectors only.
'    FAT12 is not supported. Names are 8.3 ("LOG.CSV", "TESTDIR"): long file names are
'    not created, but files and folders that have them can still be found by their 8.3
'    name, listed and deleted (their long-name entries are removed with them).
'
'    API                                        (each returns FAT_OK or a FAT_ERR_ code;
'                                                 FatError holds the last error)
'      FatInit()                   start the drive and read its file system (SDCInit, then FatMount):
'                                  the one call before using files, and again after a card is changed
'      FatMount                    read the boot sector; the current folder is the root
'      FatChDir(name)              change folder: a folder name, ".." or "\" (the root)
'      FatMkDir(name)              make a folder in the current folder
'      FatRmDir(name)              remove an empty folder
'      FatDelete(name)             delete a file
'      FatOpen(name)               open a file to append to it (created if new)
'      FatCreated()                1 when the last FatOpen made the file, 0 when it was
'                                  there already (function; 0 and FAT_ERR_NOT_OPEN when no
'                                  FatOpen has succeeded since FatMount or FatOpenRead)
'      FatAppendByte(b)            add a byte at the end of the open file (buffered)
'      FatCommit                   write the data, the FAT and the size to the card
'      FatOpenRead(name)           open a file to read it from the start
'      FatReadByte                 the next byte (function); FatEOF = 1 after the last
'      FatListFirst / FatListNext  list the current folder: return 1 for each entry, with
'                                  FatListName ("NAME.EXT"), FatListAttr, FatListSize, and
'                                  with #define FAT_LIST_STAMP, FatListStamp (Long: the later
'                                  of the created and written stamps, date * 65536 + time)
'      FatFileSize, FatType (16 / 32), FatDate / FatTime (the date and time written into
'      new and changed entries, FAT format; FatMount sets 2026-01-01 00:00, so set them
'      after FatMount)
'
'    Notes
'      One file is open at a time. Call FatCommit after each record written: only then
'      are the data, the FAT and the directory entry on the card consistent.
'      FatListFirst / FatListNext share the directory scan with the other calls: do not
'      call FatChDir, FatOpen and the like in the middle of a listing.
'      One 512-byte sector buffer is used for everything, as a write-back cache.
'      A new cluster for a file is taken from the first free cluster, marked end of chain
'      in every FAT copy and linked from the file's last cluster; it is not cleared. A new
'      cluster for a folder is cleared. A full folder grows by one cluster, except the
'      FAT16 root folder, which has a fixed size.
'      FAT32: before the first change, the FSInfo free-cluster count and next-free hint
'      are set to "unknown" (0xFFFFFFFF), so the PC counts them again instead of
'      trusting stale values.
'
'    Needs sd_card.h (SDCReadBlock / SDCWriteBlock), started with SDCInit first.

'Changes:
'   28/09/2026: First version, as sd_fat_append.h (append to a file in the root).
'   29/09/2026: Folders (change, make, remove, list), reading and deleting files.
'   29/09/2026: FatError is cleared at the start of each call; a "not found" left from an
'               earlier call made FatMkDir / FatOpen fail (FATT_GCB build 1, check 3).
'   29/09/2026: FatMount always sets FatDate / FatTime to the default: they were left as
'               RAM contents (DLOG_GCB build 4 wrote a date in 2101). Set them after FatMount.
'   30/09/2026: FatAppendByte / FatReadByte: no 32-bit multiply or divide per byte. Bytes per
'               cluster - 1 (FatClusMask) is worked out once in FatMount with shifts; the
'               byte within the cluster and within the sector are masks (And), the sector
'               within the cluster is 9 shifts right. The original lines are left, commented.
'   30/09/2026: FatGetNext / FatSetNext: the FAT entry's sector and offset from shifts and
'               byte moves (FatEntryPos); FatSetNext adds FatSize per FAT copy.
'               FatClusterSector: x sectors per cluster as FatClusShift shifts. FatMount
'               refuses a sectors-per-cluster value that is not a power of two.
'   30/09/2026: Dim FatBuf(511): 512 bytes, 0..511. FatBuf(512) was 513 bytes.
'   09/11/2026: The methods as ch376_sd.h has them, so one program runs on either: FatCreated() is a
'               Function (was a variable), still set by FatOpen; a tracking bit makes it 0, with
'               FAT_ERR_NOT_OPEN, until a FatOpen has succeeded. FatEOF, FatDirty and FatFsInfoDone are
'               Bits. A Function with no parameters is called with (), eg FatFlush(), to show it is a
'               Function. Nothing else changed: it needs sd_card.h version 1.1 (the SPI shims) or 1.0.
'   09/11/2026: Version 1.2. FatInit(): SDCInit, then FatMount, in one call - what every program did
'               itself. FAT_ERR_NO_DRIVE (13) when the drive does not start. The same in ch376_sd.h.

' ----- Results
#DEFINE FAT_OK             0
#DEFINE FAT_ERR_READ       1     ' SD card read failed
#DEFINE FAT_ERR_WRITE      2     ' SD card write failed
#DEFINE FAT_ERR_NO_FAT     3     ' no boot sector with a 55 AA signature, or not 512-byte sectors
#DEFINE FAT_ERR_FAT12      4     ' FAT12 volume (not supported)
#DEFINE FAT_ERR_DIR_FULL   5     ' the FAT16 root folder is full
#DEFINE FAT_ERR_DISK_FULL  6     ' no free cluster
#DEFINE FAT_ERR_NOT_FOUND  7     ' no such file or folder
#DEFINE FAT_ERR_IS_DIR     8     ' a folder where a file was expected
#DEFINE FAT_ERR_NOT_DIR    9     ' a file where a folder was expected
#DEFINE FAT_ERR_EXISTS     10    ' the name is already in use
#DEFINE FAT_ERR_NOT_EMPTY  11    ' the folder is not empty
#DEFINE FAT_ERR_NOT_OPEN   12    ' no file open (for appending / reading)
#DEFINE FAT_ERR_NO_DRIVE   13    ' FatInit: the drive did not start (SDCError has its code)

' ----- Directory entry attributes
#DEFINE FAT_ATTR_READ_ONLY 0x01
#DEFINE FAT_ATTR_HIDDEN    0x02
#DEFINE FAT_ATTR_SYSTEM    0x04
#DEFINE FAT_ATTR_VOLUME    0x08
#DEFINE FAT_ATTR_DIR       0x10
#DEFINE FAT_ATTR_ARCHIVE   0x20
#DEFINE FAT_ATTR_LFN       0x0F

' ----- Variables
' Dim FatBuf(512) As Byte                    ' (this is 513 bytes, 0..512)
Dim FatBuf(511) As Byte                      ' the sector buffer: 512 bytes, index 0..511
Dim FatBufSector As Long                     ' sector in the buffer (0xFFFFFFFF = none)
Dim FatError As Byte
Dim FatDirty As Bit                          ' 1 = FatBuf was changed and is not yet on the card
Dim FatFileMade, FatOpenDone As Bit          ' FatCreated(): FatOpen made the file / FatOpen succeeded
' volume
Dim FatType, FatSecPerClus, FatNumFats As Byte
Dim FatFsInfoDone As Bit
Dim FatPartStart, FatStart, FatSize, FatRootStart, FatRootClus, FatDataStart, FatClusters As Long
Dim FatFsInfoSector As Long
Dim FatClusMask As Long                      ' bytes per cluster - 1 (set by FatMount)
Dim FatClusShift As Byte                     ' log2(sectors per cluster) (set by FatMount)
Dim FatEntSecOff As Long                     ' FatEntryPos: sector within the FAT
Dim FatEntIdx As Word                        ' FatEntryPos: byte offset in that sector
Dim FatRootSecs As Word
Dim FatFreeHint As Long
Dim FatDate, FatTime As Word
' current folder (FAT16 root = 0)
Dim FatDirCluster As Long
' the 8.3 name being looked for, in directory form (11 characters, index 1..11)
Dim FatName(11) As Byte
' directory scan cursor
Dim FatCurDirCluster, FatCurCluster, FatCurSector, FatCurPrevSector As Long
Dim FatCurSecIdx, FatCurOffset As Word
Dim FatCurSecInClus, FatCurEntry As Byte
' the entry found by FatFind, and the first free entry seen
Dim FatEntSector, FatEntPrevSector, FatEntCluster, FatEntSize As Long
Dim FatEntOffset As Word
Dim FatEntAttr As Byte
Dim FatFreeSector As Long
Dim FatFreeOffset As Word
' the open file
Dim FatFileOpen As Byte                      ' 0 none, 1 append, 2 read
Dim FatFileDirSector As Long
Dim FatFileDirOffset As Word
Dim FatFileCluster, FatFileLast, FatFileSize, FatFilePos, FatReadCluster As Long
Dim FatEOF As Bit
' listing
Dim FatListName As String * 12
Dim FatListAttr As Byte
Dim FatListSize As Long
#ifdef FAT_LIST_STAMP
  Dim FatListStamp As Long                   ' #define FAT_LIST_STAMP: the entry's time stamp (FatListNext)
#endif

' =============================================================== Sector buffer
'''Load a sector into FatBuf (writing the buffered one back first if it was changed)
Function FatRead(In FatReadSec As Long) As Byte
  FatRead = FAT_OK
  If FatReadSec = FatBufSector Then Exit Function
  If FatDirty = 1 Then
    If SDCWriteBlock(FatBufSector, FatBuf) <> SDC_OK Then
      FatError = FAT_ERR_WRITE
      FatRead = FatError
      Exit Function
    End If
    FatDirty = 0
  End If
  If SDCReadBlock(FatReadSec, FatBuf) <> SDC_OK Then
    FatBufSector = 0xFFFFFFFF
    FatError = FAT_ERR_READ
    FatRead = FatError
    Exit Function
  End If
  FatBufSector = FatReadSec
End Function

'''Write the buffered sector back if it was changed
Function FatFlush As Byte
  FatFlush = FAT_OK
  If FatDirty = 0 Then Exit Function
  If SDCWriteBlock(FatBufSector, FatBuf) <> SDC_OK Then
    FatError = FAT_ERR_WRITE
    FatFlush = FatError
    Exit Function
  End If
  FatDirty = 0
End Function

' Little-endian values in FatBuf. The low byte is assigned first: assigning a byte to the
' whole Word / Long clears its upper bytes.
Function FatGet16(In FG16Off As Word) As Word
  FatGet16 = FatBuf(FG16Off)
  FatGet16_H = FatBuf(FG16Off + 1)
End Function

Function FatGet32(In FG32Off As Word) As Long
  FatGet32 = FatBuf(FG32Off)
  FatGet32_H = FatBuf(FG32Off + 1)
  FatGet32_U = FatBuf(FG32Off + 2)
  FatGet32_E = FatBuf(FG32Off + 3)
End Function

Sub FatPut16(In FP16Off As Word, In FP16Val As Word)
  FatBuf(FP16Off) = FP16Val
  FatBuf(FP16Off + 1) = FP16Val_H
End Sub

Sub FatPut32(In FP32Off As Word, In FP32Val As Long)
  FatBuf(FP32Off) = FP32Val
  FatBuf(FP32Off + 1) = FP32Val_H
  FatBuf(FP32Off + 2) = FP32Val_U
  FatBuf(FP32Off + 3) = FP32Val_E
End Sub

' =============================================================== Mount
'''Read the partition table (if any) and the boot sector; the current folder is the root
Function FatMount As Byte
  Dim FMRsvd, FMRootEnt As Word
  Dim FMTotal, FMData As Long
  Dim FMByte As Byte

  FatBufSector = 0xFFFFFFFF
  FatDirty = 0
  FatError = FAT_OK
  FatFileOpen = 0
  FatOpenDone = 0                    ' FatCreated() is not valid until the next FatOpen
  FatFsInfoDone = 0
  ' 2026-01-01 00:00 until the program sets them (after FatMount). RAM is not cleared at
  ' start-up (StartupMethodsDisabled), so no "if not set yet" test is possible.
  FatDate = 0x5C21
  FatTime = 0
  FatMount = FatRead(0)
  If FatMount <> FAT_OK Then Exit Function
  If FatBuf(510) <> 0x55 Or FatBuf(511) <> 0xAA Then
    FatError = FAT_ERR_NO_FAT
    FatMount = FatError
    Exit Function
  End If

  ' Sector 0 is a boot sector itself ("superfloppy") when it starts with a jump
  ' instruction and says 512 bytes per sector; otherwise it is a partition table and the
  ' first partition's start is at offset 0x1C6.
  FatPartStart = 0
  FMByte = FatBuf(0)
  If (FMByte <> 0xEB And FMByte <> 0xE9) Or FatGet16(11) <> 512 Then
    FatPartStart = FatGet32(0x1C6)
    FatMount = FatRead(FatPartStart)
    If FatMount <> FAT_OK Then Exit Function
    If FatBuf(510) <> 0x55 Or FatBuf(511) <> 0xAA Or FatGet16(11) <> 512 Then
      FatError = FAT_ERR_NO_FAT
      FatMount = FatError
      Exit Function
    End If
  End If

  ' BIOS parameter block
  FatSecPerClus = FatBuf(13)
  FMRsvd = FatGet16(14)
  FatNumFats = FatBuf(16)
  FMRootEnt = FatGet16(17)
  FMTotal = FatGet16(19)
  If FMTotal = 0 Then FMTotal = FatGet32(32)
  FatSize = FatGet16(22)
  If FatSize = 0 Then FatSize = FatGet32(36)
  FatRootClus = FatGet32(44)                 ' FAT32 only
  FatFsInfoSector = FatPartStart + FatGet16(48)   ' FAT32 only

  FatRootSecs = (FMRootEnt * 32 + 511) / 512
  FatStart = FatPartStart + FMRsvd
  FatRootStart = FatStart + FatNumFats * FatSize
  FatDataStart = FatRootStart + FatRootSecs
  FMData = FMTotal - (FMRsvd + FatNumFats * FatSize + FatRootSecs)
  FatClusters = FMData / FatSecPerClus

  ' Bytes per cluster - 1, for "position And FatClusMask" (the byte within a cluster).
  ' Sectors per cluster is a power of two (1..128), so bytes per cluster is too. Worked out
  ' once here with shifts: x 512 is 9 shifts left.
  FatClusMask = FatSecPerClus
  Repeat 9
    Set C Off
    Rotate FatClusMask Left
  End Repeat
  FatClusMask = FatClusMask - 1

  ' Sectors per cluster must be a power of two (1..128), as the shift and mask forms rely
  ' on it. FatClusShift = log2(sectors per cluster), for FatClusterSector.
  FMByte = FatSecPerClus
  If FMByte = 0 Or (FMByte And (FMByte - 1)) <> 0 Then
    FatError = FAT_ERR_NO_FAT
    FatMount = FatError
    Exit Function
  End If
  FatClusShift = 0
  Do While FMByte > 1
    Set C Off
    Rotate FMByte Right
    FatClusShift++
  Loop

  ' FAT type from the cluster count (as the FAT specification)
  If FatClusters < 4085 Then
    FatError = FAT_ERR_FAT12
    FatMount = FatError
    Exit Function
  End If
  If FatClusters < 65525 Then
    FatType = 16
    FatDirCluster = 0
  Else
    FatType = 32
    FatDirCluster = FatRootClus
  End If
  FatFreeHint = 2
  FatMount = FAT_OK
End Function

'''Start the drive and read its file system: SDCInit(), then FatMount(). Returns FAT_OK, or
'''FAT_ERR_NO_DRIVE when the drive did not start (no card, or it did not answer: SDCError has the
'''drive's code), or FatMount's error. The one call a program needs before using files; call it again
'''after a failed write or read, e.g. when a card has been pulled out and put back: SDCInit starts the
'''drive from the beginning. Afterwards SDCCardType, SDCBlocks and FatType describe the drive.
Function FatInit As Byte
  FatError = FAT_OK
  If SDCInit() <> SDC_OK Then
    FatError = FAT_ERR_NO_DRIVE
    FatInit = FatError
    Exit Function
  End If
  FatInit = FatMount()
End Function

' =============================================================== FAT entries
'''The FAT entry for a cluster (the next cluster, 0 = free, or end of chain)
Function FatGetNext(In FGNClus As Long) As Long
  ' Dim FGNOff As Long
  FatGetNext = 0xFFFFFFFF
  FatEntryPos(FGNClus)
  If FatType = 16 Then
    ' FGNOff = FGNClus * 2
    ' If FatRead(FatStart + FGNOff / 512) <> FAT_OK Then Exit Function
    ' FatGetNext = FatGet16(FGNOff % 512)
    If FatRead(FatStart + FatEntSecOff) <> FAT_OK Then Exit Function
    FatGetNext = FatGet16(FatEntIdx)
  Else
    ' FGNOff = FGNClus * 4
    ' If FatRead(FatStart + FGNOff / 512) <> FAT_OK Then Exit Function
    ' FatGetNext = FatGet32(FGNOff % 512) And 0x0FFFFFFF
    If FatRead(FatStart + FatEntSecOff) <> FAT_OK Then Exit Function
    FatGetNext = FatGet32(FatEntIdx) And 0x0FFFFFFF
  End If
End Function

'''Where a cluster's FAT entry is: FatEntSecOff = its sector within the FAT, FatEntIdx =
'''its byte offset in that sector. Shifts and byte moves only (no 32-bit multiply/divide).
'''@hide
Sub FatEntryPos(In FEPClus As Long)
  If FatType = 16 Then
    ' 256 two-byte entries per sector: sector = cluster / 256 (the upper three bytes),
    ' offset = low byte x 2. The low byte is assigned first: assigning a byte to the whole
    ' Long clears its upper bytes.
    FatEntSecOff = FEPClus_H
    FatEntSecOff_H = FEPClus_U
    FatEntSecOff_U = FEPClus_E
    FatEntIdx = FEPClus And 255                ' the low byte: FatEntIdx_H = 0
    Set C Off
    Rotate FatEntIdx Left                      ' x 2
  Else
    ' 128 four-byte entries per sector: sector = cluster / 128 (7 shifts right),
    ' offset = (cluster And 127) x 4 (2 shifts left)
    FatEntSecOff = FEPClus
    Repeat 7
      Set C Off
      Rotate FatEntSecOff Right
    End Repeat
    FatEntIdx = FEPClus And 127
    Repeat 2
      Set C Off
      Rotate FatEntIdx Left
    End Repeat
  End If
End Sub

'''FAT32: set the FSInfo free count and next-free hint to "unknown", once, before the
'''first FAT change (the PC then counts them again)
Sub FatFsInfoUnknown
  If FatType <> 32 Or FatFsInfoDone = 1 Then Exit Sub
  FatFsInfoDone = 1
  If FatRead(FatFsInfoSector) <> FAT_OK Then Exit Sub
  ' signatures "RRaA" at 0 and "rrAa" at 484
  If FatGet32(0) <> 0x41615252 Or FatGet32(484) <> 0x61417272 Then Exit Sub
  FatPut32(488, 0xFFFFFFFF)
  FatPut32(492, 0xFFFFFFFF)
  FatDirty = 1
End Sub

'''Set a cluster's FAT entry in every FAT copy (FAT32 keeps the entry's top 4 bits)
Sub FatSetNext(In FSNClus As Long, In FSNValue As Long)
  ' Dim FSNOff, FSNOld As Long
  Dim FSNOld, FSNSector As Long
  Dim FSNCopy As Byte
  Dim FSNIndex As Word
  FatFsInfoUnknown
  ' If FatType = 16 Then
  '   FSNOff = FSNClus * 2
  ' Else
  '   FSNOff = FSNClus * 4
  ' End If
  ' FSNIndex = FSNOff % 512
  FatEntryPos(FSNClus)
  FSNIndex = FatEntIdx
  FSNSector = FatStart + FatEntSecOff          ' in the first FAT; + FatSize for each copy
  For FSNCopy = 1 To FatNumFats
    ' If FatRead(FatStart + (FSNCopy - 1) * FatSize + FSNOff / 512) <> FAT_OK Then Exit Sub
    If FatRead(FSNSector) <> FAT_OK Then Exit Sub
    FSNSector = FSNSector + FatSize
    If FatType = 16 Then
      FatPut16(FSNIndex, FSNValue)
    Else
      FSNOld = FatGet32(FSNIndex) And 0xF0000000
      FatPut32(FSNIndex, FSNOld Or (FSNValue And 0x0FFFFFFF))
    End If
    FatDirty = 1
  Next
End Sub

'''1 if a FAT entry value marks the end of a chain
Function FatIsEnd(In FIEValue As Long) As Byte
  FatIsEnd = 0
  If FatType = 16 Then
    If FIEValue >= 0xFFF8 Then FatIsEnd = 1
  Else
    If FIEValue >= 0x0FFFFFF8 Then FatIsEnd = 1
  End If
End Function

'''First sector of a cluster
Function FatClusterSector(In FCSClus As Long) As Long
  ' FatClusterSector = FatDataStart + (FCSClus - 2) * FatSecPerClus
  ' x sectors per cluster = FatClusShift shifts left (a power of two, checked in FatMount)
  Dim FCSOff As Long
  FCSOff = FCSClus - 2
  If FatClusShift > 0 Then
    Repeat FatClusShift
      Set C Off
      Rotate FCSOff Left
    End Repeat
  End If
  FatClusterSector = FatDataStart + FCSOff
End Function

'''Find a free cluster, mark it end of chain, clear it if ClearIt = 1 (folders), return it
'''(0 = disk full)
Function FatAllocate(In ClearIt) As Long
  Dim FAClus, FAValue, FASector As Long
  Dim FASecNo As Byte
  Dim FAIndex As Word
  FatAllocate = 0
  For FAClus = FatFreeHint To FatClusters + 1
    FAValue = FatGetNext(FAClus)
    If FatError <> FAT_OK Then Exit Function
    If FAValue = 0 Then
      If FatType = 16 Then
        FatSetNext(FAClus, 0xFFFF)
      Else
        FatSetNext(FAClus, 0x0FFFFFFF)
      End If
      FatFreeHint = FAClus + 1
      If ClearIt = 1 Then
        If FatFlush() <> FAT_OK Then Exit Function
        FASector = FatClusterSector(FAClus)
        For FASecNo = 1 To FatSecPerClus
          For FAIndex = 0 To 511
            FatBuf(FAIndex) = 0
          Next
          FatBufSector = FASector
          FatDirty = 1
          If FatFlush() <> FAT_OK Then Exit Function
          FASector = FASector + 1
        Next
      End If
      FatAllocate = FAClus
      Exit Function
    End If
  Next
  FatError = FAT_ERR_DISK_FULL
End Function

'''Free a cluster chain (every FAT copy)
Sub FatFreeChain(In FFCClus As Long)
  Dim FFCNext, FFCGuard As Long
  FFCGuard = 0
  Do While FFCClus >= 2 And FatIsEnd(FFCClus) = 0
    FFCNext = FatGetNext(FFCClus)
    If FatError <> FAT_OK Then Exit Sub
    FatSetNext(FFCClus, 0)
    If FFCClus < FatFreeHint Then FatFreeHint = FFCClus
    FFCClus = FFCNext
    FFCGuard = FFCGuard + 1
    If FFCGuard > FatClusters Then Exit Sub  ' a looped chain on a damaged card
  Loop
End Sub

' =============================================================== Names and directory scan
'''A name such as "log.csv", "TESTDIR", "." or ".." into FatName (directory form)
Sub FatMakeName(In FMNName As String)
  Dim FMNPos, FMNChar, FMNTo, FMNLimit, FMNLen As Byte
  For FMNPos = 1 To 11
    FatName(FMNPos) = 32
  Next
  FMNLen = FMNName(0)
  If FMNLen = 0 Then Exit Sub
  ' "." and ".." are stored as they are
  If FMNName(1) = 46 Then
    If FMNLen > 2 Then FMNLen = 2
    For FMNPos = 1 To FMNLen
      FatName(FMNPos) = 46
    Next
    Exit Sub
  End If
  ' the name into 1..8, the extension into 9..11, upper case; extra characters are dropped
  FMNTo = 1
  FMNLimit = 8
  For FMNPos = 1 To FMNLen
    FMNChar = FMNName(FMNPos)
    If FMNChar = 46 Then
      FMNTo = 9
      FMNLimit = 11
    Else
      If FMNChar >= 97 And FMNChar <= 122 Then FMNChar = FMNChar - 32
      If FMNTo <= FMNLimit Then
        FatName(FMNTo) = FMNChar
        FMNTo++
      End If
    End If
  Next
End Sub

'''Start a scan of a folder (FAT16 root = 0)
Sub FatCurBegin(In CBDir As Long)
  FatCurDirCluster = CBDir
  FatCurCluster = CBDir
  FatCurSecInClus = 0
  FatCurSecIdx = 0
  FatCurEntry = 255
  FatCurPrevSector = 0
  If CBDir = 0 Then
    FatCurSector = FatRootStart
  Else
    FatCurSector = FatClusterSector(CBDir)
  End If
End Sub

'''The next directory entry: 1, with the sector in FatBuf and the entry at FatCurOffset;
'''0 at the end of the folder (FatCurCluster is then its last cluster)
Function FatCurNext As Byte
  Dim CNNext As Long
  FatCurNext = 0
  If FatCurEntry = 255 Then
    FatCurEntry = 0
  Else
    FatCurEntry++
  End If
  If FatCurEntry = 16 Then
    FatCurEntry = 0
    FatCurPrevSector = FatCurSector
    If FatCurDirCluster = 0 Then
      FatCurSecIdx++
      If FatCurSecIdx >= FatRootSecs Then Exit Function
      FatCurSector = FatRootStart + FatCurSecIdx
    Else
      FatCurSecInClus++
      If FatCurSecInClus = FatSecPerClus Then
        CNNext = FatGetNext(FatCurCluster)
        If FatError <> FAT_OK Then Exit Function
        If FatIsEnd(CNNext) = 1 Or CNNext < 2 Then Exit Function
        FatCurCluster = CNNext
        FatCurSecInClus = 0
      End If
      FatCurSector = FatClusterSector(FatCurCluster) + FatCurSecInClus
    End If
  End If
  If FatRead(FatCurSector) <> FAT_OK Then Exit Function
  FatCurOffset = FatCurEntry * 32
  FatCurNext = 1
End Function

'''The first cluster in the entry at an offset of FatBuf (FAT32: high word at 20)
Function FatEntryCluster(In ECOff As Word) As Long
  FatEntryCluster = FatGet16(ECOff + 26)
  If FatType = 32 Then
    FatEntryCluster_U = FatBuf(ECOff + 20)
    FatEntryCluster_E = FatBuf(ECOff + 21)
  End If
End Function

'''Look for a name in the current folder: 1 if found (FatEnt... describe it). Also notes
'''the first free entry (FatFreeSector / FatFreeOffset, 0 if none).
Function FatFind(In FFName As String) As Byte
  Dim FFFirst, FFAttr, FFChar, FFMatch As Byte
  FatFind = 0
  FatError = FAT_OK                          ' each call starts clean: an earlier error is not carried over
  FatMakeName(FFName)
  FatFreeSector = 0
  FatCurBegin(FatDirCluster)
  Do While FatCurNext() = 1
    FFFirst = FatBuf(FatCurOffset)
    If FFFirst = 0 Then
      ' this and every later entry are free
      If FatFreeSector = 0 Then
        FatFreeSector = FatCurSector
        FatFreeOffset = FatCurOffset
      End If
      Exit Function
    End If
    If FFFirst = 0xE5 Then
      If FatFreeSector = 0 Then
        FatFreeSector = FatCurSector
        FatFreeOffset = FatCurOffset
      End If
    Else
      FFAttr = FatBuf(FatCurOffset + 11)
      If FFAttr <> FAT_ATTR_LFN And (FFAttr And FAT_ATTR_VOLUME) = 0 Then
        FFMatch = 1
        For FFChar = 1 To 11
          If FatBuf(FatCurOffset + FFChar - 1) <> FatName(FFChar) Then FFMatch = 0
        Next
        If FFMatch = 1 Then
          FatEntSector = FatCurSector
          FatEntPrevSector = FatCurPrevSector
          FatEntOffset = FatCurOffset
          FatEntAttr = FFAttr
          FatEntCluster = FatEntryCluster(FatCurOffset)
          FatEntSize = FatGet32(FatCurOffset + 28)
          FatFind = 1
          Exit Function
        End If
      End If
    End If
  Loop
End Function

'''Write a new entry (FatName, attributes, first cluster, size) into the free entry found
'''by FatFind; a full folder first grows by one cleared cluster (not the FAT16 root)
Function FatNewEntry(In NEAttr, In NECluster As Long, In NESize As Long) As Byte
  Dim NEOff As Word
  Dim NEChar As Byte
  Dim NENew As Long
  FatNewEntry = FAT_OK
  If FatFreeSector = 0 Then
    If FatDirCluster = 0 Then
      FatError = FAT_ERR_DIR_FULL
      FatNewEntry = FatError
      Exit Function
    End If
    NENew = FatAllocate(1)
    If NENew = 0 Then
      FatNewEntry = FatError
      Exit Function
    End If
    FatSetNext(FatCurCluster, NENew)         ' FatCurCluster: the folder's last cluster
    FatFreeSector = FatClusterSector(NENew)
    FatFreeOffset = 0
  End If
  If FatRead(FatFreeSector) <> FAT_OK Then
    FatNewEntry = FatError
    Exit Function
  End If
  NEOff = FatFreeOffset
  For NEChar = 0 To 31
    FatBuf(NEOff + NEChar) = 0
  Next
  For NEChar = 1 To 11
    FatBuf(NEOff + NEChar - 1) = FatName(NEChar)
  Next
  FatBuf(NEOff + 11) = NEAttr
  FatPut16(NEOff + 14, FatTime)              ' created
  FatPut16(NEOff + 16, FatDate)
  FatPut16(NEOff + 18, FatDate)              ' last access
  FatPut16(NEOff + 22, FatTime)              ' last write
  FatPut16(NEOff + 24, FatDate)
  FatPut16(NEOff + 26, NECluster)
  If FatType = 32 Then
    FatBuf(NEOff + 20) = NECluster_U
    FatBuf(NEOff + 21) = NECluster_E
  End If
  FatPut32(NEOff + 28, NESize)
  FatDirty = 1
  FatEntSector = FatFreeSector
  FatEntOffset = NEOff
  FatNewEntry = FatFlush()
End Function

'''Mark the entry found by FatFind as deleted, with its long-name entries before it
Sub FatMarkDeleted
  Dim MDSector As Long
  Dim MDOff As Word
  Dim MDPrevUsed As Byte
  If FatRead(FatEntSector) <> FAT_OK Then Exit Sub
  FatBuf(FatEntOffset) = 0xE5
  FatDirty = 1
  ' long-name entries come directly before the entry, possibly in the previous sector
  MDSector = FatEntSector
  MDOff = FatEntOffset
  MDPrevUsed = 0
  Do
    If MDOff = 0 Then
      If MDPrevUsed = 1 Or FatEntPrevSector = 0 Then Exit Do
      MDPrevUsed = 1
      MDSector = FatEntPrevSector
      If FatRead(MDSector) <> FAT_OK Then Exit Sub
      MDOff = 512
    End If
    MDOff = MDOff - 32
    If FatBuf(MDOff + 11) <> FAT_ATTR_LFN Or FatBuf(MDOff) = 0xE5 Then Exit Do
    FatBuf(MDOff) = 0xE5
    FatDirty = 1
  Loop
  FatError = FatFlush()
End Sub

' =============================================================== Folders
'''Change the current folder: a folder name, ".." or "\" / "/" (the root)
Function FatChDir(In CDName As String) As Byte
  Dim CDFirst As Byte
  FatChDir = FAT_OK
  CDFirst = CDName(1)
  If CDName(0) = 1 And (CDFirst = 92 Or CDFirst = 47) Then   ' "\" or "/"
    If FatType = 16 Then
      FatDirCluster = 0
    Else
      FatDirCluster = FatRootClus
    End If
    Exit Function
  End If
  If FatFind(CDName) = 0 Then
    If FatError = FAT_OK Then FatError = FAT_ERR_NOT_FOUND
    FatChDir = FatError
    Exit Function
  End If
  If (FatEntAttr And FAT_ATTR_DIR) = 0 Then
    FatError = FAT_ERR_NOT_DIR
    FatChDir = FatError
    Exit Function
  End If
  FatDirCluster = FatEntCluster
  ' ".." of a folder in the root holds 0
  If FatDirCluster = 0 And FatType = 32 Then FatDirCluster = FatRootClus
End Function

'''Make a folder in the current folder, with its "." and ".." entries
Function FatMkDir(In MDName As String) As Byte
  Dim MDNew, MDParent, MDSector As Long
  Dim MDChar As Byte
  If FatFind(MDName) = 1 Then
    FatError = FAT_ERR_EXISTS
    FatMkDir = FatError
    Exit Function
  End If
  If FatError <> FAT_OK Then
    FatMkDir = FatError
    Exit Function
  End If
  MDNew = FatAllocate(1)
  If MDNew = 0 Then
    FatMkDir = FatError
    Exit Function
  End If
  ' "." (this folder) and ".." (the parent; 0 when the parent is the root)
  MDParent = FatDirCluster
  If MDParent = FatRootClus And FatType = 32 Then MDParent = 0
  MDSector = FatClusterSector(MDNew)
  If FatRead(MDSector) <> FAT_OK Then
    FatMkDir = FatError
    Exit Function
  End If
  For MDChar = 0 To 10
    FatBuf(MDChar) = 32
    FatBuf(32 + MDChar) = 32
  Next
  FatBuf(0) = 46
  FatBuf(32) = 46
  FatBuf(33) = 46
  FatBuf(11) = FAT_ATTR_DIR
  FatBuf(43) = FAT_ATTR_DIR
  FatPut16(22, FatTime)
  FatPut16(24, FatDate)
  FatPut16(54, FatTime)
  FatPut16(56, FatDate)
  FatPut16(26, MDNew)
  FatPut16(58, MDParent)
  If FatType = 32 Then
    FatBuf(20) = MDNew_U
    FatBuf(21) = MDNew_E
    FatBuf(52) = MDParent_U
    FatBuf(53) = MDParent_E
  End If
  FatDirty = 1
  If FatFlush() <> FAT_OK Then
    FatMkDir = FatError
    Exit Function
  End If
  ' the folder's entry in the current folder (FatName still holds its name)
  FatMkDir = FatNewEntry(FAT_ATTR_DIR, MDNew, 0)
End Function

'''Remove an empty folder
Function FatRmDir(In RDName As String) As Byte
  Dim RDFirst, RDAttr As Byte
  Dim RDEntSector, RDEntPrev, RDCluster As Long
  Dim RDEntOffset As Word
  If FatFind(RDName) = 0 Then
    If FatError = FAT_OK Then FatError = FAT_ERR_NOT_FOUND
    FatRmDir = FatError
    Exit Function
  End If
  If (FatEntAttr And FAT_ATTR_DIR) = 0 Or FatName(1) = 46 Then
    FatError = FAT_ERR_NOT_DIR
    FatRmDir = FatError
    Exit Function
  End If
  RDEntSector = FatEntSector
  RDEntOffset = FatEntOffset
  RDEntPrev = FatEntPrevSector
  RDCluster = FatEntCluster
  ' empty = nothing but ".", ".." and deleted entries
  FatCurBegin(RDCluster)
  Do While FatCurNext() = 1
    RDFirst = FatBuf(FatCurOffset)
    If RDFirst = 0 Then Exit Do
    RDAttr = FatBuf(FatCurOffset + 11)
    If RDFirst <> 0xE5 And RDFirst <> 46 And RDAttr <> FAT_ATTR_LFN Then
      FatError = FAT_ERR_NOT_EMPTY
      FatRmDir = FatError
      Exit Function
    End If
  Loop
  FatFreeChain(RDCluster)
  FatEntSector = RDEntSector
  FatEntOffset = RDEntOffset
  FatEntPrevSector = RDEntPrev
  FatMarkDeleted
  FatRmDir = FatError
End Function

' =============================================================== Files
'''Delete a file in the current folder
Function FatDelete(In DFName As String) As Byte
  If FatFind(DFName) = 0 Then
    If FatError = FAT_OK Then FatError = FAT_ERR_NOT_FOUND
    FatDelete = FatError
    Exit Function
  End If
  If (FatEntAttr And FAT_ATTR_DIR) <> 0 Then
    FatError = FAT_ERR_IS_DIR
    FatDelete = FatError
    Exit Function
  End If
  ' deleting the open file closes it
  If FatFileOpen <> 0 And FatFileDirSector = FatEntSector And FatFileDirOffset = FatEntOffset Then FatFileOpen = 0
  If FatEntCluster >= 2 Then FatFreeChain(FatEntCluster)
  FatMarkDeleted
  FatDelete = FatError
End Function

'''Open a file in the current folder to append to it; a new, empty file is created if
'''there is none (FatCreated = 1)
Function FatOpen(In FOName As String) As Byte
  Dim FONext As Long
  FatFileMade = 0
  FatOpenDone = 0
  FatFileOpen = 0
  If FatFind(FOName) = 1 Then
    If (FatEntAttr And FAT_ATTR_DIR) <> 0 Then
      FatError = FAT_ERR_IS_DIR
      FatOpen = FatError
      Exit Function
    End If
    FatFileCluster = FatEntCluster
    FatFileSize = FatEntSize
    ' the last cluster of the chain, where appending continues
    FatFileLast = FatFileCluster
    If FatFileCluster >= 2 Then
      Do
        FONext = FatGetNext(FatFileLast)
        If FatIsEnd(FONext) = 1 Or FONext < 2 Or FatError <> FAT_OK Then Exit Do
        FatFileLast = FONext
      Loop
    End If
  Else
    If FatError <> FAT_OK Then
      FatOpen = FatError
      Exit Function
    End If
    If FatNewEntry(FAT_ATTR_ARCHIVE, 0, 0) <> FAT_OK Then
      FatOpen = FatError
      Exit Function
    End If
    FatFileCluster = 0
    FatFileLast = 0
    FatFileSize = 0
    FatFileMade = 1
  End If
  FatFileDirSector = FatEntSector
  FatFileDirOffset = FatEntOffset
  FatFilePos = FatFileSize
  FatFileOpen = 1
  FatOpenDone = 1
  FatOpen = FAT_OK
End Function

'''1 when the last FatOpen made the file, 0 when it opened one already there. 0, with FatError
'''FAT_ERR_NOT_OPEN, when no FatOpen has succeeded since FatMount or FatOpenRead.
Function FatCreated As Byte
  FatCreated = 0
  If FatOpenDone = 0 Then
    FatError = FAT_ERR_NOT_OPEN
    Exit Function
  End If
  If FatFileMade = 1 Then FatCreated = 1
End Function

'''Add one byte at the end of the open file (buffered; FatCommit finishes a record)
Sub FatAppendByte(In FABValue)
  ' Dim FABClusBytes, FABInClus, FABNew, FABSector As Long
  Dim FABInClus, FABNew, FABSector, FABSecInClus As Long
  Dim FABIndex As Word

  If FatError <> FAT_OK Then Exit Sub
  If FatFileOpen <> 1 Then
    FatError = FAT_ERR_NOT_OPEN
    Exit Sub
  End If
  ' FABClusBytes = FatSecPerClus * 512
  ' FABInClus = FatFilePos % FABClusBytes
  ' the byte within the cluster: FatFilePos mod bytes per cluster, as a mask (a power of two)
  FABInClus = FatFilePos And FatClusMask

  ' a new cluster at the start of the file and at every cluster boundary
  If FatFileCluster = 0 Or (FABInClus = 0 And FatFilePos > 0) Then
    FABNew = FatAllocate(0)
    If FABNew = 0 Then Exit Sub
    If FatFileCluster = 0 Then
      FatFileCluster = FABNew
    Else
      FatSetNext(FatFileLast, FABNew)
    End If
    FatFileLast = FABNew
  End If

  ' FABSector = FatClusterSector(FatFileLast) + FABInClus / 512
  ' FABIndex = FatFilePos % 512
  ' the sector within the cluster: FABInClus / 512, as 9 shifts right
  FABSecInClus = FABInClus
  Repeat 9
    Set C Off
    Rotate FABSecInClus Right
  End Repeat
  FABSector = FatClusterSector(FatFileLast) + FABSecInClus
  ' the byte within the sector: FatFilePos mod 512, as a mask
  FABIndex = FatFilePos And 511
  If FatRead(FABSector) <> FAT_OK Then Exit Sub
  FatBuf(FABIndex) = FABValue
  FatDirty = 1
  FatFilePos = FatFilePos + 1
End Sub

'''Write the buffered data, then the file's first cluster, size and write time into its
'''directory entry
Function FatCommit As Byte
  If FatFileOpen <> 1 Then
    FatError = FAT_ERR_NOT_OPEN
    FatCommit = FatError
    Exit Function
  End If
  FatCommit = FatFlush()
  If FatCommit <> FAT_OK Then Exit Function
  FatFileSize = FatFilePos
  FatCommit = FatRead(FatFileDirSector)
  If FatCommit <> FAT_OK Then Exit Function
  FatPut16(FatFileDirOffset + 22, FatTime)
  FatPut16(FatFileDirOffset + 24, FatDate)
  FatPut16(FatFileDirOffset + 26, FatFileCluster)
  If FatType = 32 Then
    FatBuf(FatFileDirOffset + 20) = FatFileCluster_U
    FatBuf(FatFileDirOffset + 21) = FatFileCluster_E
  End If
  FatPut32(FatFileDirOffset + 28, FatFileSize)
  FatDirty = 1
  FatCommit = FatFlush()
End Function

'''Open a file in the current folder to read it from the start
Function FatOpenRead(In ORName As String) As Byte
  FatFileOpen = 0
  FatOpenDone = 0
  If FatFind(ORName) = 0 Then
    If FatError = FAT_OK Then FatError = FAT_ERR_NOT_FOUND
    FatOpenRead = FatError
    Exit Function
  End If
  If (FatEntAttr And FAT_ATTR_DIR) <> 0 Then
    FatError = FAT_ERR_IS_DIR
    FatOpenRead = FatError
    Exit Function
  End If
  FatFileCluster = FatEntCluster
  FatFileSize = FatEntSize
  FatReadCluster = FatFileCluster
  FatFilePos = 0
  FatEOF = 0
  If FatFileSize = 0 Then FatEOF = 1
  FatFileOpen = 2
  FatOpenRead = FAT_OK
End Function

'''The next byte of the file opened with FatOpenRead; FatEOF = 1 once the last byte has
'''been read (0 is returned after that)
Function FatReadByte As Byte
  ' Dim FRBClusBytes, FRBInClus, FRBSector As Long
  Dim FRBInClus, FRBSector, FRBSecInClus As Long
  Dim FRBIndex As Word
  FatReadByte = 0
  If FatFileOpen <> 2 Or FatFilePos >= FatFileSize Then
    FatEOF = 1
    Exit Function
  End If
  ' FRBClusBytes = FatSecPerClus * 512
  ' FRBInClus = FatFilePos % FRBClusBytes
  ' the byte within the cluster, as a mask (see FatAppendByte)
  FRBInClus = FatFilePos And FatClusMask
  If FRBInClus = 0 And FatFilePos > 0 Then
    FatReadCluster = FatGetNext(FatReadCluster)
    If FatError <> FAT_OK Or FatReadCluster < 2 Then
      FatEOF = 1
      Exit Function
    End If
  End If
  ' FRBSector = FatClusterSector(FatReadCluster) + FRBInClus / 512
  ' the sector within the cluster: FRBInClus / 512, as 9 shifts right
  FRBSecInClus = FRBInClus
  Repeat 9
    Set C Off
    Rotate FRBSecInClus Right
  End Repeat
  FRBSector = FatClusterSector(FatReadCluster) + FRBSecInClus
  If FatRead(FRBSector) <> FAT_OK Then
    FatEOF = 1
    Exit Function
  End If
  ' FatReadByte = FatBuf(FatFilePos % 512)
  FRBIndex = FatFilePos And 511
  FatReadByte = FatBuf(FRBIndex)
  FatFilePos = FatFilePos + 1
  If FatFilePos >= FatFileSize Then FatEOF = 1
End Function

' =============================================================== Listing
'''Start listing the current folder: 1 and the first entry (FatListName, FatListAttr,
'''FatListSize), or 0 if it is empty
Function FatListFirst As Byte
  FatError = FAT_OK
  FatCurBegin(FatDirCluster)
  FatListFirst = FatListNext()
End Function

'''The next entry of the listing, or 0 at the end. Long-name, deleted and volume-label
'''entries are skipped; "." and ".." are listed.
Function FatListNext As Byte
  Dim LNFirst, LNAttr, LNChar, LNLen As Byte
  #ifdef FAT_LIST_STAMP
    Dim LNStamp As Long
  #endif
  FatListNext = 0
  Do While FatCurNext() = 1
    LNFirst = FatBuf(FatCurOffset)
    If LNFirst = 0 Then Exit Function
    LNAttr = FatBuf(FatCurOffset + 11)
    If LNFirst <> 0xE5 And LNAttr <> FAT_ATTR_LFN And (LNAttr And FAT_ATTR_VOLUME) = 0 Then
      ' "NAME.EXT": the name and extension without their padding
      LNLen = 0
      For LNChar = 0 To 7
        If FatBuf(FatCurOffset + LNChar) <> 32 Then
          LNLen++
          FatListName(LNLen) = FatBuf(FatCurOffset + LNChar)
        End If
      Next
      If FatBuf(FatCurOffset + 8) <> 32 Then
        LNLen++
        FatListName(LNLen) = 46
        For LNChar = 8 To 10
          If FatBuf(FatCurOffset + LNChar) <> 32 Then
            LNLen++
            FatListName(LNLen) = FatBuf(FatCurOffset + LNChar)
          End If
        Next
      End If
      FatListName(0) = LNLen
      FatListAttr = LNAttr
      FatListSize = FatGet32(FatCurOffset + 28)
      #ifdef FAT_LIST_STAMP
        ' the later of the created and the written time stamps: date in the high word, time
        ' in the low word, so a larger value is later (a copy keeps the source's written time
        ' but gets a new created time; an overwrite keeps the old created time)
        FatListStamp = FatGet32(FatCurOffset + 14)        ' created: time 0x0E, date 0x10
        LNStamp = FatGet32(FatCurOffset + 22)             ' written: time 0x16, date 0x18
        If LNStamp > FatListStamp Then FatListStamp = LNStamp
      #endif
      FatListNext = 1
      Exit Function
    End If
  Loop
End Function
