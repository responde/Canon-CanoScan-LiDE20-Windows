The corresponding FreeImage 3.18.0 source distribution is available at:
https://sourceforge.net/projects/freeimage/files/Source%20Distribution/3.18.0/

This project redistributes the FreeImage library without claiming authorship of the original library.
This software uses the FreeImage open source image library, version 3.18.0, distributed under the FreeImage Public License (FIPL) Version 1.0.

See https://freeimage.sourceforge.io

The redistributed FreeImage 3.18.0 binary has not been modified by this project.

### SANE – sane-backends 1.0.32

This installer redistributes SANE (Scanner Access Now Easy) components, including `scanimage.exe` and the Plustek scanner backend.

The SANE frontend programs are generally licensed under the GNU General Public License (GPL).

The Plustek backend (`plustek.c`) is licensed under the GNU General Public License, version 2 or (at your option) any later version, with the SANE linking exception.

The SANE linking exception permits linking SANE library code with other files to produce an executable without that executable becoming subject to the GPL solely because of that linking.

Copyright notices and license terms applicable to each component must be preserved.

The general SANE licensing information and the applicable GPL license text are included in the accompanying license documentation.

Project: https://www.sane-project.org/

### Cygwin Runtime – version 3.6.9

This installer redistributes the Cygwin runtime library (`cygwin1.dll`).

The Cygwin runtime is licensed under the GNU Lesser General Public License (LGPL), version 3 or (at your option) any later version.

Copyright and license notices are available from the Cygwin project.

Official project: https://www.cygwin.com/

License information: https://www.cygwin.com/licensing.html

### libusb – version 1.0.21

This installer redistributes `cygusb-1.0.dll`, from the libusb USB access library, version 1.0.21.

libusb is licensed under the GNU Lesser General Public License (LGPL), version 2.1 or (at your option) any later version.

Official project: https://github.com/libusb/libusb

License: GNU LGPL 2.1 or later.

### zlib – version 1.3.2

This installer redistributes `cygz.dll` from the zlib compression library, version 1.3.2.

zlib is distributed under the zlib license.

Official project: https://zlib.net/

License: zlib License.

### libpng

This installer redistributes `cygpng16-16.dll`, from the libpng PNG reference library.

libpng is distributed under the libpng License, a permissive open-source license.

Official project: https://www.libpng.org/

License: libpng License.

### Cygwin Runtime – version 3.6.9-1

This installer redistributes the Cygwin runtime library (`cygwin1.dll`), version 3.6.9-1.

The SANE binaries included in this installer contain build information referencing an earlier Cygwin 3.1.7 environment. The redistributable runtime included here is version 3.6.9-1.

The Cygwin runtime is licensed under the GNU Lesser General Public License (LGPL), version 3 or (at your option) any later version.

Official project: https://www.cygwin.com/

License information: https://www.cygwin.com/licensing.html

### MinGW / GCC Runtime Libraries

This installer redistributes the following runtime libraries alongside the TWAIN data source:

- `libgcc_s_seh-1.dll`
- `libstdc++-6.dll`
- `libwinpthread-1.dll`

These libraries are part of the GCC and MinGW-w64 runtime environments.

Their redistribution is subject to the applicable licenses and notices, including the GCC Runtime Library Exception where applicable, and the respective MinGW-w64 license terms.

GCC: https://gcc.gnu.org/

MinGW-w64: https://www.mingw-w64.org/
2. Conserva los textos oficiales
- GCC Runtime Library Exception 3.1.
- GNU GPL v3.
- Proyecto MinGW-w64.

### TWAIN Sample Data Source

This TWAIN data source is derived from the TWAIN Sample Data Source (`Twain_DS_sample01`) provided by the TWAIN Working Group.

The original sample code is distributed under the modified 3-Clause BSD License.

Copyright © 2007 TWAIN Working Group: Adobe Systems Incorporated, AnyDoc Software Inc., Eastman Kodak Company, Fujitsu Computer Products of America, JFL Peripheral Solutions Inc., Ricoh Corporation, and Xerox Corporation.

The original copyright notice, license conditions, and disclaimer are included in `licenses/TWAIN-Sample-BSD-License.txt`.

The CanoScan LiDE 20 adaptations are modifications made for this project.

