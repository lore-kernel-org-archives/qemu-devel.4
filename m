Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FAF606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=r0RrrQ7c;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=ZxljSN/B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=6vNN6cy8oUbQvU5wCAVwXOOmS6Gu81QfBUcmfLP0GLg=; b=r0RrrQ7c5W+yAXy1OHaCvz
	NC63GRWc36jdvBUachu+xOPAO1N2NErvqm9sqJNpddf0FAk774C0P1jcAmObqBH3YrIXvqXyil5HE
	g3swdzG9AY0T3bUSO4rzszsAs2ZCWXuaAnjVJxheztyljhsRtw4mvLAx/qDAHnKXx6XQiPnXooWGt
	Nai3E4/2u6bxd5PYx9gzdnV3czFYjYTCK4IDV7BhfRrWIT3KmjbQJp4ZaPacJN5m5i0TZ105+jPL9
	WoMIoHWuhoSrzNRWJfC6QMnzHoFwedtcfQkBd0387l1ePCrkpHMaFBLmGKQbkMxiqrsy234G0KQLU
	lVG9lRZPvh4A==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxH-0007St-2Z; Tue, 29 Dec 2026 13:29:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibv8-0004dk-6y
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:42 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibv3-0000ea-Mg
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=6vNN6cy8oUbQvU5wCAVwXOOmS6Gu81QfBUcmfLP0GLg=; b=ZxljSN/BSpSWTkr
 /322IkV5jhEWixz92q3GjrGGu9Q874TOqm542MLkn3ozuer8mnc0Qb3TuSt9QFjHIEhWEvSpimFqz
 Upha3ar9ft5fL8sO/YEv7DEt4ayaLSUfpvSBe2rjs2J/JAEKzIoyVuGJQsekKwrPKHXCOHpHz9h/b
 JI=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 19/56] helper-to-tcg: Introduce pseudo instructions
Date: Tue, 29 Dec 2026 19:32:34 +0100
Message-ID: <20261229183312.27880-20-anjo@rev.ng>
In-Reply-To: <20261229183312.27880-1-anjo@rev.ng>
References: <20261229183312.27880-1-anjo@rev.ng>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=94.130.142.21; envelope-from=anjo@rev.ng;
 helo=rev.ng
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Reply-to:  Anton Johansson <anjo@rev.ng>
From:  Anton Johansson via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"pseudo" instructions makes it easy to add custom instructions to
LLVM IR in the form of calls to undefined functions.  These will be used
in future commits to express functionality present in TCG that is missing
from LLVM IR (certain vector ops.), or to simplify the backend by
collecting similar instruction mappings into a single opcode
(identity mapping).

Mapping from a call instruction in LLVM IR to an enum representing the
pseudo instruction is also handled, this avoids string comparisons in
the backend, and is easy to switch over.

Signed-off-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alessandro Di Federico <ale@rev.ng>
---
 .../helper-to-tcg/include/PseudoInst.hpp      |  78 +++++++
 .../helper-to-tcg/include/PseudoInst.inc      | 102 ++++++++++
 subprojects/helper-to-tcg/meson.build         |   1 +
 subprojects/helper-to-tcg/src/PseudoInst.cpp  | 190 ++++++++++++++++++
 4 files changed, 371 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/include/PseudoInst.hpp
 create mode 100644 subprojects/helper-to-tcg/include/PseudoInst.inc
 create mode 100644 subprojects/helper-to-tcg/src/PseudoInst.cpp

