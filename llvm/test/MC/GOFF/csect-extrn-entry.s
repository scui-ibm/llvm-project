* RUN: llvm-mc <%s --triple s390x-ibm-zos --filetype=asm | FileCheck %s
* RUN: llvm-mc <%s --triple s390x-ibm-zos --filetype=obj -o /dev/null
* REQUIRES: systemz-registered-target

* CSECT, EXTRN, WXTRN, ENTRY and END. HLASM names are case-insensitive and the
* spelling of the first occurrence is preserved.

* CHECK:      MySect CSECT
* CHECK-NOT:  MYSECT
* CHECK-NOT:  EXTSYM

MySect   CSECT
         EXTRN ExtSym
         WXTRN WeakSym
         ENTRY MySect
         END   MySect
