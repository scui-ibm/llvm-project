* RUN: llvm-mc <%s --triple s390x-ibm-zos --filetype=asm | FileCheck %s
* RUN: llvm-mc <%s --triple s390x-ibm-zos --filetype=obj -o /dev/null
* REQUIRES: systemz-registered-target

* The HLASM output must print the EQU statements that define symbols. A
* variable symbol has no ESD entry of its own, so the object writer must skip
* it.

EQUSECT  CSECT
* CHECK: Abs EQU 8
Abs      EQU 8
* CHECK: Alias EQU EQUSECT+4
Alias    EQU EQUSECT+4
* CHECK: Opt EQU 16
Opt      EQU 16,4
         END
