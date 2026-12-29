Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A15D8606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=bvYXTEuK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=D5c67Jii
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=+/BDgnqN+mz+6+Mth5uiQ1j53N7+PYAUG3V7HkSL7mM=; b=bvYXTEuKXJm+pfMpMlRsop
	OXdD955yrGQtlcYF/bDDr8UlD3F1iHPii36SR29+vC+OafNawh/CficvAQDx+hpo1iQQ3vgYVn56o
	eGLycsBDEEuAlNkGXb5XRdkKxSpoNaKqLlf4j7urb6wnvHEDgFrorNFOPH59DL4tbHF2bZU75qUgS
	fDdc36fTfs+eBLjXJokpaj0orz4+QxYWaeIRsE4JrAh0s7OkZlY7lulflm31lj+5p6NSaVtXh2nkq
	+rBiXBcImddWedTGffWE4x1bEwRIMcc6wP9s2VCfLnCxhCi1Fzp1ocz8mw5fo4RrBtIwpExXTSadG
	fdApllLKWxZQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxN-0008AJ-0E; Tue, 29 Dec 2026 13:29:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvd-0004sl-Nc
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:15 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvN-0002iW-8r
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=+/BDgnqN+mz+6+Mth5uiQ1j53N7+PYAUG3V7HkSL7mM=; b=D5c67Jiisjo6Vpo
 +IenZvT1S/7F4F4fe8szUUfeir4YlP4TgCv3k7s5pM0iP51Nw3AMFbxXpr0x3w9zGa1tx0lonE/pN
 NAQdCSeSezMQfc+6lYX2tpaLchpXwbDXA+6O1hmGnn7GSznOuWRGW3h7tiSL4wq/KYGxd2RjutOTe
 F8=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 32/56] helper-to-tcg: TcgGenPass,
 add structs for emitting TCG and C code
Date: Tue, 29 Dec 2026 19:32:47 +0100
Message-ID: <20261229183312.27880-33-anjo@rev.ng>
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

Adds two new structures `TcgEmitter` and `CEmitter` with the purpose of
producing valid TCG and C expressions in string form, these will be used
in following commits.

Some standalone functions are also added for emitting necessary support
functions, such as `gen_helper_*()` overrides for calling into generated
code, `temp_new_gvec()` for creating `gvec` temporaries, and
`HELPER(vec_sext_8_16)` for changing sizes of vector elements, among
others.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 .../include/CmdLineCategories.hpp             |    1 +
 subprojects/helper-to-tcg/meson.build         |    1 +
 subprojects/helper-to-tcg/src/Pipeline.cpp    |    5 +-
 .../helper-to-tcg/src/TcgGenPass/TcgEmit.cpp  | 1456 +++++++++++++++++
 .../helper-to-tcg/src/TcgGenPass/TcgEmit.hpp  |  292 ++++
 5 files changed, 1753 insertions(+), 2 deletions(-)
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/TcgEmit.cpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/TcgEmit.hpp

diff --git a/subprojects/helper-to-tcg/include/CmdLineCategories.hpp b/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
index 3fd009558f..7232601e17 100644
--- a/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
+++ b/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
@@ -21,3 +21,4 @@ extern llvm::cl::OptionCategory CatPipeline;
 extern llvm::cl::OptionCategory CatQemu;
 extern llvm::cl::OptionCategory CatVector;
 extern llvm::cl::OptionCategory CatBranch;
+extern llvm::cl::OptionCategory CatBackend;
diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index 65457719b2..c04cfb992e 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -50,6 +50,7 @@ sources = [
     'src/PrepareForTcgPass/TcgInstructionSelection.cpp',
     'src/PrepareForTcgPass/IdentityMap.cpp',
     'src/TcgGenPass/TcgGenPass.cpp',
+    'src/TcgGenPass/TcgEmit.cpp',
 ]
 
 clang = bindir / 'clang'
diff --git a/subprojects/helper-to-tcg/src/Pipeline.cpp b/subprojects/helper-to-tcg/src/Pipeline.cpp
index 170e0786cf..73086009da 100644
--- a/subprojects/helper-to-tcg/src/Pipeline.cpp
+++ b/subprojects/helper-to-tcg/src/Pipeline.cpp
@@ -62,6 +62,7 @@ cl::OptionCategory CatPipeline("Pipeline Options");
 cl::OptionCategory CatQemu("QEMU Integration Options");
 cl::OptionCategory CatVector("Vector Layout Options");
 cl::OptionCategory CatBranch("User Branch Integration Options");