diff --git a/subprojects/helper-to-tcg/include/PseudoInst.hpp b/subprojects/helper-to-tcg/include/PseudoInst.hpp
new file mode 100644
index 0000000000..d2ee2d7bc8
--- /dev/null
+++ b/subprojects/helper-to-tcg/include/PseudoInst.hpp
@@ -0,0 +1,78 @@
+//
+//  Copyright(c) 2026 rev.ng Labs Srl. All Rights Reserved.
+//
+//  This program is free software; you can redistribute it and/or modify
+//  it under the terms of the GNU General Public License as published by
+//  the Free Software Foundation; either version 2 of the License, or
+//  (at your option) any later version.
+//
+//  This program is distributed in the hope that it will be useful,
+//  but WITHOUT ANY WARRANTY; without even the implied warranty of
+//  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+//  GNU General Public License for more details.
+//
+//  You should have received a copy of the GNU General Public License
+//  along with this program; if not, see <http://www.gnu.org/licenses/>.
+//
+
+#pragma once
+
+#include <stdint.h>
+
+#include <llvm/ADT/ArrayRef.h>
+#include <llvm/IR/IRBuilder.h>
+#include <llvm/IR/Module.h>
+#include <llvm/IR/Value.h>
+
+namespace PseudoInst {
+
+// Pseudo instructions refers to extra LLVM instructions implemented as
+// calls to undefined functions.  They are useful for amending LLVM IR to
+// simplify mapping to TCG in the backend, e.g.
+//
+//   %2 = call i32 @IdentityMap.i32.i16(i16 %1)
+//
+// is a pseudo opcode used to communicate that %1 and %2 should be mapped
+// to the same value in TCG.
+
+enum Arg {
+    ArgAny,
+    ArgInt,
+    ArgVec,
+    ArgPtr,
+    ArgLabel,
+    ArgVoid,
+};
+
+// Define an enum `ID` consisting of the names of pseudo instructions
+// defined in "PseudoInst.inc".
+#define PSEUDO_INST_DEF(name, ret, args) name,
+enum ID : uint8_t {
+#include "PseudoInst.inc"
+};
+#undef PSEUDO_INST_DEF
+
+// Retrieve string representation and argument counts for a given
+// pseudo instruction ID.
+const char *name(ID Inst);
+uint8_t argCount(ID Inst);
+llvm::ArrayRef<Arg> argTypes(ID Inst);
+
+// Maps `ID`, return type, and argument types, to a `FunctionCallee`
+// that can be called.  Provided argument types are matched against
+// "PseudoInst.inc" for verification and an assert triggers on failure.
+llvm::FunctionCallee createFunction(llvm::Module &M, ID Inst,
+                                    llvm::Type *RetType,
+                                    llvm::ArrayRef<llvm::Type *> ArgTypes);
+
+// Convenience function that gets a pseudo instruction via
+// `createFunction()` and creates a call to it via the provided `IRBuilder`.
+llvm::CallInst *createCall(llvm::IRBuilder<> &Builder, ID Inst,
+                           llvm::Type *RetType,
+                           llvm::ArrayRef<llvm::Value *> Values);
+
+// Reverse mapping of above, takes a call instruction and attempts to map the
+// callee to a `ID`.
+ID fromCall(const llvm::CallInst *Call);
+
+} // namespace PseudoInst
diff --git a/subprojects/helper-to-tcg/include/PseudoInst.inc b/subprojects/helper-to-tcg/include/PseudoInst.inc
new file mode 100644
index 0000000000..7bf404335b
--- /dev/null
+++ b/subprojects/helper-to-tcg/include/PseudoInst.inc
@@ -0,0 +1,102 @@
+// Default "invalid" instruction, keep at top.  Encoutering it in code always
+// indicate an error.
+PSEUDO_INST_DEF(Invalid,            ArgVoid, PSEUDO_INST_ARGVEC())
+// Identity map, indicates that the source and destination LLVM values should
+// be mapped to the same value in the emitted TCG code.  Effectively a nop that
+// retains LLVM type information in the module.
+PSEUDO_INST_DEF(IdentityMap,        ArgAny, PSEUDO_INST_ARGVEC(ArgAny))
+// Pointer arithmetic, models addition between a pointer and an offset.  Used
+// to replace LLVM's getelementptr expressions that could be folded to a single
+// pointer and offset that makes sense in TCG, either as a C or TCG addition.
+PSEUDO_INST_DEF(PtrAdd,             ArgPtr, PSEUDO_INST_ARGVEC(ArgPtr, ArgInt))
+// Global accesses, models an access to a TCG global that's mapped to a an
+// offset in a struct, requires --tcg-global-mappings to specify an array
+// of mappings.
+PSEUDO_INST_DEF(AccessGlobalArray,  ArgInt, PSEUDO_INST_ARGVEC(ArgInt, ArgInt, ArgInt))
+PSEUDO_INST_DEF(AccessGlobalValue,  ArgInt, PSEUDO_INST_ARGVEC(ArgInt, ArgInt))
+// Guest memory operations
+//                                                      vaddr,  value   sign    size    endian  align
+PSEUDO_INST_DEF(GuestLoad,  ArgInt,  PSEUDO_INST_ARGVEC(ArgInt,         ArgInt, ArgInt, ArgInt, ArgInt))
+PSEUDO_INST_DEF(GuestStore, ArgVoid, PSEUDO_INST_ARGVEC(ArgInt, ArgInt,         ArgInt, ArgInt, ArgInt))
+// Bitfield operations, corresponds to QEMU's [s]extract{32,64}() and
+// deposit{32,64}() from "qemu/bitops.h".  Kept as calls through
+// optimization so they can be mapped to the TCG equivalents.
+//                                                      value   start   length  fieldval
+PSEUDO_INST_DEF(Extract,    ArgInt,  PSEUDO_INST_ARGVEC(ArgInt, ArgInt, ArgInt))
+PSEUDO_INST_DEF(SExtract,   ArgInt,  PSEUDO_INST_ARGVEC(ArgInt, ArgInt, ArgInt))
+PSEUDO_INST_DEF(Deposit,    ArgInt,  PSEUDO_INST_ARGVEC(ArgInt, ArgInt, ArgInt, ArgInt))
+// Conditional branch, corresponds to a LLVM icmp and conditional br,
+// avoids having to pattern match in the backend and gives inspectable
+// pre-TCG LLVM IR.  Operands are the predicate, the compared values, and the
+// true and false blocks.
+PSEUDO_INST_DEF(Brcond,             ArgVoid, PSEUDO_INST_ARGVEC(ArgInt, ArgInt, ArgInt, ArgLabel, ArgLabel))
+// Conditional move, corresponds to a LLVM icmp and select.
+PSEUDO_INST_DEF(Movcond,            ArgInt, PSEUDO_INST_ARGVEC(ArgInt, ArgInt, ArgInt, ArgInt, ArgInt))
+// Represents an instruction raising an exception.
+PSEUDO_INST_DEF(Exception,          ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgInt))
+// Vector creation ops
+PSEUDO_INST_DEF(VecSplat,           ArgVec, PSEUDO_INST_ARGVEC(ArgInt))
+PSEUDO_INST_DEF(VecConstant,        ArgVec, PSEUDO_INST_ARGVEC(ArgVec))
+// Vector compare and bitselect, needed because a <MxiN> LLVM vector compares
+// return <Mxi1>, whereas TCG expects a <MxiN> vector.  The below operations
+// implement `select`, `icmp` for operand-sized vectors.
+PSEUDO_INST_DEF(VecWideCondBitsel,    ArgVec, PSEUDO_INST_ARGVEC(ArgVec, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecCompare,           ArgVec, PSEUDO_INST_ARGVEC(ArgInt, ArgVec, ArgVec))
+// Vector unary ops
+PSEUDO_INST_DEF(VecNot,             ArgVec, PSEUDO_INST_ARGVEC(ArgVec))
+// Vector scalar binary ops representing an elementwise addition with a scalar.
+PSEUDO_INST_DEF(VecAddScalar,       ArgVec, PSEUDO_INST_ARGVEC(ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecSubScalar,       ArgVec, PSEUDO_INST_ARGVEC(ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecMulScalar,       ArgVec, PSEUDO_INST_ARGVEC(ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecXorScalar,       ArgVec, PSEUDO_INST_ARGVEC(ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecOrScalar,        ArgVec, PSEUDO_INST_ARGVEC(ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecAndScalar,       ArgVec, PSEUDO_INST_ARGVEC(ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecShlScalar,       ArgVec, PSEUDO_INST_ARGVEC(ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecLShrScalar,      ArgVec, PSEUDO_INST_ARGVEC(ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecAShrScalar,      ArgVec, PSEUDO_INST_ARGVEC(ArgVec, ArgInt))
+// Below is a set of vector operation which takes a destination vector as an
+// opaque pointer, these are required to produce correct LLVM IR for helpers
+// taking pointer arguments which need to be emitted as vectors.  Representing
+// these operations separately makes the final IR more inspectable.
+//
+// Vector creation op that stores to pointer
+// Takes the size of the destination in bytes as the last argument, as it can't
+// be inferred from the destination pointer.
+PSEUDO_INST_DEF(VecSplatStore,      ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgInt, ArgInt))
+// Vector unary ops that stores to pointer
+PSEUDO_INST_DEF(VecNotStore,        ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec))
+PSEUDO_INST_DEF(VecAbsStore,        ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec))
+PSEUDO_INST_DEF(VecCtlzStore,       ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec))
+PSEUDO_INST_DEF(VecCttzStore,       ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec))
+PSEUDO_INST_DEF(VecCtpopStore,      ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec))
+// Vector binary ops that stores to pointer
+PSEUDO_INST_DEF(VecAddStore,        ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecSubStore,        ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecMulStore,        ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecXorStore,        ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecOrStore,         ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecAndStore,        ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecShlStore,        ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecLShrStore,       ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecAShrStore,       ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecAddScalarStore,  ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecSubScalarStore,  ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecMulScalarStore,  ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecXorScalarStore,  ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecOrScalarStore,   ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecAndScalarStore,  ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecShlScalarStore,  ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecLShrScalarStore, ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecAShrScalarStore, ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgInt))
+PSEUDO_INST_DEF(VecTruncStore,        ArgVoid, PSEUDO_INST_ARGVEC(ArgInt, ArgPtr, ArgVec))
+PSEUDO_INST_DEF(VecZExtStore,         ArgVoid, PSEUDO_INST_ARGVEC(ArgInt, ArgPtr, ArgVec))
+PSEUDO_INST_DEF(VecSExtStore,         ArgVoid, PSEUDO_INST_ARGVEC(ArgInt, ArgPtr, ArgVec))
+PSEUDO_INST_DEF(VecSignedSatAddStore, ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecSignedSatSubStore, ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecSignedMaxStore,    ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecUnsignedMaxStore,  ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecSignedMinStore,    ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecUnsignedMinStore,  ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec))
+// Vector compare and select ops that store to pointers
+PSEUDO_INST_DEF(VecFunnelShrStore,    ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec, ArgVec))
+PSEUDO_INST_DEF(VecWideCondBitselStore,    ArgVoid, PSEUDO_INST_ARGVEC(ArgPtr, ArgVec, ArgVec, ArgVec))
diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index 230ed14e07..3565cf4def 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -43,6 +43,7 @@ sources = [
     'src/MapAnnotationAnalysis.cpp',
     'src/MapDebugInfoAnalysis.cpp',
     'src/PrepareForOptPass/PrepareForOptPass.cpp',
+    'src/PseudoInst.cpp',
 ]
 
 clang = bindir / 'clang'