### SANE source code availability

The SANE source code corresponding to the upstream 1.0.32 release is available at:

https://github.com/revvv/sane-backends-cygwin/tree/1.0.32

The Windows/Cygwin binaries distributed with this installer are included as prebuilt components. Their exact build provenance and correspondence to this source revision have not been independently verified.

Users should refer to the applicable component license notices and source availability information.

### libjpeg-turbo – version 3.1.4.1

This installer redistributes `cygjpeg-8.dll` from libjpeg-turbo, version 3.1.4.1.

The libjpeg API library is distributed under the Independent JPEG Group (IJG) License.

This software is based in part on the work of the Independent JPEG Group.

The applicable license documentation is included in:

- `licenses/libjpeg-turbo-README.ijg.txt`
- `licenses/libjpeg-turbo-LICENSE.md`

Official project: https://github.com/libjpeg-turbo/libjpeg-turbo


The runtime binaries identify the following build environment:

- Target: x86_64-ucrt-posix-seh
- GCC version: 16.2.0
- Compiler: MinGW-w64, built by Brecht Sanders
- Build revisions identified: r2 and r3

The exact build revision of each individual runtime DLL has not been fully verified.

The GCC runtime libraries are subject to the GNU GPL version 3 and the GCC Runtime Library Exception 3.1, as applicable.

The winpthreads runtime is subject to its applicable MinGW-w64 license terms.

### TWAIN Sample Data Source – TWAIN Working Group

The TWAIN data source included in this project is derived from the TWAIN Sample Data Source (`Twain_DS_sample01`).

The original sample code is distributed under the modified three-clause BSD license.

Copyright © 2007 TWAIN Working Group and its contributors. All rights reserved.

The complete license text is included in:

- `licenses/TWAIN-Sample-BSD-License.txt`

### SANE – sane-backends 1.0.32

This installer redistributes the following components from the official
Cygwin 64-bit binary package released on 27 February 2021:

- `scanimage.exe`
- `sane-find-scanner.exe`
- `cygsane-1.dll`
- `cygsane-dll-1.dll`
- `cygsane-plustek-1.dll`

The identity of these five files was verified by comparing their SHA-256
hashes with the files extracted from the original release archive.

Original binary package:
https://github.com/revvv/sane-backends-cygwin/releases/download/1.0.32/sane-backends-1.0.32-cygwin64-2021-02-27-plustek.tar.gz

Source repository:
https://github.com/revvv/sane-backends-cygwin

Release:
https://github.com/revvv/sane-backends-cygwin/releases/tag/1.0.32

The Plustek backend is distributed under the GNU General Public License
version 2 or later, with the SANE linking exception.

See the accompanying license files for applicable licensing terms.

### SANE source code availability

The complete source archive for SANE sane-backends 1.0.32 is included
in this project at:

`licenses/source/sane-backends-cygwin-1.0.32.tar.gz`

The source archive corresponds to the upstream Cygwin 64-bit binary
release dated 27 February 2021. The identity of five redistributed
binaries was verified by SHA-256 comparison.

Original source repository:
https://github.com/revvv/sane-backends-cygwin

Source release:
https://github.com/revvv/sane-backends-cygwin/archive/refs/tags/1.0.32.tar.gz

### winpthreads – MinGW-w64

This installer redistributes `libwinpthread-1.dll`, a runtime library from the MinGW-w64 winpthreads project.

The library includes components distributed under the MIT License and the 3-clause BSD License. The applicable copyright notices, license conditions, and disclaimers are reproduced in:

`licenses/winpthreads-COPYING.txt`

The original copyright notices and license terms are preserved.

Project: https://github.com/mingw-w64/mingw-w64

### GNU libstdc++ Runtime Library

This installer redistributes `libstdc++-6.dll`, the GNU C++ Standard Library runtime.

The GNU libstdc++ library is distributed under the GNU General Public License, version 3, with the GCC Runtime Library Exception, version 3.1.

The applicable license texts are included in:

- `licenses/GPL-3.0.txt`
- `licenses/GCC-Runtime-Library-Exception-3.1.txt`

The exact binary build provenance of the redistributed DLL has not been independently established.

Official project: https://gcc.gnu.org/