+cl::OptionCategory CatBackend("Backend Options");
 
 cl::opt<std::string>
     HelperPrefix("helper-prefix",
@@ -145,8 +146,8 @@ class TcgTTI : public BasicTTIImplBase<TcgTTI> {
 
 int main(int argc, char **argv) {
     InitLLVM X(argc, argv);
-    cl::HideUnrelatedOptions({&CatPipeline, &CatQemu, &CatVector, &CatBranch});
-
+    cl::HideUnrelatedOptions(
+        {&CatPipeline, &CatQemu, &CatVector, &CatBranch, &CatBackend});
     InitializeAllTargets();
     InitializeAllTargetMCs();
     PassRegistry &Registry = *PassRegistry::getPassRegistry();
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/TcgEmit.cpp b/subprojects/helper-to-tcg/src/TcgGenPass/TcgEmit.cpp
new file mode 100644
index 0000000000..45e9bed25e
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/TcgEmit.cpp
@@ -0,0 +1,1456 @@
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
+#include "TcgEmit.hpp"
+#include "CmdLineCategories.hpp"
+#include "MapTcgGlobalAnalysis.hpp" // for TcgGlobal
+#include "TcgType.hpp"
+#include "VectorLayout.hpp"
+
+#include <llvm/ADT/SmallString.h>
+#include <llvm/ADT/StringRef.h>
+#include <llvm/Support/FormatVariadic.h>
+
+using namespace llvm;
+
+static cl::opt<std::string> MmuIndexExpr(
+    "mmu-index-expr",
+    cl::desc("Expression that extract the MMU index from DisasContext."),
+    cl::init("ctx->mmu_idx"), cl::cat(CatBackend));
+
+static raw_ostream &operator<<(raw_ostream &OS, const TcgV &T) {
+    // Constant expressions are always named by their expression.
+    assert(!T.isSet(ConstantExpression) or !T.Name.empty());
+    if (!T.Name.empty()) {
+        return OS << T.Name;
+    }
+    switch (T.Kind) {
+    case IrImmediate:
+        return OS << "imm" << T.Id;
+    case IrValue:
+        return OS << "tmp" << T.Id;
+    case IrPtr:
+        return OS << "ptr" << T.Id;
+    case IrPtrToVector:
+        return OS << "vec" << T.Id;
+    case IrLabel:
+        return OS << "label" << T.Id;
+    default:
+        abort();
+    };
+}
+
+static StringRef getName(StringBuilder &SB, const TcgV &T) {
+    StringStream SS(SB);
+    return (SS << T).ref();
+}
+
+static raw_ostream &operator<<(raw_ostream &OS, const MemOp &M) {
+    OS << "MO_" << (int)8 * M.Size;
+    switch (M.Endianness) {
+    case 0:
+        break; // do nothing
+    case 1:
+        OS << " | MO_LE";
+        break;
+    case 2:
+        OS << " | MO_BE";
+        break;
+    default:
+        abort();
+    }
+    switch (M.Sign) {
+    case 0:
+        break;
+    case 1:
+        OS << " | MO_SIGN";
+        break;
+    default:
+        abort();
+    }
+    // Align is the MO_AMASK field of MemOp shifted down by MO_ASHIFT.
+    switch (M.Align) {
+    case 0:
+        break; // MO_UNALN
+    case 7:
+        OS << " | MO_ALIGN";
+        break;
+    default:
+        assert(M.Align < 7);
+        OS << " | MO_ALIGN_" << (1 << M.Align);
+        break;
+    }
+    return OS;
+}
+
+static StringRef intType(Signedness S, uint8_t LlvmSize) {
+    assert(S != Unknown);
+    const char *Strings[10] = {"uint8_t",   "uint16_t", "uint32_t", "uint64_t",
+                               "uint128_t", "int8_t",   "int16_t",  "int32_t",
+                               "int64_t",   "int128_t"};
+    assert(isPowerOf2_32(LlvmSize) && LlvmSize <= 128);
+    const size_t Index = 5 * (S == Signed) + Log2_32(LlvmSize >> 3);
+    return Strings[Index];
+}
+
+struct IntCast {
+    Signedness S;
+    int Size;
+};
+
+static raw_ostream &operator<<(raw_ostream &OS, const IntCast &C) {
+    OS << "(" << intType(C.S, C.Size) << ")";
+    return OS;
+}
+
+//
+// TcgEmitter private functions
+//
+
+// Function returning a TcgV representing the current MMU index.
+// Needed for memory operations.
+const TcgV TcgEmitter::mmuindex() {
+    NeedDisasContext = true;
+    return TcgV::makeImmediate(MmuIndexExpr, {T32, I32});
+}
+
+// Print a list of comma-separated `TcgV`s.
+void TcgEmitter::printArgList(raw_ostream &OS, llvm::ArrayRef<TcgV> Args) {
+    for (size_t I = 0; I < Args.size(); ++I) {
+        const TcgV &T = Args[I];
+        if (I > 0) {
+            OS << ", ";
+        }
+        OS << T;
+    }
+}
+
+static StringRef getVectorOffset(const TcgV &T) {
+    assert(T.Kind == IrPtrToVector);
+    return (T.VectorOffset.empty()) ? "0" : T.VectorOffset;
+}
+
+void TcgEmitter::genVecCall(const Twine &Name, llvm::ArrayRef<TcgV> Args,
+                            const VectorSize OpSize, const VectorSize MaxSize) {
+    Out << "tcg_gen_gvec_" << Name << "_var(MO_" << (int)OpSize.ElementBitWidth;
+    for (auto &T : Args) {
+        Out << ", " << T;
+        if (T.Kind == IrPtrToVector) {
+            Out << ", " << getVectorOffset(T);
+        }
+    }
+    Out << ", " << OpSize.bytes() << ", " << MaxSize.bytes() << ");\n";
+    ++NumVectorInstructions;
+}
+
+StringRef TcgEmitter::getType(const TcgV &Value) {
+    switch (Value.Kind) {
+    case IrValue:
+        switch (Value.tcgBitWidth()) {
+        case 32:
+            return "TCGv_i32";
+        case 64:
+            return "TCGv_i64";
+        case 128:
+            return "TCGv_i128";
+        default:
+            abort();
+        }
+    case IrImmediate:
+        if (Value.tcgBitWidth() == 1) {
+            return "bool";
+        } else {
+            return intType(Unsigned, Value.llvmBitWidth());
+        }
+    case IrPtr:
+        return "TCGv_ptr";
+    case IrPtrToVector:
+        return "TCGv_ptr";
+    case IrLabel:
+        return "TCGLabel *";
+    default:
+        abort();
+    }
+}
+
+static StringRef mapCPredicate(const CmpInst::Predicate &Pred) {
+    switch (Pred) {
+    case CmpInst::ICMP_EQ:
+        return "==";
+    case CmpInst::ICMP_NE:
+        return "!=";
+    case CmpInst::ICMP_UGT:
+        return ">";
+    case CmpInst::ICMP_UGE:
+        return ">=";
+    case CmpInst::ICMP_ULT:
+        return "<";
+    case CmpInst::ICMP_ULE:
+        return "<=";
+    case CmpInst::ICMP_SGT:
+        return ">";
+    case CmpInst::ICMP_SGE:
+        return ">=";
+    case CmpInst::ICMP_SLT:
+        return "<";
+    case CmpInst::ICMP_SLE:
+        return "<=";
+    default:
+        abort();
+    }
+}
+
+static bool predicateNeedsSignCast(const CmpInst::Predicate &Pred) {
+    switch (Pred) {
+    case CmpInst::ICMP_EQ:
+    case CmpInst::ICMP_NE:
+    case CmpInst::ICMP_UGT:
+    case CmpInst::ICMP_UGE:
+    case CmpInst::ICMP_ULT:
+    case CmpInst::ICMP_ULE:
+        return false;
+    case CmpInst::ICMP_SGT:
+    case CmpInst::ICMP_SGE:
+    case CmpInst::ICMP_SLT:
+    case CmpInst::ICMP_SLE:
+        return true;
+    default:
+        abort();
+    }
+}
+
+static StringRef mapPredicate(const CmpInst::Predicate &Pred) {
+    switch (Pred) {
+    case CmpInst::ICMP_EQ:
+        return "TCG_COND_EQ";
+    case CmpInst::ICMP_NE:
+        return "TCG_COND_NE";
+    case CmpInst::ICMP_UGT:
+        return "TCG_COND_GTU";
+    case CmpInst::ICMP_UGE:
+        return "TCG_COND_GEU";
+    case CmpInst::ICMP_ULT:
+        return "TCG_COND_LTU";
+    case CmpInst::ICMP_ULE:
+        return "TCG_COND_LEU";
+    case CmpInst::ICMP_SGT:
+        return "TCG_COND_GT";
+    case CmpInst::ICMP_SGE:
+        return "TCG_COND_GE";
+    case CmpInst::ICMP_SLT:
+        return "TCG_COND_LT";
+    case CmpInst::ICMP_SLE:
+        return "TCG_COND_LE";
+    default:
+        abort();
+    }
+}
+
+// Prints the name of the TCG operation corresponding to `Opcode`.
+static void printBinOp(raw_ostream &OS, const Instruction::BinaryOps &Opcode,
+                       const TcgV &Lhs, const TcgV &Rhs) {
+    const bool IsImmediate =
+        (Lhs.Kind == IrImmediate or Rhs.Kind == IrImmediate);
+    // Only `add` has `_ptr` variant.
+    const bool IsPtr = (Opcode == Instruction::Add and
+                        (Lhs.Kind == IrPtr or Rhs.Kind == IrPtr));
+    assert(IsImmediate or Lhs.tcgBitWidth() == Rhs.tcgBitWidth());
+    // Check for valid boolean operations if operating on a boolean
+    if (Lhs.llvmBitWidth() == 1) {
+        assert(Rhs.llvmBitWidth() == 1);
+        switch (Opcode) {
+        case Instruction::And:
+        case Instruction::Or:
+        case Instruction::Xor:
+            break;
+        default:
+            abort();
+        }
+    }
+
+    switch (Opcode) {
+    case Instruction::Add:
+        OS << "tcg_gen_add";
+        break;
+    case Instruction::Sub:
+        OS << "tcg_gen_sub";
+        break;
+    case Instruction::And:
+        OS << "tcg_gen_and";
+        break;
+    case Instruction::Or:
+        OS << "tcg_gen_or";
+        break;
+    case Instruction::Xor:
+        OS << "tcg_gen_xor";
+        break;
+    case Instruction::Mul:
+        OS << "tcg_gen_mul";
+        break;
+    case Instruction::UDiv:
+        OS << "tcg_gen_divu";
+        break;
+    case Instruction::SDiv:
+        OS << "tcg_gen_div";
+        break;
+    case Instruction::AShr:
+        OS << "tcg_gen_sar";
+        break;
+    case Instruction::LShr:
+        OS << "tcg_gen_shr";
+        break;
+    case Instruction::Shl:
+        OS << "tcg_gen_shl";
+        break;
+    default:
+        abort();
+    }
+
+    if (IsImmediate) {
+        OS << "i";
+    }
+
+    if (IsPtr) {
+        OS << "_ptr";
+    } else {
+        OS << "_i" << Lhs.tcgBitWidth();
+    }
+}
+
+static StringRef mapVecBinOpSuffix(const Instruction::BinaryOps &Opcode,
+                                   const TcgV &Lhs, const TcgV &Rhs) {
+    const bool IsShift = Opcode == Instruction::Shl or
+                         Opcode == Instruction::LShr or
+                         Opcode == Instruction::AShr;
+    switch (Rhs.Kind) {
+    case IrPtrToVector:
+        return (IsShift) ? "v" : "";
+    case IrValue:
+        return "s";
+    case IrImmediate:
+        return "i";
+    default:
+        abort();
+    }
+}
+
+static StringRef mapVecBinOp(const Instruction::BinaryOps &Opcode) {
+    switch (Opcode) {
+    case Instruction::Add:
+        return "add";
+    case Instruction::Sub:
+        return "sub";
+    case Instruction::Mul:
+        return "mul";
+    case Instruction::And:
+        return "and";
+    case Instruction::Or:
+        return "or";
+    case Instruction::Xor:
+        return "xor";
+    case Instruction::Shl:
+        return "shl";
+    case Instruction::LShr:
+        return "shr";
+    case Instruction::AShr:
+        return "sar";
+    default:
+        abort();
+    }
+}
+
+void TcgEmitter::defineNewTemp(const TcgV &Tcg) {
+    assert(!Tcg.isSet(ConstantExpression));
+    if (Tcg.Kind == IrPtrToVector and !EmittedVectorMem) {
+        EmittedVectorMem = true;
+        Out << "VectorMem mem = {0};\n";
+    }
+    Out << getType(Tcg) << " " << Tcg << " = ";
+    switch (Tcg.Kind) {
+    case IrValue:
+        Out << "tcg_temp_new_i" << Tcg.tcgBitWidth() << "();\n";
+        break;
+    case IrPtr:
+        Out << "tcg_temp_new_ptr();\n";
+        break;
+    case IrPtrToVector:
+        // Must match the offset calculation in the emitted `temp_new_gvec()`.
+        AllocatedVectorMemory =
+            alignTo(AllocatedVectorMemory, Tcg.vecSize().bytes()) +
+            Tcg.vecSize().bytes();
+        Out << "temp_new_gvec(&mem, " << Tcg.vecSize().bytes() << ");\n";
+        break;
+    case IrLabel:
+        Out << "gen_new_label();\n";
+        break;
+    default:
+        return;
+    }
+}
+
+void TcgEmitter::defineExpression(const TcgV &Tcg, const StringRef Rhs) {
+    assert(!Tcg.isSet(ConstantExpression));
+    if (Tcg.Kind == IrPtrToVector and !EmittedVectorMem) {
+        EmittedVectorMem = true;
+        Out << "VectorMem mem = {0};\n";
+    }
+    Out << getType(Tcg) << " " << Tcg << " = " << Rhs << ";\n";
+}
+
+TcgV TcgEmitter::signExtendToTcgSize(const TcgV &V) {
+    // Skip sign extension if unnecessary.
+    if ((V.Kind != IrValue and V.Kind != IrImmediate) or
+        V.llvmBitWidth() == V.tcgBitWidth()) {
+        return V;
+    }
+
+    const ValueSize Size = V.intSize();
+    const ValueSize Full = {Size.TcgBitWidth,
+                            (AllowedLlvmSize)Size.TcgBitWidth};
+    assert(Size.LlvmBitWidth != I1);
+    if (V.Kind == IrImmediate) {
+        return C.extend(Signed, V, Full);
+    } else {
+        TcgV Ext = TcgV::makeTemp(Full, IrValue);
+        defineNewTemp(Ext);
+        genExts(Ext, V);
+        return Ext;
+    }
+}
+
+//
+// Branching ops.
+//
+
+void TcgEmitter::genSetLabel(const TcgV &L) {
+    assert(L.Kind == IrLabel);
+    Out << "gen_set_label(" << L << ");\n";
+}
+
+void TcgEmitter::genBr(const TcgV &L) {
+    assert(L.Kind == IrLabel);
+    emitCallStatement("tcg_gen_br", {L});
+}
+
+void TcgEmitter::genBrcond(const CmpInst::Predicate &Pred, const TcgV &Lhs,
+                           const TcgV &Rhs, const TcgV &Label) {
+    assertKinds({{Lhs, IrValue | IrImmediate},
+                 {Rhs, IrValue | IrImmediate},
+                 {Label, IrLabel}});
+    emitCallTcgStatement("tcg_gen_brcond", Rhs.Kind, Lhs.tcgBitWidth(),
+                         {TcgV::makeImmediate(mapPredicate(Pred), {T32, I32}),
+                          C.materialize(Lhs), Rhs, Label});
+}
+
+//
+// Scalar extension, truncation, and bit ops.
+//
+
+void TcgEmitter::genExts(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrValue}});
+    emitCallTcgStatement(Twine("tcg_gen_ext") + Twine(Src.llvmBitWidth()) + "s",
+                         IrValue, Dst.tcgBitWidth(), {Dst, Src});
+}
+
+void TcgEmitter::genExtI32I64(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrValue}});
+    emitCallStatement("tcg_gen_ext_i32_i64", {Dst, Src});
+}
+
+void TcgEmitter::genExtrlI64I32(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrValue}});
+    emitCallStatement("tcg_gen_extrl_i64_i32", {Dst, Src});
+}
+
+void TcgEmitter::genExtuI32I64(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrValue}});
+    emitCallStatement("tcg_gen_extu_i32_i64", {Dst, Src});
+}
+
+void TcgEmitter::genExtrhI64I32(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrValue}});
+    emitCallStatement("tcg_gen_extrh_i64_i32", {Dst, Src});
+}
+
+void TcgEmitter::genExtract(Signedness S, const TcgV &Dst, const TcgV &Src,
+                            const TcgV &Offset, const TcgV &Length) {
+    assertKinds({{Dst, IrValue},
+                 {Src, IrValue | IrImmediate},
+                 {Offset, IrImmediate},
+                 {Length, IrImmediate}});
+    assert(Dst.tcgBitWidth() == Src.tcgBitWidth());
+    const char *SignStr = (S == Signed) ? "s" : "";
+    Out << "if (" << Length << " > 0) {\n";
+    Out << "tcg_gen_" << SignStr << "extract_i" << Dst.tcgBitWidth() << "(";
+    printArgList(Out, {Dst, C.materialize(Src), Offset, Length});
+    Out << ");\n";
+    Out << "}\n";
+}
+
+void TcgEmitter::genExtract(Signedness S, const TcgV &Dst, const TcgV &Src,
+                            size_t Offset, size_t Length) {
+    genExtract(S, Dst, Src,
+               TcgV::makeImmediate(SB.save(Twine(Offset)), Dst.intSize()),
+               TcgV::makeImmediate(SB.save(Twine(Length)), Dst.intSize()));
+}
+
+void TcgEmitter::genDeposit(const TcgV &Dst, const TcgV &Into,
+                            const TcgV &Offset, const TcgV &Length,
+                            const TcgV &From) {
+    assertKinds({{Dst, IrValue},
+                 {Into, IrValue | IrImmediate},
+                 {From, IrValue | IrImmediate},
+                 {Offset, IrImmediate},
+                 {Length, IrImmediate}});
+    assert(Dst.tcgBitWidth() == Into.tcgBitWidth());
+    assert(Dst.tcgBitWidth() == From.tcgBitWidth());
+    Out << "if (" << Length << " > 0) {\n";
+    Out << "tcg_gen_deposit_i" << Dst.tcgBitWidth() << "(";
+    printArgList(
+        Out, {Dst, C.materialize(Into), C.materialize(From), Offset, Length});
+    Out << ");\n";
+    Out << "}\n";
+}
+
+//
+// Type conversion ops.
+//
+
+void TcgEmitter::genPtrToValue(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrPtr}});
+    if (Dst.tcgBitWidth() == 64) {
+        emitCallStatement("tcg_gen_ext_ptr_i64", {Dst, Src});
+    } else {
+        emitCallStatement("tcg_gen_trunc_ptr_i32", {Dst, Src});
+    }
+}
+
+void TcgEmitter::genValueToPtr(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrPtr}, {Src, IrValue}});
+    if (Src.tcgBitWidth() == 64) {
+        emitCallStatement("tcg_gen_trunc_i64_ptr", {Dst, Src});
+    } else {
+        emitCallStatement("tcg_gen_trunc_i32_ptr", {Dst, Src});
+    }
+}
+
+//
+// Scalar mov ops.
+//
+
+void TcgEmitter::genConcat(const TcgV &Dst, const TcgV &Src0,
+                           const TcgV &Src1) {
+    assertKinds({{Dst, IrValue}, {Src0, IrValue}, {Src1, IrValue}});
+    emitCallStatement("tcg_gen_concat_i32_i64", {Dst, Src0, Src1});
+}
+
+void TcgEmitter::genMov(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrValue | IrImmediate}});
+    emitCallTcgStatement("tcg_gen_mov", Src.Kind, Dst.tcgBitWidth(),
+                         {Dst, Src});
+}
+
+void TcgEmitter::genMovPtr(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrPtr}, {Src, IrPtr}});
+    emitCallStatement("tcg_gen_mov_ptr", {Dst, Src});
+}
+
+//
+// Scalar conditional ops.
+//
+
+void TcgEmitter::genMovcond(const CmpInst::Predicate &Pred, const TcgV &Dst,
+                            const TcgV &Lhs, const TcgV &Rhs, const TcgV &True,
+                            const TcgV &False) {
+    TcgV ExtLhs = Lhs;
+    TcgV ExtRhs = Rhs;
+    if (CmpInst::isSigned(Pred)) {
+        ExtLhs = signExtendToTcgSize(Lhs);
+        ExtRhs = signExtendToTcgSize(Rhs);
+    }
+    emitCallTcgStatement("tcg_gen_movcond", IrValue, Dst.tcgBitWidth(),
+                         {TcgV::makeImmediate(mapPredicate(Pred), {T32, I32}),
+                          Dst, C.materialize(ExtLhs), C.materialize(ExtRhs),
+                          C.materialize(True), C.materialize(False)});
+}
+
+void TcgEmitter::genSetcond(const CmpInst::Predicate &Pred, const TcgV &Dst,
+                            const TcgV &Lhs, const TcgV &Rhs) {
+    assertKinds({{Dst, IrValue}, {Lhs, IrValue}, {Rhs, IrValue | IrImmediate}});
+    emitCallTcgStatement(
+        "tcg_gen_setcond", Rhs.Kind, Dst.tcgBitWidth(),
+        {TcgV::makeImmediate(mapPredicate(Pred), {T32, I32}), Dst, Lhs, Rhs});
+}
+
+//
+// Scalar binary ops.
+//
+
+void TcgEmitter::genAddPtr(const TcgV &Dst, const TcgV &Ptr,
+                           const TcgV &Offset) {
+    assertKinds({{Dst, IrPtr}, {Ptr, IrPtr}});
+    switch (Offset.Kind) {
+    case IrPtrToVector: {
+        // A bit opaque but the first addition expands into `base + offset`
+        // since `Offset` is of vector type.
+        emitCallStatement("tcg_gen_addi_ptr", {Dst, Offset});
+        emitCallStatement("tcg_gen_add_ptr", {Dst, Dst, Ptr});
+    } break;
+    case IrImmediate: {
+        emitCallStatement("tcg_gen_addi_ptr", {Dst, Ptr, Offset});
+    } break;
+    case IrPtr: {
+        emitCallStatement("tcg_gen_add_ptr", {Dst, Ptr, Offset});
+    } break;
+    case IrValue: {
+        auto OffsetPtr = TcgV::makeTemp({}, IrPtr);
+        defineNewTemp(OffsetPtr);
+        genValueToPtr(OffsetPtr, Offset);
+        emitCallStatement("tcg_gen_add_ptr", {Dst, Ptr, OffsetPtr});
+    } break;
+    default:
+        abort();
+    }
+}
+
+void TcgEmitter::genBinOp(const TcgV &Dst, const Instruction::BinaryOps Opcode,
+                          const TcgV &Lhs, const TcgV &Rhs) {
+    printBinOp(Out, Opcode, Lhs, Rhs);
+    Out << '(';
+    printArgList(Out, {Dst, Lhs, Rhs});
+    Out << ");\n";
+}
+
+void TcgEmitter::genUnsignedSatSub(const TcgV &Dst, const TcgV &Lhs,
+                                   const TcgV &Rhs) {
+    assertKinds({{Dst, IrValue}, {Lhs, IrValue}, {Rhs, IrValue}});
+    emitCallTcgStatement("tcg_gen_ussub", IrValue, Dst.tcgBitWidth(),
+                         {Dst, Lhs, Rhs});
+}
+
+void TcgEmitter::genFunnelShl(const TcgV &Dst, const TcgV &Hi, const TcgV &Lo,
+                              const TcgV &Shift) {
+    assertKinds({{Dst, IrValue},
+                 {Lo, IrValue | IrImmediate},
+                 {Hi, IrValue | IrImmediate},
+                 {Shift, IrImmediate}});
+    auto Size = TcgV::makeImmediate(
+        SB.format("{0} - ({1} % {0})", Dst.tcgBitWidth(), Shift), {T32, I32});
+    emitCallTcgStatement("tcg_gen_extract2", IrValue, Dst.tcgBitWidth(),
+                         {Dst, C.materialize(Lo), C.materialize(Hi), Size});
+}
+
+//
+// Memory ops.
+//
+
+void TcgEmitter::genGuestLoad(const TcgV &Dst, const TcgV &Ptr, MemOp MO) {
+    assertKinds({{Dst, IrValue}, {Ptr, IrValue | IrImmediate}});
+    Out << "tcg_gen_qemu_ld_i" << Dst.tcgBitWidth() << "(" << Dst << ", "
+        << C.materialize(Ptr) << ", " << mmuindex() << ", " << MO << ");\n";
+}
+
+void TcgEmitter::genGuestStore(const TcgV &Ptr, const TcgV &Src, MemOp MO) {
+    assertKinds({{Ptr, IrValue | IrImmediate}, {Src, IrValue | IrImmediate}});
+    Out << "tcg_gen_qemu_st_i" << Src.tcgBitWidth() << "(" << C.materialize(Src)
+        << ", " << C.materialize(Ptr) << ", " << mmuindex() << ", " << MO
+        << ");\n";
+}
+
+void TcgEmitter::genHostLoad(const TcgV &Dst, const TcgV &Ptr,
+                             const TcgV &Offset) {
+    assertKinds({{Dst, IrValue}, {Ptr, IrPtr}});
+    const size_t LlvmSize = Dst.llvmBitWidth();
+    const size_t TcgSize = Dst.tcgBitWidth();
+    Out << "tcg_gen_ld";
+    if (LlvmSize < TcgSize) {
+        Out << LlvmSize << "u";
+    }
+    Out << "_i" << TcgSize << "(" << Dst << ", " << Ptr << ", " << Offset
+        << ");\n";
+}
+
+void TcgEmitter::genHostLoadFromVec(const TcgV &Dst, const TcgV &Vec) {
+    genHostLoad(Dst, C.vectorBasePtr(Vec), C.vectorOffset(Vec));
+}
+
+void TcgEmitter::genHostStore(const TcgV &Ptr, const TcgV &Src,
+                              const TcgV &Offset) {
+    assertKinds({{Ptr, IrPtr}, {Src, IrValue | IrImmediate}});
+    const size_t LlvmSize = Src.llvmBitWidth();
+    const size_t TcgSize = Src.tcgBitWidth();
+    Out << "tcg_gen_st";
+    if (LlvmSize < TcgSize) {
+        Out << LlvmSize;
+    }
+    Out << "_i" << TcgSize << "(" << C.materialize(Src) << ", " << Ptr << ", "
+        << Offset << ");\n";
+}
+
+void TcgEmitter::genHostStoreToVec(const TcgV &Vec, const TcgV &Src) {
+    genHostStore(C.vectorBasePtr(Vec), Src, C.vectorOffset(Vec));
+}
+
+//
+// Scalar bit ops.
+//
+
+void TcgEmitter::genBitreverse(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrValue}});
+    genCallHelper(Twine("bitreverse") + Twine(Dst.tcgBitWidth()) + "_i" +
+                      Twine(Src.tcgBitWidth()),
+                  {Dst, Src});
+}
+
+void TcgEmitter::genCountLeadingZeros(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrValue}});
+    assert(Dst.tcgBitWidth() == Src.tcgBitWidth());
+    Out << "tcg_gen_clzi_i" << Dst.tcgBitWidth() << "(" << Dst << ", " << Src
+        << ", " << Src.tcgBitWidth() << ");\n";
+}
+
+void TcgEmitter::genCountTrailingZeros(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrValue}});
+    assert(Dst.tcgBitWidth() == Src.tcgBitWidth());
+    Out << "tcg_gen_ctzi_i" << Dst.tcgBitWidth() << "(" << Dst << ", " << Src
+        << ", " << Src.tcgBitWidth() << ");\n";
+}
+
+void TcgEmitter::genCountOnes(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrValue}});
+    emitCallTcgStatement("tcg_gen_ctpop", IrValue, Dst.tcgBitWidth(),
+                         {Dst, Src});
+}
+
+void TcgEmitter::genByteswap(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrValue}, {Src, IrValue}});
+    assert(Dst.tcgBitWidth() == Src.tcgBitWidth());
+    Out << "tcg_gen_bswap" << Dst.llvmBitWidth() << "_i" << Src.tcgBitWidth()
+        << "(" << Dst << ", " << Src << ");\n";
+}
+
+//
+// Vector or scalar unary ops.
+//
+
+void TcgEmitter::genAbs(const TcgV &Dst, const TcgV &Src) {
+    assertKinds(
+        {{Dst, IrValue | IrPtrToVector}, {Src, IrValue | IrPtrToVector}});
+    switch (Dst.Kind) {
+    case IrValue: {
+        emitCallStatement("tcg_gen_abs_i" + Twine(Src.tcgBitWidth()),
+                          {Dst, Src});
+    } break;
+    case IrPtrToVector: {
+        genVecCall("abs", {Dst, Src}, Src.vecSize(), Dst.vecSize());
+    } break;
+    default:
+        abort();
+    }
+}
+
+//
+// Vector or scalar binary ops.
+//
+
+void TcgEmitter::genVecOrScalarBinOp(StringRef Op, const TcgV &Dst,
+                                     const TcgV &Lhs, const TcgV &Rhs) {
+    assertKinds({{Dst, IrValue | IrPtrToVector},
+                 {Lhs, IrValue | IrPtrToVector | IrImmediate},
+                 {Rhs, IrValue | IrPtrToVector | IrImmediate}});
+    switch (Dst.Kind) {
+    case IrValue: {
+        Out << "tcg_gen_" << Op << "_i" << Dst.tcgBitWidth() << "(";
+        printArgList(Out, {Dst, C.materialize(Lhs), C.materialize(Rhs)});
+        Out << ");\n";
+    } break;
+    case IrPtrToVector: {
+        genVecCall(Op, {Dst, Lhs, Rhs}, Lhs.vecSize(), Lhs.vecSize());
+    } break;
+    default:
+        abort();
+    }
+}
+
+void TcgEmitter::genSignedMax(const TcgV &Dst, const TcgV &Lhs,
+                              const TcgV &Rhs) {
+    genVecOrScalarBinOp("smax", Dst, Lhs, Rhs);
+}
+
+void TcgEmitter::genUnsignedMax(const TcgV &Dst, const TcgV &Lhs,
+                                const TcgV &Rhs) {
+    genVecOrScalarBinOp("umax", Dst, Lhs, Rhs);
+}
+
+void TcgEmitter::genSignedMin(const TcgV &Dst, const TcgV &Lhs,
+                              const TcgV &Rhs) {
+    genVecOrScalarBinOp("smin", Dst, Lhs, Rhs);
+}
+
+void TcgEmitter::genUnsignedMin(const TcgV &Dst, const TcgV &Lhs,
+                                const TcgV &Rhs) {
+    genVecOrScalarBinOp("umin", Dst, Lhs, Rhs);
+}
+
+//
+// Vector binary ops.
+//
+
+void TcgEmitter::genVecBinOp(const Instruction::BinaryOps Opcode,
+                             const TcgV &Dst, const TcgV &Lhs,
+                             const TcgV &Rhs) {
+    StringRef Op = mapVecBinOp(Opcode);
+    StringRef Suffix = mapVecBinOpSuffix(Opcode, Lhs, Rhs);
+    const VectorSize Size = Lhs.vecSize();
+    genVecCall(Twine(Op) + Suffix, {Dst, Lhs, Rhs}, Size, Size);
+}
+
+void TcgEmitter::genVecSignedSatAdd(const TcgV &Dst, const TcgV &Lhs,
+                                    const TcgV &Rhs) {
+    genVecCall("ssadd", {Dst, Lhs, Rhs}, Lhs.vecSize(), Lhs.vecSize());
+}
+
+void TcgEmitter::genVecSignedSatSub(const TcgV &Dst, const TcgV &Lhs,
+                                    const TcgV &Rhs) {
+    genVecCall("sssub", {Dst, Lhs, Rhs}, Lhs.vecSize(), Lhs.vecSize());
+}
+
+void TcgEmitter::genVecUnsignedSatSub(const TcgV &Dst, const TcgV &Lhs,
+                                      const TcgV &Rhs) {
+    genVecCall("ussub", {Dst, Lhs, Rhs}, Lhs.vecSize(), Lhs.vecSize());
+}
+
+void TcgEmitter::genVecMemcpy(const TcgV &Dst, const TcgV &Src,
+                              const TcgV &Size) {
+    Out << "tcg_gen_gvec_mov_var(MO_8"
+        << ", " << Dst << ", " << getVectorOffset(Dst) << ", " << Src << ", "
+        << getVectorOffset(Src) << ", " << Size << ", " << Size << ");\n";
+}
+
+void TcgEmitter::genVecMemset(const TcgV &Dst, const TcgV &Src,
+                              const TcgV &Size) {
+    assertKinds({{Dst, IrPtrToVector},
+                 {Src, IrValue | IrImmediate},
+                 {Size, IrImmediate}});
+    switch (Src.Kind) {
+    case IrValue:
+        Out << "tcg_gen_gvec_dup_i" << Src.tcgBitWidth() << "_var";
+        break;
+    case IrImmediate:
+        Out << "tcg_gen_gvec_dup_imm_var";
+        break;
+    default:
+        abort();
+    }
+    Out << "(MO_" << Src.llvmBitWidth() << ", " << Dst << ", "
+        << getVectorOffset(Dst) << ", " << Size << ", " << Size << ", " << Src
+        << ");\n";
+    // Track number of vector operations
+    ++NumVectorInstructions;
+}
+
+//
+// Vector unary ops.
+//
+
+void TcgEmitter::genVecNot(const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrPtrToVector}, {Src, IrPtrToVector}});
+    genVecCall("not", {Dst, Src}, Dst.vecSize(), Dst.vecSize());
+}
+
+void TcgEmitter::genVecSplat(const TcgV &Dst, const TcgV &Src) {
+    const size_t Bytes = Dst.vecSize().bytes();
+    const auto Size = TcgV::makeImmediate(SB.save(Twine(Bytes)), {T64, I64});
+    genVecMemset(Dst, Src, Size);
+}
+
+void TcgEmitter::genVecReduce(const Instruction::BinaryOps Opcode,
+                              const TcgV &Dst, const TcgV &Vec) {
+    assertKinds({{Dst, IrValue}, {Vec, IrPtrToVector}});
+    VectorSize Size = Vec.vecSize();
+    const unsigned ElementBytes = Size.ElementBitWidth / 8;
+    assert(Dst.llvmBitWidth() == Size.ElementBitWidth);
+
+    // Fold upper onto lower half until 8 bytes remain (smallest gvec size).
+    TcgV Lo = Vec;
+    while (Size.bytes() > 8) {
+        Size.ElementCount /= 2;
+        Lo.Size.Vec = Size;
+        const TcgV Offset =
+            TcgV::makeImmediate(SB.save(Twine(Size.bytes())), {T32, I32});
+        genVecBinOp(Opcode, Lo, Lo, C.ptrAdd(Lo, Offset));
+    }
+
+    genHostLoadFromVec(Dst, Lo);
+
+    // Fold remaining elements using scalar operations.
+    if (Size.ElementCount >= 2) {
+        TcgV Elem = TcgV::makeTemp(Dst.intSize(), IrValue);
+        defineNewTemp(Elem);
+        for (unsigned I = 1; I < Size.ElementCount; ++I) {
+            const TcgV Offset = TcgV::makeImmediate(
+                SB.save(Twine(I * ElementBytes)), {T32, I32});
+            genHostLoadFromVec(Elem, C.ptrAdd(Lo, Offset));
+            genBinOp(Dst, Opcode, Dst, Elem);
+        }
+    }
+}
+
+void TcgEmitter::genVecArrSplat(const TcgV &Dst, const TcgV &Src) {
+    assert(Src.isSet(ConstantExpression));
+    const VectorSize SrcSize = Src.vecSize();
+    const VectorSize DstSize = Dst.vecSize();
+    // NOTE: We are emitting static constant arrays of `uint64_t[]` with the
+    // purpose of initializing vectors to these constants using
+    // `tcg_gen_gvec_mov_var()`.  This should be equivalent to a vectorized load
+    // from a constant pointer into the read-only section of the binary, into a
+    // guest vector.  If this is problematic we'll have resort to adding
+    // constant vector storage to `env` if needed.
+    assert(SrcSize.ElementBitWidth == I64);
+    Out << "static const uint64_t " << Dst << "_data[] = " << Src << ";\n";
+    Out << "tcg_gen_gvec_mov_var(MO_" << (int)SrcSize.ElementBitWidth << ", "
+        << Dst << ", " << getVectorOffset(Dst) << ", tcg_constant_ptr(" << Dst
+        << "_data), 0, " << SrcSize.bytes() << ", " << DstSize.bytes()
+        << ");\n";
+    // Track number of vector operations
+    ++NumVectorInstructions;
+}
+
+//
+// Vector conditional ops.
+//
+
+void TcgEmitter::genVecBitsel(const TcgV &Dst, const TcgV &Cond,
+                              const TcgV &Lhs, const TcgV &Rhs) {
+    assertKinds({{Dst, IrPtrToVector},
+                 {Cond, IrPtrToVector},
+                 {Lhs, IrPtrToVector},
+                 {Rhs, IrPtrToVector}});
+    genVecCall("bitsel", {Dst, Cond, Lhs, Rhs}, Lhs.vecSize(), Lhs.vecSize());
+}
+
+void TcgEmitter::genVecCmp(const TcgV &Dst, const CmpInst::Predicate &Pred,
+                           const TcgV &Lhs, const TcgV &Rhs) {
+    assertKinds(
+        {{Dst, IrPtrToVector}, {Lhs, IrPtrToVector}, {Rhs, IrPtrToVector}});
+    // NOTE: Return type of a LLVM vector compare is `<128 x i1>`, here the
+    // operand type is taken as the return type similar to how `icmp` is
+    // mapped.
+    const VectorSize Size = Lhs.vecSize();
+    Out << "tcg_gen_gvec_cmp_var(" << mapPredicate(Pred) << ", " << "MO_"
+        << (int)Size.ElementBitWidth << ", " << Dst << ", "
+        << getVectorOffset(Dst) << ", " << Lhs << ", " << getVectorOffset(Lhs)
+        << ", " << Rhs << ", " << getVectorOffset(Rhs) << ", " << Size.bytes()
+        << ", " << Size.bytes() << ");\n";
+    // Track number of vector operations
+    ++NumVectorInstructions;
+}
+
+//
+// Vector element size-changing ops.
+//
+
+void TcgEmitter::genVecSizeChange(StringRef Name, uint8_t DstElementBits,
+                                  const TcgV &Dst, const TcgV &Src) {
+    assertKinds({{Dst, IrPtrToVector}, {Src, IrPtrToVector}});
+    const VectorSize Size = Src.vecSize();
+    Out << "gen_vec_" << Name << "_" << (int)Size.ElementBitWidth << "_"
+        << (int)DstElementBits << "(" << Dst << ", " << getVectorOffset(Dst)
+        << ", " << Src << ", " << getVectorOffset(Src) << ", " << Size.bytes()
+        << ");\n";
+    // Track number of vector operations
+    ++NumVectorInstructions;
+    // Indicates definitions of gen_helper_vec_[zext|trunc_sext] need to be
+    // emitted.
+    NeedVectorSizeChangeOps = true;
+}
+
+void TcgEmitter::genVecTrunc(uint8_t DstElementBits, const TcgV &Dst,
+                             const TcgV &Src) {
+    genVecSizeChange("trunc", DstElementBits, Dst, Src);
+}
+
+void TcgEmitter::genVecSext(uint8_t DstElementBits, const TcgV &Dst,
+                            const TcgV &Src) {
+    genVecSizeChange("sext", DstElementBits, Dst, Src);
+}
+
+void TcgEmitter::genVecZext(uint8_t DstElementBits, const TcgV &Dst,
+                            const TcgV &Src) {
+    genVecSizeChange("zext", DstElementBits, Dst, Src);
+}
+
+TcgV CEmitter::globalArrayAccess(const TcgGlobal &Global, const TcgV &Index) {
+    StringRef Expr = SB.format("{0}[{1}]", Global.Code, Index);
+    auto Size = *ValueSize::fromBitWidth(Global.Size);
+    return TcgV::makeConstantExpression(Expr, Size, IrValue);
+}
+
+TcgV CEmitter::globalAccess(const TcgGlobal &Global) {
+    auto Size = *ValueSize::fromBitWidth(Global.Size);
+    return TcgV::makeConstantExpression(Global.Code, Size, IrValue);
+}
+
+TcgV CEmitter::vectorBasePtr(const TcgV &Vec) {
+    assert(Vec.Kind == IrPtrToVector);
+    TcgV Dst = Vec;
+    Dst.Kind = IrPtr;
+    Dst.Name = getName(SB, Vec);
+    return Dst;
+}
+
+TcgV CEmitter::materialize(const TcgV &V) {
+    if (V.Kind != IrImmediate) {
+        return V;
+    }
+    TcgV M = V;
+    M.Kind = IrValue;
+    M.Flags |= ConstantExpression;
+    M.Name = SB.format("tcg_constant_i{0}({1})", V.tcgBitWidth(), V);
+    return M;
+}
+
+TcgV CEmitter::vectorOffset(const TcgV &Vec) {
+    return TcgV::makeImmediate(getVectorOffset(Vec), {T32, I32});
+}
+
+TcgV CEmitter::ptrAdd(const TcgV &Ptr, const TcgV &Offset) {
+    assert(Offset.Kind == IrImmediate);
+    switch (Ptr.Kind) {
+    case IrImmediate: {
+        StringRef Expr = SB.format("(uint{0}_t *) ((uintptr_t) {1} + {2})",
+                                   Ptr.tcgBitWidth(), Ptr, Offset);
+        return TcgV::makeImmediate(Expr, Ptr.intSize());
+    };
+    case IrPtrToVector: {
+        StringStream Expr(SB);
+        if (!Ptr.VectorOffset.empty()) {
+            Expr << Ptr.VectorOffset << " + ";
+        }
+        Expr << Offset;
+        TcgV Dst = Ptr;
+        Dst.VectorOffset = Expr.ref();
+        Dst.Name = getName(SB, Ptr);
+        Dst.Flags |= ConstantExpression;
+        return Dst;
+    };
+    default:
+        abort();
+    }
+}
+
+TcgV CEmitter::ternary(const TcgV &Cond, const TcgV &True, const TcgV &False) {
+    assert(Cond.Kind == IrImmediate);
+    StringRef Expr = SB.format("({0} ? {1} : {2})", Cond, True, False);
+    if (True.Kind == IrImmediate) {
+        return TcgV::makeImmediate(Expr, True.intSize());
+    } else {
+        return TcgV::makeConstantExpression(Expr, True.intSize(), True.Kind);
+    }
+}
+
+TcgV CEmitter::deref(const TcgV &Ptr, ValueSize Size) {
+    assert(Ptr.Kind == IrImmediate);
+    return TcgV::makeImmediate(SB.format("*{0}", Ptr), Size);
+}
+
+TcgV CEmitter::compare(const CmpInst::Predicate &Pred, const TcgV &Lhs,
+                       const TcgV &Rhs) {
+    assert(Lhs.Kind == IrImmediate and Rhs.Kind == IrImmediate);
+    // Be extra careful with casts to avoid C integer promotion rules
+    // accidentally turning an unsigned comparions into a signed one.
+    const bool NeedsCast =
+        !CmpInst::isEquality(Pred) and Lhs.llvmBitWidth() != I1;
+    const Signedness S = predicateNeedsSignCast(Pred) ? Signed : Unsigned;
+    StringStream SS(SB);
+    SS << "(";
+    if (NeedsCast) {
+        SS << IntCast{S, Lhs.llvmBitWidth()};
+    }
+    SS << Lhs << " " << mapCPredicate(Pred) << " ";
+    if (NeedsCast) {
+        SS << IntCast{S, Rhs.llvmBitWidth()};
+    }
+    SS << Rhs << ")";
+    return TcgV::makeImmediate(SS.ref(), Lhs.intSize());
+}
+
+TcgV CEmitter::extend(Signedness S, const TcgV &V, ValueSize Size) {
+    assert(V.Kind == IrImmediate or
+           (V.isSet(ConstantExpression) and V.Kind == IrValue));
+    // The outer cast needs to be unsigned to handle narrow sign extensions,
+    // e.g. from `u8` to `u16` we emit `(uint16_t)(int8_t) ...`.  This avoids C
+    // integer promotion rules accidentally widening the extension to 32 bits.
+    StringRef Expr =
+        SB.format("(({0})({1}){2})", intType(Unsigned, Size.LlvmBitWidth),
+                  intType(S, V.llvmBitWidth()), V);
+    return TcgV::makeImmediate(Expr, Size);
+}
+
+TcgV CEmitter::trunc(const TcgV &V, ValueSize Size) {
+    assert(V.Kind == IrImmediate or
+           (V.isSet(ConstantExpression) and V.Kind == IrValue));
+    StringRef Expr =
+        SB.format("(({0}){1})", intType(Unsigned, Size.LlvmBitWidth), V);
+    return TcgV::makeImmediate(Expr, Size);
+}
+
+// Return a `TcgV` containing a C binary operation `Lhs [op] Rhs` with optional
+// casts for `Lhs` and `Rhs.  Copy C integer promotion rules for picking return
+// signedness and size.
+TcgV CEmitter::binop(Instruction::BinaryOps Opcode, const TcgV &Lhs,
+                     const TcgV &Rhs) {
+    assert(Lhs.Kind == IrImmediate and Rhs.Kind == IrImmediate);
+    StringStream SS(SB);
+    ValueSize LargestSize = (Lhs.llvmBitWidth() > Rhs.llvmBitWidth())
+                                ? Lhs.intSize()
+                                : Rhs.intSize();
+
+    StringRef Op;
+    Signedness CastLhs = Unknown;
+    Signedness CastRhs = Unknown;
+    switch (Opcode) {
+    case Instruction::Add:
+        Op = "+";
+        break;
+    case Instruction::And:
+        Op = "&";
+        break;
+    case Instruction::AShr:
+        CastLhs = Signed;
+        Op = ">>";
+        break;
+    case Instruction::LShr:
+        CastLhs = Unsigned;
+        Op = ">>";
+        break;
+    case Instruction::Shl:
+        Op = "<<";
+        break;
+    case Instruction::Mul:
+        Op = "*";
+        break;
+    case Instruction::UDiv:
+        CastLhs = Unsigned;
+        CastRhs = Unsigned;
+        Op = "/";
+        break;
+    case Instruction::SDiv:
+        CastLhs = Signed;
+        CastRhs = Signed;
+        Op = "/";
+        break;
+    case Instruction::Or:
+        Op = "|";
+        break;
+    case Instruction::Sub:
+        Op = "-";
+        break;
+    case Instruction::Xor:
+        Op = "^";
+        break;
+    default:
+        abort();
+    }
+
+    // For narrow integer types, force an unsigned result to avoid C integer
+    // promotion chenanigans.
+    if (LargestSize.LlvmBitWidth < I32) {
+        SS << IntCast{Unsigned, LargestSize.LlvmBitWidth};
+    }
+    SS << "(";
+    if (CastLhs != Unknown) {
+        SS << IntCast{CastLhs, Lhs.llvmBitWidth()};
+    }
+    SS << Lhs << " " << Op << " ";
+    if (CastRhs != Unknown) {
+        SS << IntCast{CastRhs, Rhs.llvmBitWidth()};
+    }
+    SS << Rhs << ")";
+
+    return TcgV::makeImmediate(SS.ref(), LargestSize);
+}
+
+void emitVectorMem(raw_ostream &Out, StringRef TempVectorBlock) {
+    Out << "\n/* Vector memory */\n";
+
+    Out << "typedef struct VectorMem {\n";
+    Out << "    uint32_t allocated;\n";
+    Out << "} VectorMem;\n\n";
+
+    Out << "static TCGv_ptr temp_new_gvec(VectorMem *mem, uint32_t size)\n";
+    Out << "{\n";
+    Out << "    uint32_t off = ROUND_UP(mem->allocated, size);\n";
+    Out << "    g_assert(off + size <= STRUCT_SIZEOF_FIELD(CPUArchState, "
+        << TempVectorBlock << "));\n";
+    Out << "    mem->allocated = off + size;\n";
+    Out << "    TCGv_ptr ptr = tcg_temp_new_ptr();\n";
+    Out << "    tcg_gen_addi_ptr(ptr, tcg_env, offsetof(CPUArchState, "
+        << TempVectorBlock << ") + off);\n";
+    Out << "    return ptr;\n";
+    Out << "}\n";
+}
+
+static void emitVectorSizeChangeHelper(raw_ostream &OutSource,
+                                       raw_ostream &OutHeader, StringRef Name,
+                                       Signedness Sign, int SrcSize,
+                                       int DstSize) {
+    SmallString<32> NameWithTypes;
+    (Twine("vec_") + Name + "_" + Twine(SrcSize) + "_" + Twine(DstSize))
+        .toVector(NameWithTypes);
+
+    // Emit helper declarations.
+    OutHeader << "DEF_HELPER_FLAGS_3(" << NameWithTypes
+              << ", TCG_CALL_NO_RWG, void, ptr, ptr, i32)\n";
+
+    // Emit helper definitions.
+    //
+    // Lane i of the source maps to lane i of the destination, both located
+    // through ind_*() so the target's vector layout is respected.  `size` is
+    // the size of the source vector in bytes.
+    const StringRef SrcTy = intType(Sign, SrcSize);
+    const StringRef DstTy = intType(Sign, DstSize);
+    OutSource << "void HELPER(" << NameWithTypes
+              << ")(void *d, void *a, uint32_t size)\n{\n";
+    OutSource << "const size_t n = size / sizeof(" << SrcTy << ");\n";
+    OutSource << "for (size_t i = 0; i < n; ++i) {\n";
+    OutSource << "((" << DstTy << " *) d)[ind_" << DstSize << "(i, n * sizeof("
+              << DstTy << "))] = ((" << SrcTy << " *) a)[ind_" << SrcSize
+              << "(i, size)];\n";
+    OutSource << "}\n";
+    OutSource << "}\n\n";
+
+    // Emit gen_vec_*() function invoking helper functions.
+    OutSource << "static inline void G_GNUC_UNUSED gen_" << NameWithTypes
+              << "(TCGv_ptr dbase, uint32_t dofs, TCGv_ptr abase, uint32_t "
+                 "aofs, uint32_t size)\n{\n";
+    OutSource << "TCGv_ptr d = tcg_temp_new_ptr();\n";
+    OutSource << "TCGv_ptr a = tcg_temp_new_ptr();\n";
+    OutSource << "tcg_gen_addi_ptr(d, dbase, dofs);\n";
+    OutSource << "tcg_gen_addi_ptr(a, abase, aofs);\n";
+    OutSource << "gen_helper_" << NameWithTypes
+              << "(d, a, tcg_constant_i32(size));\n";
+    OutSource << "}\n\n";
+}
+
+// Emit function for logical to target vector indexing.
+//
+// This must agree with the placement of lanes done by defineVectorConstants()
+// using VectorLayout::index[Lane|Block]().
+static void emitVectorIndex(raw_ostream &OutSource, const VectorLayout &VL,
+                            size_t LaneSize) {
+    OutSource << "static inline size_t G_GNUC_UNUSED ind_" << LaneSize
+              << "(size_t i, size_t vbytes)\n{\n";
+    if (VL.HostBigEndian ^ (VL.Lane0 == MostSignificant)) {
+        OutSource << "const size_t bbytes = MIN(vbytes, " << VL.BlockBytes
+                  << ");\n";
+        OutSource << "const size_t lanes_per_block = bbytes / " << LaneSize / 8
+                  << ";\n";
+        OutSource << "g_assert((lanes_per_block & (lanes_per_block - 1)) "
+                     "== 0);\n";
+        OutSource << "return i ^ (lanes_per_block - 1);\n";
+    } else {
+        OutSource << "return i;\n";
+    }
+    OutSource << "}\n\n";
+}
+
+// Emit vector-element size changing operations.  Sadly these need to be backed
+// by helper functions, which _really_ slow down functions using them, to the
+// point of making helper functions not worthwhile to translate.  Keep them for
+// better instruction support with a hope of finding a better solution in the
+// future.  These operations cannot be expressed generally in QEMU since they
+// assume a specific vector layout.
+void emitVectorSizeChangeOps(raw_ostream &OutSource, raw_ostream &OutHeader,
+                             const VectorLayout &VL) {
+    OutSource << "\n/* Vector size-changing ops. */\n";
+
+    OutSource << "#define HELPER_H \"helper-to-tcg-support-helpers.h\"\n";
+    OutSource << "#include \"exec/helper-proto-common.h\"\n";
+    OutSource << "#include \"exec/helper-proto.h.inc\"\n";
+    OutSource << "#include \"exec/helper-gen-common.h\"\n";
+    OutSource << "#include \"exec/helper-gen.h.inc\"\n\n";
+
+    const uint8_t Sizes[] = {8, 16, 32, 64};
+
+    for (uint8_t Size : Sizes) {
+        emitVectorIndex(OutSource, VL, Size);
+    }
+
+    for (uint8_t SmallSize : Sizes) {
+        for (uint8_t LargeSize : Sizes) {
+            if (SmallSize >= LargeSize) {
+                continue;
+            }
+            emitVectorSizeChangeHelper(OutSource, OutHeader, "trunc", Unsigned,
+                                       LargeSize, SmallSize);
+            emitVectorSizeChangeHelper(OutSource, OutHeader, "zext", Unsigned,
+                                       SmallSize, LargeSize);
+            emitVectorSizeChangeHelper(OutSource, OutHeader, "sext", Signed,
+                                       SmallSize, LargeSize);
+        }
+    }
+}
+
+// Emit a `gen_helper_*()` definition matching what would be generated for a
+// standard QEMU helper, in this case forwarding the call to `tcg_gen_callN`
+// with a function pointer picked up from the helper info.
+//
+// We require these "standard" `gen_helper_*()` definitions to smoothly handle
+// functions which failed to translate, since we replace _all_ `gen_helper_*()`
+// definitions.
+void emitHelperGen(raw_ostream &Out, StringRef Name, Type *ReturnTy,
+                   ArrayRef<Type *> ArgTys) {
+    // Given LLVM Type produce the corresponding TCG type that would be expected
+    // as a helper argument.
+    auto emitType = [&](Type *Ty) {
+        switch (Ty->getTypeID()) {
+        case Type::IntegerTyID: {
+            auto IntTy = cast<IntegerType>(Ty);
+            auto Size = ValueSize::fromLlvmType(IntTy);
+            assert(Size);
+            Out << "TCGv_i" << (int)Size->TcgBitWidth;
+            return true;
+        }
+        case Type::PointerTyID: {
+            Out << "TCGv_ptr";
+            return true;
+        }
+        default:
+            return false;
+        };
+    };
+
+    // Given LLVM Type and name string produce the neccessary `TCGv` to
+    // `TCGTemp` conversion expeted by `tcg_gen_callN`.
+    auto emitTemp = [&](Type *Ty, const Twine &Str) {
+        switch (Ty->getTypeID()) {
+        case Type::IntegerTyID: {
+            auto IntTy = cast<IntegerType>(Ty);
+            auto Size = ValueSize::fromLlvmType(IntTy);
+            assert(Size);
+            Out << "tcgv_i" << (int)Size->TcgBitWidth << "_temp(" << Str << ")";
+        } break;
+        case Type::PointerTyID: {
+            Out << "tcgv_ptr_temp(" << Str << ")";
+        } break;
+        default:
+            Out << "NULL";
+            break;
+        };
+    };
+
+    Out << "extern TCGHelperInfo HELPER_INFO(" << Name << ");\n";
+    Out << "static inline void gen_helper_" << Name << "(";
+
+    bool HasRet = emitType(ReturnTy);
+    if (HasRet) {
+        Out << " ret";
+    }
+    for (size_t i = 0; i < ArgTys.size(); ++i) {
+        if (HasRet or i > 0) {
+            Out << ", ";
+        }
+        assert(emitType(ArgTys[i]));
+        Out << " a" << i;
+    }
+    Out << ")\n{\n";
+
+    Out << "tcg_gen_call" << ArgTys.size() << "(HELPER_INFO(" << Name
+        << ").func" << ", &HELPER_INFO(" << Name << "), ";
+
+    emitTemp(ReturnTy, "ret");
+    for (size_t i = 0; i < ArgTys.size(); ++i) {
+        Out << ", ";
+        emitTemp(ArgTys[i], "a" + Twine(i));
+    }
+    Out << ");\n";
+    Out << "}\n";
+}
+
+// Emit `emit_*()` declaration for functions that successfully translate.
+StringRef translatedDeclaration(TcgEmitter &TE, StringBuilder &SB,
+                                StringRef Name, llvm::ArrayRef<TcgV> Args,
+                                bool NeedDisasContext) {
+    StringStream SS(SB);
+
+    SS << "void " << "emit_" << Name << '(';
+    if (NeedDisasContext) {
+        SS << "DisasContext *ctx";
+        if (!Args.empty()) {
+            SS << ", ";
+        }
+    }
+    for (size_t I = 0; I < Args.size(); ++I) {
+        const TcgV &T = Args[I];
+        if (I > 0) {
+            SS << ", ";
+        }
+        SS << TE.getType(T) << ' ' << T;
+    }
+    if (!NeedDisasContext and Args.empty()) {
+        SS << "void";
+    }
+    SS << ");";
+    return SS.ref();
+}
+
+// Emit `emit_*()` definitions for functions that successfully translate.
+StringRef translatedDefinition(StringBuilder &SB, llvm::Function *F,
+                               StringRef Declaration, StringRef Body) {
+    StringStream SS(SB);
+
+    // Drop last ';'.
+    Declaration = Declaration.drop_back(1);
+
+    SS << "/* " << *F->getReturnType() << " " << F->getName() << " */\n";
+    SS << Declaration << "\n{\n" << Body << "}\n";
+    return SS.ref();
+}
+
+// Emit `gen_helper_*()` definitions for functions that successfully translate.
+StringRef translatedHelperCall(TcgEmitter &TE, CEmitter &C, StringBuilder &SB,
+                               StringRef Name, llvm::ArrayRef<TcgV> Args) {
+    StringStream SS(SB);
+    SS << "static inline void gen_helper_" << Name << "(";
+    for (size_t I = 0; I < Args.size(); ++I) {
+        const TcgV &T = Args[I];
+        if (I > 0) {
+            SS << ", ";
+        }
+        SS << TE.getType(C.materialize(T)) << " " << T;
+    }
+    if (Args.empty()) {
+        SS << "void";
+    }
+    SS << ")\n{\n";
+
+    SS << "emit_" << Name << "(";
+    for (size_t I = 0; I < Args.size(); ++I) {
+        const TcgV &T = Args[I];
+        if (I > 0) {
+            SS << ", ";
+        }
+        if (T.Kind == IrImmediate) {
+            SS << "tcgv_i" << T.tcgBitWidth() << "_temp(" << T << ")->val";
+        } else {
+            SS << T;
+        }
+    }
+    SS << ");\n}\n";
+    return SS.ref();
+}
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/TcgEmit.hpp b/subprojects/helper-to-tcg/src/TcgGenPass/TcgEmit.hpp
new file mode 100644
index 0000000000..341d8e110e
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/TcgEmit.hpp
@@ -0,0 +1,292 @@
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
+#include "StringBuilder.hpp"
+#include "TcgType.hpp"
+
+#include <llvm/ADT/StringRef.h>
+#include <llvm/ADT/Twine.h>
+#include <llvm/IR/InstrTypes.h> // for CmpInst::Predicate
+#include <llvm/IR/Instruction.h>
+#include <llvm/IR/Value.h>
+#include <llvm/Support/raw_ostream.h>
+
+using llvm::CmpInst;
+using llvm::Instruction;
+using llvm::raw_ostream;
+using llvm::SmallVector;
+using llvm::StringRef;
+using llvm::Twine;
+using llvm::Type;
+using llvm::Value;
+
+class CEmitter;
+
+struct VectorLayout;
+
+// Components of a TCG `MemOp`, printed as e.g. `MO_32 | MO_LE | MO_SIGN`.
+struct MemOp {
+    uint8_t Size;
+    uint8_t Endianness;
+    uint8_t Sign;
+    uint8_t Align = 0;
+};
+
+enum Signedness { Unknown, Signed, Unsigned };
+
+class TcgEmitter {
+    raw_ostream &Out;
+    CEmitter &C;
+    StringBuilder &SB;
+    size_t AllocatedVectorMemory = 0;
+    size_t NumVectorInstructions = 0;
+    bool EmittedVectorMem = false;
+
+    const TcgV mmuindex();
+
+    // Print a list of comma-separated `TcgV`s.
+    void printArgList(raw_ostream &OS, llvm::ArrayRef<TcgV> Args);
+
+    void genVecCall(const Twine &Name, llvm::ArrayRef<TcgV> Args,
+                    const VectorSize OpSize, const VectorSize MaxSize);
+    void genVecSizeChange(StringRef Name, uint8_t DstElementBits,
+                          const TcgV &Dst, const TcgV &Src);
+
+  public:
+    bool NeedVectorSizeChangeOps = false;
+    bool NeedDisasContext = false;
+
+    TcgEmitter(raw_ostream &Out, CEmitter &C, StringBuilder &SB)
+        : Out(Out), C(C), SB(SB) {}
+
+    size_t allocatedVectorMemory() const { return AllocatedVectorMemory; }
+    size_t numVectorInstructions() const { return NumVectorInstructions; }
+
+    TcgV getDisasContext() {
+        NeedDisasContext = true;
+        return TcgV::makeConstantExpression("ctx", {}, IrPtr);
+    }
+
+    // String representation of types
+    StringRef getType(const TcgV &Value);
+
+    // Returns the C call expression `Name(Args...)` as a string.
+    StringRef callTcgStr(const Twine &Name, llvm::ArrayRef<TcgV> Args) {
+        StringStream SS(SB);
+        SS << Name << "(";
+        printArgList(SS, Args);
+        SS << ")";
+        return SS.ref();
+    }
+
+    // Emits a call expression `Name(Args...)` to the output stream.
+    void emitCall(const Twine &S, llvm::ArrayRef<TcgV> Args) {
+        Out << S << '(';
+        printArgList(Out, Args);
+        Out << ")";
+    }
+
+    // Emits a call statement `Name(Args...);` to the output stream.
+    void emitCallStatement(const Twine &S, llvm::ArrayRef<TcgV> Args) {
+        emitCall(S, Args);
+        Out << ";\n";
+    }
+
+    // Emits a TCG call statement `[Name]i_i[Size](Args...);` to the output
+    // stream.
+    void emitCallTcgStatement(const Twine &S, TcgKind Kind, int Size,
+                              llvm::ArrayRef<TcgV> Args) {
+        for (auto &Arg : Args) {
+            assert(Arg.Kind != IrValue or Arg.tcgBitWidth() == Size);
+        }
+        const char *ImmStr = (Kind == IrImmediate) ? "i" : "";
+        Out << S << ImmStr << "_i" << Size << '(';
+        printArgList(Out, Args);
+        Out << ");\n";
+    }
+
+    void genCallHelper(const Twine &Helper, llvm::ArrayRef<TcgV> Args) {
+        emitCallStatement("gen_helper_" + Helper, Args);
+    }
+
+    void defineNewTemp(const TcgV &Tcg);
+    void defineExpression(const TcgV &Tcg, const StringRef Rhs);
+
+    // `TcgV`s may hold values of smaller LLVM sizes, to correctly emit narrow
+    // signed operations (less than 32-bit in size) we need to sign extend.
+    // Returns a LLVM to TCG sized sign extended `TcgV`, or `V` directly if sign
+    // extension is not needed.
+    TcgV signExtendToTcgSize(const TcgV &V);
+
+    // The below `gen*()` functions map pretty directly to their `tcg_gen_*()`
+    // counterparts in QEMU, thereby the naming.  All calls are emitted to the
+    // output stream.
+
+    // Branching.
+    void genSetLabel(const TcgV &L);
+    void genBr(const TcgV &L);
+    void genBrcond(const CmpInst::Predicate &Pred, const TcgV &Lhs,
+                   const TcgV &Rhs, const TcgV &Label);
+
+    // Scalar extension, truncation, and bit ops.
+    void genExts(const TcgV &Dst, const TcgV &Src);
+    void genExtI32I64(const TcgV &Dst, const TcgV &Src);
+    void genExtrlI64I32(const TcgV &Dst, const TcgV &Src);
+    void genExtuI32I64(const TcgV &Dst, const TcgV &Src);
+    void genExtrhI64I32(const TcgV &Dst, const TcgV &Src);
+    void genExtract(Signedness S, const TcgV &Dst, const TcgV &Src,
+                    const TcgV &Offset, const TcgV &Length);
+    void genExtract(Signedness S, const TcgV &Dst, const TcgV &Src,
+                    size_t Offset, size_t Length);
+    void genDeposit(const TcgV &Dst, const TcgV &Into, const TcgV &From,
+                    const TcgV &Offset, const TcgV &Length);
+
+    // Type conversion ops.
+    void genPtrToValue(const TcgV &Dst, const TcgV &Src);
+    void genValueToPtr(const TcgV &Dst, const TcgV &Src);
+
+    // Scalar mov ops.
+    void genConcat(const TcgV &Dst, const TcgV &Src0, const TcgV &Src1);
+    void genMov(const TcgV &Dst, const TcgV &Src);
+    void genMovPtr(const TcgV &Dst, const TcgV &Src);
+
+    // Scalar conditional ops.
+    void genSetcond(const CmpInst::Predicate &Pred, const TcgV &Dst,
+                    const TcgV &Lhs, const TcgV &Rhs);
+    void genMovcond(const CmpInst::Predicate &Pred, const TcgV &Dst,
+                    const TcgV &Lhs, const TcgV &Rhs, const TcgV &True,
+                    const TcgV &False);
+
+    // Scalar binary ops.
+    void genAddPtr(const TcgV &Dst, const TcgV &Ptr, const TcgV &Offset);
+    void genBinOp(const TcgV &Dst, const Instruction::BinaryOps Opcode,
+                  const TcgV &Lhs, const TcgV &Rhs);
+    void genUnsignedSatSub(const TcgV &Dst, const TcgV &Lhs, const TcgV &Rhs);
+    void genFunnelShl(const TcgV &Dst, const TcgV &Hi, const TcgV &Lo,
+                      const TcgV &Shift);
+
+    // Memory ops.
+    void genGuestLoad(const TcgV &Dst, const TcgV &Ptr, MemOp MO);
+    void genGuestStore(const TcgV &Ptr, const TcgV &Src, MemOp MO);
+    void genHostLoad(const TcgV &Dst, const TcgV &Ptr, const TcgV &Offset);
+    void genHostLoadFromVec(const TcgV &Dst, const TcgV &Vec);
+    void genHostStore(const TcgV &Ptr, const TcgV &Src, const TcgV &Offset);
+    void genHostStoreToVec(const TcgV &Vec, const TcgV &Src);
+
+    // Scalar bit ops.
+    void genBitreverse(const TcgV &Dst, const TcgV &Src);
+    void genCountLeadingZeros(const TcgV &Dst, const TcgV &Src);
+    void genCountTrailingZeros(const TcgV &Dst, const TcgV &Src);
+    void genCountOnes(const TcgV &Dst, const TcgV &Src);
+    void genByteswap(const TcgV &Dst, const TcgV &Src);
+
+    // Vector or scalar unary ops.
+    void genAbs(const TcgV &Dst, const TcgV &Src);
+
+    // Vector or scalar binary ops.
+    void genVecOrScalarBinOp(StringRef Op, const TcgV &Dst, const TcgV &Lhs,
+                             const TcgV &Rhs);
+    void genSignedMax(const TcgV &Dst, const TcgV &Lhs, const TcgV &Rhs);
+    void genUnsignedMax(const TcgV &Dst, const TcgV &Lhs, const TcgV &Rhs);
+    void genSignedMin(const TcgV &Dst, const TcgV &Lhs, const TcgV &Rhs);
+    void genUnsignedMin(const TcgV &Dst, const TcgV &Lhs, const TcgV &Rhs);
+
+    // Vector binary ops.
+    void genVecBinOp(const Instruction::BinaryOps Opcode, const TcgV &Dst,
+                     const TcgV &Lhs, const TcgV &Rhs);
+    void genVecSignedSatAdd(const TcgV &Dst, const TcgV &Lhs, const TcgV &Rhs);
+    void genVecSignedSatSub(const TcgV &Dst, const TcgV &Lhs, const TcgV &Rhs);
+    void genVecUnsignedSatSub(const TcgV &Dst, const TcgV &Lhs,
+                              const TcgV &Rhs);
+    void genVecMemcpy(const TcgV &Dst, const TcgV &Src, const TcgV &Size);
+    void genVecMemset(const TcgV &Dst, const TcgV &Src, const TcgV &Size);
+
+    // Vector unary ops.
+    void genVecNot(const TcgV &Dst, const TcgV &Src);
+    void genVecSplat(const TcgV &Dst, const TcgV &Src);
+    // `Vec` is clobbered.
+    void genVecReduce(const Instruction::BinaryOps Opcode, const TcgV &Dst,
+                      const TcgV &Vec);
+    void genVecArrSplat(const TcgV &Dst, const TcgV &Src);
+
+    // Vector conditional ops.
+    void genVecBitsel(const TcgV &Dst, const TcgV &Cond, const TcgV &Lhs,
+                      const TcgV &Rhs);
+    void genVecCmp(const TcgV &Dst, const CmpInst::Predicate &Pred,
+                   const TcgV &Lhs, const TcgV &Rhs);
+
+    // Vector element size-changing ops.
+    void genVecTrunc(uint8_t DstElementBits, const TcgV &Dst, const TcgV &Src);
+    void genVecSext(uint8_t DstElementBits, const TcgV &Dst, const TcgV &Src);
+    void genVecZext(uint8_t DstElementBits, const TcgV &Dst, const TcgV &Src);
+};
+
+// Forward declare.
+struct TcgGlobal;
+
+// Produces C expressions in string form, all strings are owned by the
+// `StringBuilder`.
+class CEmitter {
+    StringBuilder &SB;
+
+  public:
+    CEmitter(StringBuilder &SB) : SB(SB) {}
+
+    StringBuilder &strings() { return SB; }
+
+    // Convert `IrImmediate`s to `IrValue`s via `tcg_constant_i*()`.
+    TcgV materialize(const TcgV &V);
+
+    TcgV globalArrayAccess(const TcgGlobal &Global, const TcgV &Index);
+    TcgV globalAccess(const TcgGlobal &Global);
+    TcgV vectorBasePtr(const TcgV &Vec);
+    TcgV vectorOffset(const TcgV &Vec);
+    TcgV ptrAdd(const TcgV &Ptr, const TcgV &Offset);
+    TcgV ternary(const TcgV &Cond, const TcgV &True, const TcgV &False);
+    TcgV deref(const TcgV &Ptr, ValueSize Size);
+    TcgV compare(const CmpInst::Predicate &Pred, const TcgV &Lhs,
+                 const TcgV &Rhs);
+    TcgV extend(Signedness S, const TcgV &V, ValueSize Size);
+    TcgV trunc(const TcgV &V, ValueSize Size);
+    TcgV binop(Instruction::BinaryOps Opcode, const TcgV &Lhs, const TcgV &Rhs);
+};
+
+// The below function deal with a lot of code generation that we expect to be
+// present in the output.
+
+// Emits `VectorMem` struct definition along with allocation funcs needed for
+// producing vector temporaries.
+void emitVectorMem(raw_ostream &Out, StringRef TempVectorBlock);
+// Emit `gen_vec_zext*()` and friends for performing vector size changing
+// operations, taking target vector layout into account.
+void emitVectorSizeChangeOps(raw_ostream &OutSource, raw_ostream &OutHeader,
+                             const VectorLayout &VL);
+// Emits `gen_helper_*()` definition for helpers that failed to translate.
+void emitHelperGen(raw_ostream &Out, StringRef Name, Type *ReturnTy,
+                   llvm::ArrayRef<Type *> ArgTys);
+// Emit `emit_*()` declaration for functions that successfully translate.
+StringRef translatedDeclaration(TcgEmitter &TE, StringBuilder &SB,
+                                StringRef Name, llvm::ArrayRef<TcgV> Args,
+                                bool NeedDisasContext);
+// Emit `emit_*()` definitions for functions that successfully translate.
+StringRef translatedDefinition(StringBuilder &SB, llvm::Function *F,
+                               StringRef Declaration, StringRef Body);
+// Emit `gen_helper_*()` definitions for functions that successfully translate.
+StringRef translatedHelperCall(TcgEmitter &TE, CEmitter &C, StringBuilder &SB,
+                               StringRef Name, llvm::ArrayRef<TcgV> Args);
-- 
2.52.0