diff --git a/subprojects/helper-to-tcg/src/PseudoInst.cpp b/subprojects/helper-to-tcg/src/PseudoInst.cpp
new file mode 100644
index 0000000000..9d64fbf1fd
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/PseudoInst.cpp
@@ -0,0 +1,190 @@
+//
+//  Copyright(c) 2026 rev.ng Labs Srl. All Rights Reserved.
+//
+//  This program is free software; you can redistribute it and/or modify
+//  it under the terms of the GNU General Public License as published by
+//  the Free Software Foundation; either version 2 of the License, or
+//  (at your option) any later version.
+//
+//  This program is distributed in the hope that it will be useful,
+//  but WITHOUT ANY WARRANTY; without even the implied warranty of
+//  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+//  GNU General Public License for more details.
+//
+//  You should have received a copy of the GNU General Public License
+//  along with this program; if not, see <http://www.gnu.org/licenses/>.
+//
+
+#include "PseudoInst.hpp"
+#include "LlvmCompat.hpp"
+
+#include <llvm/ADT/DenseMap.h>
+#include <llvm/ADT/Twine.h>
+#include <llvm/IR/Function.h>
+#include <llvm/IR/Instructions.h>
+#include <llvm/Support/Casting.h>
+
+using namespace llvm;
+
+// Converts llvm `Type`s to a string representation
+// that can be embedded in function names for basic overloading.
+//
+// Ex.
+//
+//      [8 x i8] -> "a8xi8"
+//      <128 x i8> -> "v128xi8"
+//
+// LLVM has an implementation of a similar function used by intrinsics,
+// called `getMangledTypeStr`, but it's not exposed.
+static std::string getMangledTypeStr(Type *Ty) {
+    std::string TypeStr = "";
+    llvm::raw_string_ostream TypeStream(TypeStr);
+    switch (Ty->getTypeID()) {
+    case Type::ArrayTyID: {
+        auto *ArrayTy = cast<ArrayType>(Ty);
+        std::string ElementStr = getMangledTypeStr(ArrayTy->getElementType());
+        TypeStream << "a" << ArrayTy->getNumElements() << "x" << ElementStr;
+    } break;
+    case Type::FixedVectorTyID: {
+        auto *VecTy = cast<VectorType>(Ty);
+        uint32_t ElementCount = compat::getVectorElementCount(VecTy);
+        std::string ElementStr = getMangledTypeStr(VecTy->getElementType());
+        TypeStream << "v" << ElementCount << "x" << ElementStr;
+    } break;
+    case Type::StructTyID: {
+        auto *StructTy = cast<StructType>(Ty);
+        TypeStream << StructTy->getName();
+    } break;
+    case Type::IntegerTyID: {
+        auto *IntTy = cast<IntegerType>(Ty);
+        TypeStream << "i" << IntTy->getBitWidth();
+    } break;
+    case Type::PointerTyID: {
+        TypeStream << "p";
+    } break;
+    default:
+        abort();
+    }
+    return TypeStream.str();
+}
+
+// Match LLVM type against `PseudoIntsArg`.
+static void assertMatchingType(PseudoInst::Arg Expected, Type *Ty) {
+    const Type::TypeID Id = Ty->getTypeID();
+    switch (Expected) {
+    case PseudoInst::ArgAny:
+        return;
+    case PseudoInst::ArgInt:
+        assert(Id == Type::IntegerTyID);
+        return;
+    case PseudoInst::ArgVec:
+        assert(Id == Type::FixedVectorTyID);
+        return;
+    case PseudoInst::ArgPtr:
+        assert(Id == Type::PointerTyID);
+        return;
+    case PseudoInst::ArgLabel:
+        // Labels are passed through `BlockAddress`
+        assert(Id == Type::PointerTyID);
+        return;
+    case PseudoInst::ArgVoid:
+        assert(Id == Type::VoidTyID);
+        return;
+    default:
+        abort();
+    };
+}
+
+namespace PseudoInst {
+
+// Prefix to append to all pseudo instruction call sites, to avoid any
+// accidental overlap with input code.
+static constexpr const char *Prefix = "h2t.";
+
+// Define an array `PseudoInstName[]`, indexed by `PseudoInst::ID` and mapping
+// to a string representation of the enum.
+#define PSEUDO_INST_DEF(name, ret, args) #name,
+static const char *PseudoInstName[] = {
+#include "PseudoInst.inc"
+};
+#undef PSEUDO_INST_DEF
+
+// Define an array `PseudoInstArgTypes[]` indexed by `PseudoInst::ID` and
+// mapping to an array of `PseudoInst::Arg` representing allowed argument types.
+#define PSEUDO_INST_ARGVEC(...) {__VA_ARGS__}
+
+#define PSEUDO_INST_DEF(name, ret, args) args,
+static const SmallVector<Arg, 6> PseudoInstArgTypes[] = {
+#include "PseudoInst.inc"
+};
+#undef PSEUDO_INST_DEF
+#undef PSEUDO_INST_ARGVEC
+
+// Access functions into the static defined above.
+
+const char *name(ID Inst) { return PseudoInstName[Inst]; }
+
+uint8_t argCount(ID Inst) { return PseudoInstArgTypes[Inst].size(); }
+
+llvm::ArrayRef<Arg> argTypes(ID Inst) { return PseudoInstArgTypes[Inst]; }
+
+// Functions for creating and mapping between PseudoInst::ID <-> Function *.
+
+llvm::FunctionCallee createFunction(llvm::Module *M, ID Inst,
+                                    llvm::Type *RetType,
+                                    llvm::ArrayRef<llvm::Type *> ArgTypes) {
+    ArrayRef<Arg> PArgTypes = argTypes(Inst);
+    assert(PArgTypes.size() == ArgTypes.size());
+    for (size_t I = 0; I < ArgTypes.size(); ++I) {
+        assertMatchingType(PArgTypes[I], ArgTypes[I]);
+    }
+
+    auto *FT = llvm::FunctionType::get(RetType, ArgTypes, false);
+
+    std::string FnName{Prefix};
+    FnName += PseudoInstName[Inst];
+    if (!RetType->isVoidTy()) {
+        FnName += ".";
+        FnName += getMangledTypeStr(RetType);
+    }
+    for (llvm::Type *Ty : ArgTypes) {
+        if (Ty->isLabelTy()) {
+            continue;
+        }
+        FnName += ".";
+        FnName += getMangledTypeStr(Ty);
+    }
+
+    return M->getOrInsertFunction(FnName, FT);
+}
+
+llvm::CallInst *createCall(IRBuilder<> &Builder, ID Inst, llvm::Type *RetType,
+                           llvm::ArrayRef<llvm::Value *> Values) {
+    Module *M = Builder.GetInsertBlock()->getModule();
+    SmallVector<Type *, 8> ArgTypes;
+    for (Value *V : Values) {
+        ArgTypes.push_back(V->getType());
+    }
+
+    FunctionCallee Fn = createFunction(M, Inst, RetType, ArgTypes);
+    return Builder.CreateCall(Fn, Values);
+}
+
+static ID lookupIDByName(StringRef Name) {
+    if (!Name.consume_front(Prefix)) {
+        return Invalid;
+    }
+    StringRef Base = Name.take_until([](char C) { return C == '.'; });
+    return StringSwitch<ID>(Base)
+#define PSEUDO_INST_DEF(name, ret, args) .Case(#name, name)
+#include "PseudoInst.inc"
+#undef PSEUDO_INST_DEF
+        .Default(Invalid);
+}
+
+ID fromCall(const CallInst *Call) {
+    const Function *F = Call->getCalledFunction();
+    return F ? lookupIDByName(F->getName()) : Invalid;
+}
+
+} // namespace PseudoInst
-- 
2.52.0


