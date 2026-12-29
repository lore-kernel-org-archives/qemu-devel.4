Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD3B606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=Laf+4YCQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=MOfC2mGm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=QR1HW2YL4W4ep1C/jmAF96F6nHzIQ94T0Q3zIbj8D94=; b=Laf+4YCQl/SPEZRAWUN1rN
	FkUR0aIu0PwVwKKkxxu88JeGyHE282sz1OIbYThm2Y4wSA8xUNi+qb4rUj8i/kDenVy+xU5hzoXIO
	v6wBXwVT2H0+u6YqflyvyPCj+onHEDp18/mPpKteOp+wUOXthYCrxTXHTTQ1ApN5bMxfCRQHA0U/k
	3ICqX+kV9QbLtOitTDbSs7UA7mAkeH9c2zdMdNBKJn7S6ciEdmTx3M/foC8ZKywS3kMue5WNv5HgJ
	k+Pp79F5fOoUqUYDd9rGdv6QpaDuxqUiDCC1kklUUhd0jR1PLKNwxek6DFf18aHw9hIP3ESQ3QsLz
	zogccwUREvjg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibwB-0005Tq-MG; Tue, 29 Dec 2026 13:28:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvT-0004jg-9o
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:04 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvF-0002GB-PC
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=QR1HW2YL4W4ep1C/jmAF96F6nHzIQ94T0Q3zIbj8D94=; b=MOfC2mGmrxDACG1
 RQYAP+/+rFjDFiQtBl2a0ne3x8Duy7paNNMlpfeDiKI1CB2Sa3tiuajCUtECE7/mdaWa8xowYidyq
 bqywLEXg2LtKlyhSuc4dj6Uqshu1xMqgpokedBzpR8Trbcs3dJiDSFv525RlL2pbfENTJKkhsEv0M
 4A=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 28/56] helper-to-tcg: PrepareForTcgPass,
 TCG instruction selection
Date: Tue, 29 Dec 2026 19:32:43 +0100
Message-ID: <20261229183312.27880-29-anjo@rev.ng>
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

Adds a pass over the input IR with the goal of converting it to a form
closer to TCG by utilizing pseudo instructions.  This greatly simplifies
register allocation and the emission of TCG code in the backend.

Overall, the TCG instruction selection pass makes up the bulk of IR
transformations in the pipeline.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 .../include/CmdLineCategories.hpp             |    1 +
 .../include/PrepareForTcgPass.hpp             |    4 +
 subprojects/helper-to-tcg/meson.build         |    1 +
 subprojects/helper-to-tcg/src/Pipeline.cpp    |    5 +-
 .../PrepareForTcgPass/PrepareForTcgPass.cpp   |    2 +
 .../TcgInstructionSelection.cpp               | 1331 +++++++++++++++++
 .../TcgInstructionSelection.hpp               |   25 +
 7 files changed, 1367 insertions(+), 2 deletions(-)
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForTcgPass/TcgInstructionSelection.cpp
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForTcgPass/TcgInstructionSelection.hpp

diff --git a/subprojects/helper-to-tcg/include/CmdLineCategories.hpp b/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
index d26c22d8bc..3fd009558f 100644
--- a/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
+++ b/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
@@ -20,3 +20,4 @@
 extern llvm::cl::OptionCategory CatPipeline;
 extern llvm::cl::OptionCategory CatQemu;
 extern llvm::cl::OptionCategory CatVector;
+extern llvm::cl::OptionCategory CatBranch;
diff --git a/subprojects/helper-to-tcg/include/PrepareForTcgPass.hpp b/subprojects/helper-to-tcg/include/PrepareForTcgPass.hpp
index 3e730e3c4b..39b7180435 100644
--- a/subprojects/helper-to-tcg/include/PrepareForTcgPass.hpp
+++ b/subprojects/helper-to-tcg/include/PrepareForTcgPass.hpp
@@ -17,10 +17,14 @@
 
 #pragma once
 
+#include "VectorLayout.hpp"
 #include <llvm/IR/PassManager.h>
 
 class PrepareForTcgPass : public llvm::PassInfoMixin<PrepareForTcgPass> {
+    const VectorLayout &VL;
+
 public:
+    explicit PrepareForTcgPass(const VectorLayout &VL = {}) : VL(VL) {}
     llvm::PreservedAnalyses run(llvm::Module &M,
                                 llvm::ModuleAnalysisManager &MAM);
 };
diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index fc56209123..3af9cbb3c7 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -47,6 +47,7 @@ sources = [
     'src/PseudoInst.cpp',
     'src/PrepareForTcgPass/PrepareForTcgPass.cpp',
     'src/PrepareForTcgPass/TransformGEPs.cpp',
+    'src/PrepareForTcgPass/TcgInstructionSelection.cpp',
 ]
 
 clang = bindir / 'clang'
diff --git a/subprojects/helper-to-tcg/src/Pipeline.cpp b/subprojects/helper-to-tcg/src/Pipeline.cpp
index 2d59a71212..dd61e9fcba 100644
--- a/subprojects/helper-to-tcg/src/Pipeline.cpp
+++ b/subprojects/helper-to-tcg/src/Pipeline.cpp
@@ -59,6 +59,7 @@ using namespace llvm;
 cl::OptionCategory CatPipeline("Pipeline Options");
 cl::OptionCategory CatQemu("QEMU Integration Options");
 cl::OptionCategory CatVector("Vector Layout Options");
+cl::OptionCategory CatBranch("User Branch Integration Options");
 
 cl::opt<std::string>
     HelperPrefix("helper-prefix",
@@ -142,7 +143,7 @@ class TcgTTI : public BasicTTIImplBase<TcgTTI> {
 
 int main(int argc, char **argv) {
     InitLLVM X(argc, argv);
-    cl::HideUnrelatedOptions({&CatPipeline, &CatQemu, &CatVector});
+    cl::HideUnrelatedOptions({&CatPipeline, &CatQemu, &CatVector, &CatBranch});
 
     InitializeAllTargets();
     InitializeAllTargetMCs();
@@ -261,7 +262,7 @@ int main(int argc, char **argv) {
     // easily to TCG.
     //
 
-    MPM.addPass(PrepareForTcgPass());
+    MPM.addPass(PrepareForTcgPass(VL));
     MPM.addPass(VerifierPass());
     {
         FunctionPassManager FPM;
diff --git a/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp b/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
index 852f11e3d4..6f36b90b7d 100644
--- a/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
+++ b/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
@@ -18,6 +18,7 @@
 #include "PrepareForTcgPass.hpp"
 #include "MapDebugInfoAnalysis.hpp"
 #include "MapTcgGlobalAnalysis.hpp"
+#include "TcgInstructionSelection.hpp"
 #include "TransformGEPs.hpp"
 
 #include <llvm/ADT/PostOrderIterator.h>
@@ -168,6 +169,7 @@ PreservedAnalyses PrepareForTcgPass::run(Module &M,
     for (Function &F : M) {
         transformGEPs(M, F, Mappings.Globals, Mappings.TypeIndexMap, DebugInfo);
     }
+    tcgInstructionSelection(M, MAM, VL);
     // The mapping table is unchanged, and the generated pseudo instructions
     // refer to the type indices assigned by this analysis.
     PreservedAnalyses PA;
diff --git a/subprojects/helper-to-tcg/src/PrepareForTcgPass/TcgInstructionSelection.cpp b/subprojects/helper-to-tcg/src/PrepareForTcgPass/TcgInstructionSelection.cpp
new file mode 100644
index 0000000000..50cf152cc3
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/PrepareForTcgPass/TcgInstructionSelection.cpp
@@ -0,0 +1,1331 @@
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
+#include "TcgInstructionSelection.hpp"
+#include "CmdLineCategories.hpp"
+#include "LlvmCompat.hpp"
+#include "PseudoInst.hpp"
+#include "VectorLayout.hpp"
+
+#include <llvm/ADT/PostOrderIterator.h>
+#include <llvm/ADT/SmallPtrSet.h>
+#include <llvm/ADT/SmallSet.h>
+#include <llvm/ADT/SmallVector.h>
+#include <llvm/Analysis/RegionInfo.h>
+#include <llvm/Analysis/ValueTracking.h>
+#include <llvm/Analysis/VectorUtils.h>
+#include <llvm/IR/Constants.h>
+#include <llvm/IR/DerivedTypes.h>
+#include <llvm/IR/Dominators.h>
+#include <llvm/IR/Function.h>
+#include <llvm/IR/IRBuilder.h>
+#include <llvm/IR/InstIterator.h>
+#include <llvm/IR/InstrTypes.h>
+#include <llvm/IR/Instruction.h>
+#include <llvm/IR/Instructions.h>
+#include <llvm/IR/Intrinsics.h>
+#include <llvm/IR/Module.h>
+#include <llvm/IR/PatternMatch.h>
+#include <llvm/Support/Casting.h>
+#include <llvm/Support/KnownBits.h>
+#include <llvm/Transforms/Utils/Local.h>
+
+using namespace llvm;
+using namespace PatternMatch;
+
+static cl::opt<std::string> UserPCRelBranchFunc(
+    "user-pcrel-branch-func",
+    cl::desc("Specify a function name in the input which represents a "
+             "PC-relative jump operation in QEMU."),
+    cl::init(""), cl::cat(CatBranch));
+
+static cl::opt<std::string> UserPCRelBranchConditionalFunc(
+    "user-pcrel-branch-conditional-func",
+    cl::desc("Specify a function name in QEMU which represents a "
+             "PC-relative conditional jump operation.  Will be"
+             " emitted when the function supplied with -user-pcrel-branch-func"
+             " is called from inside a conditional block."),
+    cl::init(""), cl::cat(CatBranch));
+
+static cl::opt<std::string> UserPCRelBranchFallthroughFunc(
+    "user-pcrel-branch-fallthrough-func",
+    cl::desc("Specify a function name in QEMU which represents a "
+             "PC-relative fallthrough operation.  Will be emitted when the"
+             " function supplied with -user-pcrel-branch-func"
+             " is called"
+             " from inside a conditional block, but that condition isn't taken."
+             " and we instead need to fallthrough to the next instruction."),
+    cl::init(""), cl::cat(CatBranch));
+
+static cl::opt<uint32_t>
+    GuestPtrSize("guest-ptr-size",
+                 cl::desc("Pointer size of the guest architecture"),
+                 cl::init(32), cl::cat(CatQemu));
+
+// Needed to track and remove instructions not handled by a subsequent dead code
+// elimination, this applies to calls to pseudo instructions in particular.
+using InstructionVector = SmallVector<Instruction *, 16>;
+using ExitSet = SmallSet<BasicBlock *, 2>;
+
+// Forward declarations of IR transformations used in canonicalizing the IR
+static void upcastAshr(Instruction *I);
+static void convertInsertShuffleToSplat(InstructionVector &InstToErase,
+                                        Instruction *I);
+
+static void
+defineVectorConstants(const VectorLayout &VL, Instruction *I,
+                      DenseMap<Constant *, CallInst *> &Replacements);
+
+static void simplifyVecBinOpWithSplat(InstructionVector &InstToErase,
+                                      BinaryOperator *BinOp);
+
+static void convertSelectICmp(Module &M, SelectInst *Select, ICmpInst *ICmp);
+
+static void convertQemuLoadStoreToPseudoInst(CallInst *Call,
+                                             InstructionVector &InstToErase);
+static void convertExceptionCallsToPseudoInst(CallInst *Call);
+static void convertBitfieldPatternsToPseudoInst(Function &F);
+static void convertUserBranchInstructions(Module &M,
+                                          DominatorTreeAnalysis::Result &DT,
+                                          const ExitSet &Exits, CallInst *Call);
+static void convertVecStoreToPseudoInst(InstructionVector &InstToErase,
+                                        Module &M, StoreInst *Store);
+
+void tcgInstructionSelection(Module &M, ModuleAnalysisManager &MAM,
+                             const VectorLayout &VL) {
+    auto &FAM =
+        MAM.getResult<FunctionAnalysisManagerModuleProxy>(M).getManager();
+    const bool HasUserBranches = !UserPCRelBranchFunc.empty() and
+                                 !UserPCRelBranchConditionalFunc.empty() and
+                                 !UserPCRelBranchFallthroughFunc.empty();
+    for (Function &F : M) {
+        if (F.isDeclaration()) {
+            continue;
+        }
+
+        InstructionVector InstToErase;
+        ExitSet Exits;
+        auto &DT = FAM.getResult<DominatorTreeAnalysis>(F);
+
+        // Collect basic blocks which exit the function, needed to support
+        // user-supplied branch calls, and correctly handle conditional branches
+        if (HasUserBranches) {
+            for (auto &BB : F) {
+                if (isa<ReturnInst>(BB.getTerminator())) {
+                    Exits.insert(&BB);
+                }
+            }
+        }
+
+        SmallPtrSet<Constant *, 8> ReplacedVectorConstants;
+
+        // Perform a first pass over all instructions in the function and apply
+        // IR transformations sequentially.  NOTE: order matters here.
+        for (Instruction &I : instructions(F)) {
+            if (I.isArithmeticShift()) {
+                upcastAshr(&I);
+            }
+
+            convertInsertShuffleToSplat(InstToErase, &I);
+
+            // Depends on convertInsertShuffleToSplat for @VecSplat instructions
+            if (auto *BinOp = dyn_cast<BinaryOperator>(&I)) {
+                simplifyVecBinOpWithSplat(InstToErase, BinOp);
+            }
+
+            // Independent of above
+            if (auto *ICmp = dyn_cast<ICmpInst>(&I)) {
+                for (auto *U : ICmp->users()) {
+                    auto *Select = dyn_cast<SelectInst>(U);
+                    if (Select and Select->getCondition() == ICmp) {
+                        convertSelectICmp(M, Select, ICmp);
+                    }
+                }
+            }
+
+            // Independent of above, can run at any point
+            if (auto *Call = dyn_cast<CallInst>(&I)) {
+                convertQemuLoadStoreToPseudoInst(Call, InstToErase);
+                convertExceptionCallsToPseudoInst(Call);
+                if (HasUserBranches) {
+                    convertUserBranchInstructions(M, DT, Exits, Call);
+                }
+            }
+
+            // Depends on other vector conversions performed above, needs to
+            // run last
+            if (auto *Store = dyn_cast<StoreInst>(&I)) {
+                convertVecStoreToPseudoInst(InstToErase, M, Store);
+            }
+        }
+
+        // Finally clean up instructions we need to remove manually
+        for (Instruction *I : InstToErase) {
+            if (I->use_empty()) {
+                I->eraseFromParent();
+            }
+        }
+
+        // Runs after the above so that e.g. sign extensions of guest loads
+        // are first folded into the memory operation.
+        convertBitfieldPatternsToPseudoInst(F);
+
+        DenseMap<Constant *, CallInst *> Replacements;
+        for (Instruction &I : instructions(F)) {
+            defineVectorConstants(VL, &I, Replacements);
+        }
+    }
+}
+
+static Value *upcastInt(IRBuilder<> &Builder, IntegerType *FinalIntTy,
+                        Value *V) {
+    if (auto *ConstInt = dyn_cast<ConstantInt>(V)) {
+        return ConstantInt::get(FinalIntTy, ConstInt->getZExtValue());
+    } else {
+        return Builder.CreateSExt(V, FinalIntTy);
+    }
+}
+
+// Convert
+//
+//   %2 = ashr i[8|16] %1, %0
+//
+// to
+//
+//   %2 = zext i[8|16] %1 to i32
+//   %3 = zext i[8|16] %2 to i32
+//   %2 = ashr i32 %2, %3
+//
+static void upcastAshr(Instruction *I) {
+    // Only care about scalar shifts < on less than 32-bit integers
+    auto *IntTy = dyn_cast<IntegerType>(I->getType());
+    if (!IntTy or IntTy->getBitWidth() >= 32) {
+        return;
+    }
+
+    IRBuilder<> Builder(I);
+
+    Value *Op1 = I->getOperand(0);
+    Value *Op2 = I->getOperand(1);
+    auto *UpcastIntTy = Builder.getInt32Ty();
+    Op1 = upcastInt(Builder, UpcastIntTy, Op1);
+    Op2 = upcastInt(Builder, UpcastIntTy, Op2);
+
+    auto *AShr = Builder.CreateAShr(Op1, Op2);
+    auto *Trunc = Builder.CreateTrunc(AShr, I->getType());
+    I->replaceAllUsesWith(Trunc);
+}
+
+// Convert vector intrinsics
+//
+//   %0 = insertelement ...
+//   %1 = shuffle ...
+//
+// to
+//
+//   %0 = call @VecSplat.*
+//
+static void convertInsertShuffleToSplat(InstructionVector &InstToErase,
+                                        Instruction *I) {
+    Value *SplatV;
+    if (match(I, m_Shuffle(m_InsertElt(m_Value(), m_Value(SplatV), m_ZeroInt()),
+                           m_Value(), m_ZeroMask()))) {
+        auto *VecTy = cast<VectorType>(I->getType());
+        IRBuilder<> Builder(I);
+        I->replaceAllUsesWith(PseudoInst::createCall(
+            Builder, PseudoInst::VecSplat, VecTy, {SplatV}));
+        InstToErase.push_back(I);
+        if (auto *Inst = dyn_cast<Instruction>(I->getOperand(0))) {
+            InstToErase.push_back(Inst);
+        }
+    }
+}
+
+static void
+defineVectorConstants(const VectorLayout &VL, Instruction *I,
+                      DenseMap<Constant *, CallInst *> &Replacements) {
+    for (size_t J = 0; J < I->getNumOperands(); ++J) {
+        Value *Op = I->getOperand(J);
+        auto *Const = dyn_cast<Constant>(Op);
+        auto *VecTy = dyn_cast<VectorType>(Op->getType());
+        if (!Const or !VecTy) {
+            // Only care about non-splatted constant vectors, skip
+            // everything else.
+            continue;
+        }
+
+        if (Replacements.count(Const)) {
+            I->setOperand(J, Replacements[Const]);
+            continue;
+        }
+
+        if (Value *Splat = Const->getSplatValue()) {
+            auto *VecTy = cast<VectorType>(Const->getType());
+            IRBuilder<> Builder(I);
+            CallInst *Call = PseudoInst::createCall(
+                Builder, PseudoInst::VecSplat, VecTy, {Splat});
+            I->setOperand(J, Call);
+            Replacements[Const] = Call;
+        } else {
+            // Constant non-splatted vector, attempt to combine elements
+            // to make it splattable.
+            SmallVector<uint64_t, 16> Ints;
+
+            if (!VecTy->getElementType()->isIntegerTy()) {
+                continue;
+            }
+
+            const unsigned ElementCount = compat::getVectorElementCount(VecTy);
+            const unsigned ElementSize =
+                VecTy->getElementType()->getIntegerBitWidth();
+
+            // Copy over vector integer fields, treating undef/poison as 0. This
+            // bails on constant expressions since they can't be folded into
+            // 64-bit values later.
+            bool AllInts = true;
+            for (unsigned I = 0; I < ElementCount; ++I) {
+                Constant *Element = Const->getAggregateElement(I);
+                if (auto *Int = dyn_cast<ConstantInt>(Element)) {
+                    Ints.push_back(Int->getZExtValue());
+                } else if (isa<UndefValue>(Element)) {
+                    Ints.push_back(0);
+                } else {
+                    AllInts = false;
+                    break;
+                }
+            }
+            if (!AllInts) {
+                continue;
+            }
+
+            // When combining adjacent elements, the maximum size supported
+            // by TCG is 64-bit.  `MaxNumElements` is the maximum amount of
+            // elements to attempt to merge.
+            // NOTE: N == 1 accounts for `undef` values being replaced by 0
+            // above, and results in an all-zero vector.
+            size_t PatternLen = 0;
+            const unsigned MaxNumElements = 8 * sizeof(uint64_t) / ElementSize;
+            for (unsigned N = MaxNumElements; N >= 1; N /= 2) {
+                // Attempt to combine N elements by checking if the first
+                // N elements tile the vector.
+                bool Match = true;
+                for (unsigned J = 0; J < ElementCount; ++J) {
+                    if (Ints[J % N] != Ints[J]) {
+                        Match = false;
+                        break;
+                    }
+                }
+                // If tiling succeeded, break out
+                if (Match) {
+                    PatternLen = N;
+                    break;
+                }
+            }
+
+            if (PatternLen > 0) {
+                // Managed to tile vector with splattable element, compute
+                // final splattable value
+                const uint64_t Column = VL.packColumn(Ints, ElementSize, 0);
+                IRBuilder<> Builder(I);
+                CallInst *Call =
+                    PseudoInst::createCall(Builder, PseudoInst::VecSplat, VecTy,
+                                           {Builder.getInt64(Column)});
+                I->setOperand(J, Call);
+                Replacements[Const] = Call;
+            } else {
+                // Tiling failed, fall back to emitting an array copy from
+                // C to a gvec vector.
+                IRBuilder<> Builder(I);
+                SmallVector<Constant *, 8> Columns;
+                for (uint64_t Column : VL.packColumns(Ints, ElementSize)) {
+                    Columns.push_back(Builder.getInt64(Column));
+                }
+                CallInst *Call = PseudoInst::createCall(
+                    Builder, PseudoInst::VecConstant, VecTy,
+                    {ConstantVector::get(Columns)});
+                I->setOperand(J, Call);
+                Replacements[Const] = Call;
+            }
+        }
+    }
+}
+
+// Convert
+//
+//   %1 = @VecSplat(%0)
+//   %2 = <NxM> ... op <NxM> %1
+//
+// to
+//
+//   %2 = call @Vec[op]Scalar(..., %0)
+//
+// which more closely matches TCG gvec operations.
+static void simplifyVecBinOpWithSplat(InstructionVector &InstToErase,
+                                      BinaryOperator *BinOp) {
+    Value *Lhs = BinOp->getOperand(0);
+    Value *Rhs = BinOp->getOperand(1);
+    if (!Lhs->getType()->isVectorTy() or !Rhs->getType()->isVectorTy()) {
+        return;
+    }
+
+    // Get splat value from constant or @VecSplat call
+    Value *SplatValue = nullptr;
+    if (auto *Const = dyn_cast<Constant>(Rhs)) {
+        SplatValue = Const->getSplatValue();
+    } else if (auto *Call = dyn_cast<CallInst>(Rhs)) {
+        if (PseudoInst::fromCall(Call) == PseudoInst::VecSplat) {
+            SplatValue = Call->getOperand(0);
+        }
+    }
+
+    if (SplatValue == nullptr) {
+        return;
+    }
+
+    auto *VecTy = cast<VectorType>(Lhs->getType());
+    auto *ConstInt = dyn_cast<ConstantInt>(SplatValue);
+    bool ConstIsNegOne = ConstInt and ConstInt->getSExtValue() == -1;
+    bool IsNot = BinOp->getOpcode() == Instruction::Xor and ConstIsNegOne;
+    if (IsNot) {
+        IRBuilder<> Builder(BinOp);
+        BinOp->replaceAllUsesWith(
+            PseudoInst::createCall(Builder, PseudoInst::VecNot, VecTy, {Lhs}));
+    } else {
+        PseudoInst::ID Inst;
+        switch (BinOp->getOpcode()) {
+        case Instruction::Add:
+            Inst = PseudoInst::VecAddScalar;
+            break;
+        case Instruction::Sub:
+            Inst = PseudoInst::VecSubScalar;
+            break;
+        case Instruction::Mul:
+            Inst = PseudoInst::VecMulScalar;
+            break;
+        case Instruction::Xor:
+            Inst = PseudoInst::VecXorScalar;
+            break;
+        case Instruction::Or:
+            Inst = PseudoInst::VecOrScalar;
+            break;
+        case Instruction::And:
+            Inst = PseudoInst::VecAndScalar;
+            break;
+        case Instruction::Shl:
+            Inst = PseudoInst::VecShlScalar;
+            break;
+        case Instruction::LShr:
+            Inst = PseudoInst::VecLShrScalar;
+            break;
+        case Instruction::AShr:
+            Inst = PseudoInst::VecAShrScalar;
+            break;
+        default:
+            abort();
+        }
+
+        IRBuilder<> Builder(BinOp);
+        // Scalar gvec shift operations uses 32-bit scalars, whereas arithmetic
+        // operations uses 64-bit scalars.
+        uint32_t SplatSize = SplatValue->getType()->getIntegerBitWidth();
+        if (BinOp->isShift()) {
+            if (SplatSize > 32) {
+                SplatValue =
+                    Builder.CreateTrunc(SplatValue, Builder.getInt32Ty());
+            }
+        } else {
+            if (SplatSize < 64) {
+                SplatValue =
+                    Builder.CreateZExt(SplatValue, Builder.getInt64Ty());
+            }
+        }
+        BinOp->replaceAllUsesWith(
+            PseudoInst::createCall(Builder, Inst, VecTy, {Lhs, SplatValue}));
+    }
+
+    InstToErase.push_back(BinOp);
+    if (auto *Inst = dyn_cast<Instruction>(Rhs)) {
+        InstToErase.push_back(Inst);
+    }
+}
+
+// Convert
+//
+//   %2 = icmp [sgt|ugt|slt|ult] %0, %1
+//   %5 = select %2, %3, %4
+//
+// to
+//
+//   %5 = [s|u][max|min] %0, %1
+//
+// if possible.  Results in cleaner IR, particularly useful for vector
+// instructions.
+static bool convertSelectICmpToMinMax(Module &M, SelectInst *Select,
+                                      ICmpInst *ICmp, ICmpInst::Predicate &Pred,
+                                      Value *ICmpOp0, Value *ICmpOp1,
+                                      Value *SelectOp0, Value *SelectOp1) {
+    if (ICmpOp0 != SelectOp0 or ICmpOp1 != SelectOp1) {
+        return false;
+    }
+
+    Intrinsic::ID Intrin;
+    switch (Pred) {
+    case ICmpInst::ICMP_SGT:
+        Intrin = Intrinsic::smax;
+        break;
+    case ICmpInst::ICMP_UGT:
+        Intrin = Intrinsic::umax;
+        break;
+    case ICmpInst::ICMP_SLT:
+        Intrin = Intrinsic::smin;
+        break;
+    case ICmpInst::ICMP_ULT:
+        Intrin = Intrinsic::umin;
+        break;
+    default:
+        return false;
+    }
+
+    auto Ty = Select->getType();
+    auto MaxMinF = compat::Intrinsic::getOrInsertDeclaration(&M, Intrin, {Ty});
+
+    IRBuilder<> Builder(Select);
+    auto Call = Builder.CreateCall(MaxMinF, {ICmpOp0, ICmpOp1});
+    Select->replaceAllUsesWith(Call);
+
+    return true;
+}
+
+// In LLVM, icmp on vectors returns a vector on i1s whereas TCGs gvec_cmp
+// returns a vector of the element type of its operands.  This can result in
+// some subtle bugs.  Convert
+//
+//   %0 = <Mxi1> icmp %cond, <MxiN>, ...
+//   %1 = <MxiN> select <Mxi1> %0, <MxiN> ...
+//
+// to
+//
+//   %0 = <MxiN> call @VecCompare(<MxiN> ...)
+//   %1 = <MxiN> call @VecWideCondBitsel(<MxiN> ...)
+//
+// which matches TCG.
+//
+static bool convertSelectICmpToVecBitsel(SelectInst *Select, ICmpInst *ICmp,
+                                         ICmpInst::Predicate &Pred,
+                                         Value *ICmpOp0, Value *ICmpOp1,
+                                         Value *SelectOp0, Value *SelectOp1) {
+    auto *ICmpVecTy = dyn_cast<VectorType>(ICmpOp0->getType());
+    auto *SelectVecTy = dyn_cast<VectorType>(Select->getType());
+    if (!ICmpVecTy or !SelectVecTy) {
+        return false;
+    }
+
+    Instruction *Cmp = ICmp;
+    {
+        IRBuilder<> Builder(Cmp);
+        ICmpInst::Predicate Pred = ICmp->getPredicate();
+        CallInst *Call = PseudoInst::createCall(
+            Builder, PseudoInst::VecCompare, ICmpVecTy,
+            {ConstantInt::get(Builder.getInt32Ty(), Pred), ICmpOp0, ICmpOp1});
+        Cmp = Call;
+    }
+
+    unsigned SrcWidth = ICmpVecTy->getElementType()->getIntegerBitWidth();
+    unsigned DstWidth = SelectVecTy->getElementType()->getIntegerBitWidth();
+
+    IRBuilder<> Builder(Select);
+    if (SrcWidth < DstWidth) {
+        Cmp = cast<Instruction>(Builder.CreateSExt(Cmp, SelectVecTy));
+    } else if (SrcWidth > DstWidth) {
+        Cmp = cast<Instruction>(Builder.CreateTrunc(Cmp, SelectVecTy));
+    }
+    Select->replaceAllUsesWith(
+        PseudoInst::createCall(Builder, PseudoInst::VecWideCondBitsel,
+                               SelectVecTy, {Cmp, SelectOp0, SelectOp1}));
+
+    return true;
+}
+
+// Convert
+//
+//   %2 = icmp [sgt|ugt|slt|ult] %0, %1
+//   %5 = select %2, %3, %4
+//
+// to
+//
+//   5 = call @Movcond.[cond].*(%1, %0, %3, %4)
+//
+// to more closely match TCG semantics.
+static bool convertSelectICmpToMovcond(SelectInst *Select, ICmpInst *ICmp,
+                                       ICmpInst::Predicate &Pred,
+                                       Value *ICmpOp0, Value *ICmpOp1,
+                                       Value *SelectOp0, Value *SelectOp1) {
+    // We only handle integers, we have no movcond equivalent in gvec
+    auto *IntTy = dyn_cast<IntegerType>(Select->getType());
+    if (!IntTy) {
+        return false;
+    }
+
+    // If the type of the comparison does not match the return type of the
+    // select statement, we cannot do anything so skip
+    unsigned Cmp0BitWidth =
+        cast<IntegerType>(ICmpOp0->getType())->getBitWidth();
+    if (Cmp0BitWidth > IntTy->getBitWidth()) {
+        return false;
+    }
+
+    IRBuilder<> Builder(Select);
+    if (Cmp0BitWidth < IntTy->getBitWidth()) {
+        if (ICmp->isSigned(Pred)) {
+            ICmpOp0 = Builder.CreateSExt(ICmpOp0, IntTy);
+            ICmpOp1 = Builder.CreateSExt(ICmpOp1, IntTy);
+        } else {
+            ICmpOp0 = Builder.CreateZExt(ICmpOp0, IntTy);
+            ICmpOp1 = Builder.CreateZExt(ICmpOp1, IntTy);
+        }
+    }
+
+    // Create @Movcond.[slt|...].* function
+    Select->replaceAllUsesWith(
+        PseudoInst::createCall(Builder, PseudoInst::Movcond, IntTy,
+                               {ConstantInt::get(IntTy, Pred), ICmpOp0, ICmpOp1,
+                                SelectOp0, SelectOp1}));
+
+    return true;
+}
+
+// Specialize
+//
+//   %2 = icmp [sgt|ugt|slt|ult] %0, %1
+//   %5 = select %2, %3, %4
+//
+// to either maximum/minimum, vector operations matching TCG, or a conditional
+// move that also matches TCG in sematics.
+static void convertSelectICmp(Module &M, SelectInst *Select, ICmpInst *ICmp) {
+    // Given
+    //   %2 = icmp [sgt|ugt|slt|ult] %0, %1
+    //   %5 = select %2, %3, %4
+    assert(Select->getCondition() == ICmp);
+    Value *ICmpOp0 = ICmp->getOperand(0);
+    Value *ICmpOp1 = ICmp->getOperand(1);
+    Value *SelectOp0 = Select->getTrueValue();
+    Value *SelectOp1 = Select->getFalseValue();
+    ICmpInst::Predicate Pred = ICmp->getPredicate();
+
+    // First try to convert to min/max
+    //   %5 = [s|u][max|min] %0, %1
+    if (convertSelectICmpToMinMax(M, Select, ICmp, Pred, ICmpOp0, ICmpOp1,
+                                  SelectOp0, SelectOp1)) {
+        return;
+    }
+
+    // Secondly try convert icmp -> @VecCompare, select -> @VecWideCondBitsel
+    if (convertSelectICmpToVecBitsel(Select, ICmp, Pred, ICmpOp0, ICmpOp1,
+                                     SelectOp0, SelectOp1)) {
+        return;
+    }
+
+    // If min/max and vector conversion failed we fallback to a movcond
+    //   %5 = call @Movcond.[cond].*(%1, %0, %3, %4)
+    convertSelectICmpToMovcond(Select, ICmp, Pred, ICmpOp0, ICmpOp1, SelectOp0,
+                               SelectOp1);
+}
+
+// Match a constant sign extension of `I`, for example
+//
+//   %0 = i32 ...
+//   %1 = shl %0, X
+//   %2 = ashr %1, X
+//
+// and return %2 if `X == 32 - 8*Size`, and `nullptr` otherwise.
+static Instruction *matchSignExtendOf(Instruction *I, unsigned Size) {
+    assert(I->getType()->isIntegerTy());
+    const unsigned RetSize = I->getType()->getIntegerBitWidth();
+    if (RetSize <= 8 * Size or !I->hasOneUse()) {
+        return nullptr;
+    }
+    const unsigned ShiftAmount = RetSize - 8 * Size;
+    auto *Shl = dyn_cast<Instruction>(*I->user_begin());
+    if (!Shl or !Shl->hasOneUse()) {
+        return nullptr;
+    }
+    auto *AShr = dyn_cast<Instruction>(*Shl->user_begin());
+    if (!AShr or
+        !match(AShr, m_AShr(m_Shl(m_Specific(I), m_SpecificInt(ShiftAmount)),
+                            m_SpecificInt(ShiftAmount)))) {
+        return nullptr;
+    }
+    return AShr;
+}
+
+// Convert QEMU guest loads/stores represented by calls such as
+//
+//   call cpu_ldsw_be*(),
+//   call cpu_stq_le*(),
+//
+// and friends, to pseudo instructions
+//
+//   %5 = call @GuestLoad.*(%addr, %sign, %size, %endian);
+//   %5 = call @GuestStore.*(%addr, %value, %size, %endian);
+//
+// Makes the backend agnostic to what instructions or calls are used to
+// represent loads and stores.  Shift of the MemOp within a MemOpIdx,
+// see make_memop_idx() in "exec/memopidx.h".
+static constexpr unsigned MemOpIdxShift = 5;
+
+static void convertQemuLoadStoreToPseudoInst(CallInst *Call,
+                                             InstructionVector &InstToErase) {
+    Function *F = Call->getCalledFunction();
+    StringRef Name = F->getName();
+    if (Name.consume_front("cpu_")) {
+        bool IsLoad = Name.consume_front("ld");
+        bool IsStore = !IsLoad and Name.consume_front("st");
+        if (IsLoad or IsStore) {
+            // `cpu_ld[u|s]*()` encode signedness in their name, whereas generic
+            // loads `cpu_ld*_mmu()` are unsigned and take a `MemOpIdx`.
+            bool Signed = !Name.consume_front("u");
+            const bool IsMmuAccessor = Name.drop_front(1) == "_mmu";
+            if (IsMmuAccessor) {
+                Signed = false;
+            }
+
+            uint8_t Size = 0;
+            switch (Name[0]) {
+            case 'b':
+                Size = 1;
+                break;
+            case 'w':
+                Size = 2;
+                break;
+            case 'l':
+                Size = 4;
+                break;
+            case 'q':
+                Size = 8;
+                break;
+            default:
+                abort();
+            }
+
+            // `MemOpIdx` may not be constant, see `make_memop_idx()` which
+            // returns `(op << 5) | idx` where `idx` is the MMU index, therefore
+            // also match a `op << 5` as a constant `C` below.
+            const ConstantInt *MemOpIdxConst = nullptr;
+            if (IsMmuAccessor) {
+                Value *OIV = Call->getArgOperand(2);
+                const APInt *C;
+                if (auto *CI = dyn_cast<ConstantInt>(OIV)) {
+                    MemOpIdxConst = CI;
+                } else if (match(OIV, m_c_Or(m_Value(), m_APInt(C)))) {
+                    MemOpIdxConst = ConstantInt::get(Call->getContext(), *C);
+                }
+            }
+
+            uint8_t Align = 0;
+            if (MemOpIdxConst) {
+                constexpr unsigned MemOpIdxAShift = MemOpIdxShift + 5;
+                Align = (MemOpIdxConst->getZExtValue() >> MemOpIdxAShift) & 0x7;
+            }
+
+            uint8_t Endianness = 0;
+            if (IsMmuAccessor and Size > 1) {
+                // Decode endianness from a constant `MemOpIdx`,
+                // `MO_BSWAP` is relative to the host.
+                Endianness = 1;
+                if (auto *OI = MemOpIdxConst) {
+                    constexpr uint64_t MemOpIdxBswap = 0x10 << MemOpIdxShift;
+                    const bool HostLE =
+                        Call->getModule()->getDataLayout().isLittleEndian();
+                    const bool Bswap = OI->getZExtValue() & MemOpIdxBswap;
+                    Endianness = (HostLE != Bswap) ? 1 : 2;
+                }
+            } else if (Size > 1 and Size < 8) {
+                Name = Name.drop_front(2);
+                switch (Name[0]) {
+                case 'l':
+                    Endianness = 1;
+                    break;
+                case 'b':
+                    Endianness = 2;
+                    break;
+                default:
+                    abort();
+                }
+            }
+
+            IRBuilder<> Builder(Call);
+
+            // QEMU uses vaddr (uint64_t) for passing around virtual addresses
+            // whereas TCG uses TCGv_va (TCGv_i32 or TCGv_i64), get rid of the
+            // extraneous zext if present.
+            Value *AddrOp = Call->getArgOperand(1);
+            {
+                Value *X;
+                IntegerType *Ty = Builder.getIntNTy(GuestPtrSize);
+                if (match(AddrOp, m_ZExt(m_Value(X)))) {
+                    AddrOp = X;
+                }
+                AddrOp = Builder.CreateZExtOrTrunc(AddrOp, Ty);
+            }
+
+            IntegerType *FlagTy = Builder.getInt8Ty();
+            Value *SizeOp = ConstantInt::get(FlagTy, Size);
+            Value *EndianOp = ConstantInt::get(FlagTy, Endianness);
+            Value *AlignOp = ConstantInt::get(FlagTy, Align);
+            CallInst *NewCall;
+            if (IsLoad) {
+                IntegerType *RetTy = cast<IntegerType>(Call->getType());
+
+                // Fold possible sign extension of an unsigned load into a
+                // MO_SIGN memop.
+                Instruction *SExtAShr = nullptr;
+                if (!Signed) {
+                    SExtAShr = matchSignExtendOf(Call, Size);
+                }
+
+                Value *SignOp = ConstantInt::get(FlagTy, Signed or SExtAShr);
+                NewCall = PseudoInst::createCall(
+                    Builder, PseudoInst::GuestLoad, RetTy,
+                    {AddrOp, SignOp, SizeOp, EndianOp, AlignOp});
+
+                if (SExtAShr) {
+                    SExtAShr->replaceAllUsesWith(NewCall);
+                }
+            } else {
+                Value *ValueOp = Call->getArgOperand(2);
+                NewCall = PseudoInst::createCall(
+                    Builder, PseudoInst::GuestStore, Builder.getVoidTy(),
+                    {AddrOp, ValueOp, SizeOp, EndianOp, AlignOp});
+            }
+            Call->replaceAllUsesWith(NewCall);
+            InstToErase.push_back(Call);
+        }
+    }
+}
+
+// Pattern matching of bitfield operations to pseudo instructions.
+//
+// For Hexagon, roughly half of the 1400 matched bitfield operations originate
+// from inlined QEMU bitops.h functions, most of the remaining matches come from
+// `f[GET|SET]*` macros implementing similar logic.
+//
+// These operations are matched and replaced by calls to
+// `SExtract/Extract/Deposit` pseudo instructions.
+
+// Matches a single use `trunc i64 X to i32`, which [s]extracts look through
+// to operate on X directly.
+static bool matchTrunc64(Value *V, Value *&X) {
+    Value *T;
+    if (match(V, m_OneUse(m_Trunc(m_Value(T)))) and
+        T->getType()->isIntegerTy(64)) {
+        X = T;
+        return true;
+    }
+    return false;
+}
+
+// Match unsigned bitfield extractions to `Exract` pseudo instructions:
+//
+//   and (shr X, Sh), 2^Len-1          ->  Extract(X, Sh, Len)
+//   and (trunc (shr X, Sh)), 2^Len-1  ->  trunc(Extract(X, Sh, Len))
+//
+// where `Sh + Len <= W` and `W` is the bitwidth of `X`.  For Hexagon, the
+// truncated variant occur for `fGET*` bitfield operations applied to register
+// pairs.
+static Value *matchExtract(IRBuilder<> &Builder, Instruction *I) {
+    Value *V, *X;
+    const APInt *Mask, *Sh;
+    // Match `and *, 2^n-1`.
+    if (!match(I, m_And(m_Value(V), m_APInt(Mask))) or !Mask->isMask()) {
+        return nullptr;
+    }
+    // Peel off trunc.
+    matchTrunc64(V, V);
+    // Match `shr` by constant.
+    if (!match(V, m_Shr(m_Value(X), m_APInt(Sh)))) {
+        return nullptr;
+    }
+    // Verify sizes.
+    const unsigned Ofs = Sh->getZExtValue();
+    const unsigned Len = Mask->getActiveBits();
+    if (Ofs + Len > X->getType()->getIntegerBitWidth()) {
+        return nullptr;
+    }
+    return Builder.CreateTrunc(
+        PseudoInst::createCall(
+            Builder, PseudoInst::Extract, X->getType(),
+            {X, Builder.getInt32(Ofs), Builder.getInt32(Len)}),
+        I->getType());
+}
+
+// Match signed bitfield extractions to `SExtract` pseudo instructions:
+//
+//   ashr (shl X, a), b          ->  SExtract(X, b-a, W-b), a <= b
+//   ashr (trunc (shr X, a)), b  ->  trunc(SExtract(X, b+a, W-b)), a+W <= 64
+//
+// where `W` is the bitfield width of the `ashr` op.  For Hexagon, the truncated
+// variant occur for `fGET*` bitfield operations applied to register pairs.
+static Value *matchSExtract(IRBuilder<> &Builder, Instruction *I) {
+    const unsigned W = I->getType()->getIntegerBitWidth();
+    Value *V, *X;
+    const APInt *A, *B;
+    // Peel of `ashr` used both matched variants.
+    if (!match(I, m_AShr(m_Value(V), m_APInt(B)))) {
+        return nullptr;
+    }
+    const unsigned ShB = B->getZExtValue();
+    ConstantInt *Len = Builder.getInt32(W - ShB);
+
+    // shl X, a; a <= b
+    if (match(V, m_Shl(m_Value(X), m_APInt(A))) and A->ule(ShB)) {
+        ConstantInt *Offset = Builder.getInt32(ShB - A->getZExtValue());
+        return PseudoInst::createCall(Builder, PseudoInst::SExtract,
+                                      X->getType(), {X, Offset, Len});
+    }
+    // trunc (shr X, a), a+w <= 64
+    if (matchTrunc64(V, V) and match(V, m_Shr(m_Value(X), m_APInt(A))) and
+        A->getZExtValue() + W <= 64) {
+        ConstantInt *Offset = Builder.getInt32(ShB + A->getZExtValue());
+        return Builder.CreateTrunc(
+            PseudoInst::createCall(Builder, PseudoInst::SExtract, X->getType(),
+                                   {X, Offset, Len}),
+            I->getType());
+    }
+    return nullptr;
+}
+
+// Match deposit bitfield operations to `Deposit` pseudo instructions.  Look for
+// the following patterns
+//
+//   or KeptBits, FieldBits
+//
+// where `FieldBits` can be expressed as `FieldBits = (F << Offset) & Mask`
+// where `F` is the value being deposited, currently the following operations
+// are supported
+//
+//   and F, Mask                 (Offset == 0)
+//   shl F, Offset               (Mask == 0xff..f00..0)
+//   and (shl F, Offset), Mask
+//
+// `KeptBits` can be optionally expressed as `KeptBits = Into & ~Mask`, either
+// way we require `KeptBits & FieldBits == 0`.
+static Value *matchDepositOperands(IRBuilder<> &Builder, Instruction *I,
+                                   Value *KeptBits, Value *FieldBits) {
+    const DataLayout &DL = I->getModule()->getDataLayout();
+    const unsigned W = I->getType()->getIntegerBitWidth();
+    APInt Mask = APInt::getAllOnes(W);
+    unsigned Offset = 0;
+    // Temp values used in matching expressions.
+    Value *X;
+    const APInt *C;
+    // For `FieldBits`, peel off operations and reduce to
+    //
+    //   FieldBits == (F << Offset) & Mask
+    //
+    Value *F = FieldBits;
+    if (match(F, m_And(m_Value(X), m_APInt(C)))) {
+        Mask &= *C;
+        F = X;
+    }
+    if (match(F, m_Shl(m_Value(X), m_APInt(C)))) {
+        Offset = C->getZExtValue();
+        Mask &= APInt::getHighBitsSet(W, W - Offset);
+        F = X;
+    }
+    // Check if `Mask` is a shifted contiguous region of 1`s, if so extract
+    // shift offset and length of region.
+    unsigned MaskOffset, Len;
+    if (!Mask.isShiftedMask(MaskOffset, Len) or MaskOffset != Offset or
+        Len == W) {
+        return nullptr;
+    }
+
+    Value *Into;
+    if (match(KeptBits, m_And(m_Value(X), m_APInt(C))) and *C == ~Mask) {
+        Into = X;
+    } else if (Mask.isSubsetOf(computeKnownBits(KeptBits, DL).Zero)) {
+        Into = KeptBits;
+    } else {
+        return nullptr;
+    }
+    return PseudoInst::createCall(
+        Builder, PseudoInst::Deposit, Into->getType(),
+        {Into, Builder.getInt32(Offset), Builder.getInt32(Len), F});
+}
+
+static Value *matchDeposit(IRBuilder<> &Builder, Instruction *I) {
+    Value *P, *Q;
+    if (!match(I, m_Or(m_Value(P), m_Value(Q)))) {
+        return nullptr;
+    }
+    // Try both permutations of operands.
+    if (Value *R = matchDepositOperands(Builder, I, P, Q)) {
+        return R;
+    }
+    return matchDepositOperands(Builder, I, Q, P);
+}
+
+static bool isBitfieldWidth(Type *Ty) {
+    return Ty->isIntegerTy(32) or Ty->isIntegerTy(64);
+}
+
+static void convertBitfieldPatternsToPseudoInst(Function &F) {
+    // Collect candidate bitfield operations in a Worklist.
+    SmallVector<Instruction *, 64> Worklist;
+    for (Instruction &I : instructions(F)) {
+        if (isBitfieldWidth(I.getType()) and
+            (I.getOpcode() == Instruction::And or
+             I.getOpcode() == Instruction::Or or
+             I.getOpcode() == Instruction::AShr)) {
+            Worklist.push_back(&I);
+        }
+    }
+    // Visit uses before definitions, so that e.g. a chain of `or`s depositing
+    // multiple fields is matched from the outermost or, while the inner `or`s
+    // are still visible to the known bits analysis.
+    for (Instruction *I : llvm::reverse(Worklist)) {
+        if (I->use_empty()) {
+            // Already dead by an earlier `erase`.
+            continue;
+        }
+        IRBuilder<> Builder(I);
+        Value *R = nullptr;
+        switch (I->getOpcode()) {
+        case Instruction::And:
+            R = matchExtract(Builder, I);
+            break;
+        case Instruction::AShr:
+            R = matchSExtract(Builder, I);
+            break;
+        case Instruction::Or:
+            R = matchDeposit(Builder, I);
+            break;
+        }
+        if (!R) {
+            continue;
+        }
+        // Erase I right away so that operands only used by it are seen as
+        // dead, and not matched themselves, when visited.
+        I->replaceAllUsesWith(R);
+        I->eraseFromParent();
+    }
+}
+
+// Convert QEMU exception calls
+//
+//   call raise_exception_ra(...),
+//   ...
+//
+// to a pseudo instruction
+//
+//   %5 = call @Exception.*(...);
+//
+// Makes the backend agnostic to what instructions or calls are used to
+// represent exceptions, and the list of sources can be expanded here.
+static void convertExceptionCallsToPseudoInst(CallInst *Call) {
+    Function *F = Call->getCalledFunction();
+    if (F->getName() == "raise_exception_ra") {
+        IRBuilder<> Builder(Call);
+        Value *Op0 = Call->getArgOperand(0);
+        Value *Op1 = Call->getArgOperand(1);
+        Call->replaceAllUsesWith(PseudoInst::createCall(
+            Builder, PseudoInst::Exception, Builder.getVoidTy(), {Op0, Op1}));
+    }
+}
+
+static void convertUserBranchInstructions(Module &M,
+                                          DominatorTreeAnalysis::Result &DT,
+                                          const ExitSet &Exits,
+                                          CallInst *Call) {
+    Function *F = Call->getCalledFunction();
+    if (F->getName() != UserPCRelBranchFunc) {
+        return;
+    }
+
+    // Make sure the user-supplied functions exist and have the correct
+    // signature.
+    Function *BranchF = M.getFunction(UserPCRelBranchFunc);
+    Function *CondF = M.getFunction(UserPCRelBranchConditionalFunc);
+    Function *FallF = M.getFunction(UserPCRelBranchFallthroughFunc);
+    if (!CondF or !FallF or BranchF->getType() != CondF->getType() or
+        FallF->getType()->getFunctionNumParams()) {
+        return;
+    }
+
+    BasicBlock *BB = Call->getParent();
+    bool DominatesAllExits = true;
+    for (BasicBlock *E : Exits) {
+        if (!DT.dominates(BB, E)) {
+            DominatesAllExits = false;
+        }
+    }
+    // If the call to the user-supplied pc-relative jump function dominates all
+    // exit blocks, then leave it be, it's a single relative jump with one exit.
+    if (DominatesAllExits) {
+        return;
+    }
+
+    // Otherwise add a fallthrough operation to each exit block.
+    for (BasicBlock *E : Exits) {
+        IRBuilder<> Builder(E->getTerminator());
+        Builder.CreateCall(FallF, {});
+    }
+
+    // And replace the current jump operation with a "conditinal" one, so
+    // QEMU knows how to chain the generated code.
+    Call->setCalledFunction(CondF);
+}
+
+//
+// Following functions help with converting between different types of
+// instructions to pseudo instructions, particularly ones that write
+// to a pointer, aka the Vec*Store pseudo instructions
+//
+
+static PseudoInst::ID instructionToStorePseudoInst(unsigned Opcode) {
+    switch (Opcode) {
+    case Instruction::Trunc:
+        return PseudoInst::VecTruncStore;
+    case Instruction::ZExt:
+        return PseudoInst::VecZExtStore;
+    case Instruction::SExt:
+        return PseudoInst::VecSExtStore;
+    case Instruction::Select:
+        return PseudoInst::VecWideCondBitselStore;
+    case Instruction::Add:
+        return PseudoInst::VecAddStore;
+    case Instruction::Sub:
+        return PseudoInst::VecSubStore;
+    case Instruction::Mul:
+        return PseudoInst::VecMulStore;
+    case Instruction::Xor:
+        return PseudoInst::VecXorStore;
+    case Instruction::Or:
+        return PseudoInst::VecOrStore;
+    case Instruction::And:
+        return PseudoInst::VecAndStore;
+    case Instruction::Shl:
+        return PseudoInst::VecShlStore;
+    case Instruction::LShr:
+        return PseudoInst::VecLShrStore;
+    case Instruction::AShr:
+        return PseudoInst::VecAShrStore;
+    default:
+        return PseudoInst::Invalid;
+    }
+}
+
+static PseudoInst::ID pseudoInstToStorePseudoInst(PseudoInst::ID Inst) {
+    switch (Inst) {
+    case PseudoInst::VecNot:
+        return PseudoInst::VecNotStore;
+    case PseudoInst::VecAddScalar:
+        return PseudoInst::VecAddScalarStore;
+    case PseudoInst::VecSubScalar:
+        return PseudoInst::VecSubScalarStore;
+    case PseudoInst::VecMulScalar:
+        return PseudoInst::VecMulScalarStore;
+    case PseudoInst::VecXorScalar:
+        return PseudoInst::VecXorScalarStore;
+    case PseudoInst::VecOrScalar:
+        return PseudoInst::VecOrScalarStore;
+    case PseudoInst::VecAndScalar:
+        return PseudoInst::VecAndScalarStore;
+    case PseudoInst::VecShlScalar:
+        return PseudoInst::VecShlScalarStore;
+    case PseudoInst::VecLShrScalar:
+        return PseudoInst::VecLShrScalarStore;
+    case PseudoInst::VecAShrScalar:
+        return PseudoInst::VecAShrScalarStore;
+    case PseudoInst::VecWideCondBitsel:
+        return PseudoInst::VecWideCondBitselStore;
+    case PseudoInst::VecSplat:
+        return PseudoInst::VecSplatStore;
+    default:
+        return PseudoInst::Invalid;
+    }
+}
+
+static PseudoInst::ID intrinsicToStorePseudoInst(unsigned IntrinsicID) {
+    using PseudoInst::ID;
+    switch (IntrinsicID) {
+    case Intrinsic::sadd_sat:
+        return PseudoInst::VecSignedSatAddStore;
+    case Intrinsic::ssub_sat:
+        return PseudoInst::VecSignedSatSubStore;
+    case Intrinsic::fshr:
+        return PseudoInst::VecFunnelShrStore;
+    case Intrinsic::abs:
+        return PseudoInst::VecAbsStore;
+    case Intrinsic::smax:
+        return PseudoInst::VecSignedMaxStore;
+    case Intrinsic::umax:
+        return PseudoInst::VecUnsignedMaxStore;
+    case Intrinsic::smin:
+        return PseudoInst::VecSignedMinStore;
+    case Intrinsic::umin:
+        return PseudoInst::VecUnsignedMinStore;
+    case Intrinsic::ctlz:
+        return PseudoInst::VecCtlzStore;
+    case Intrinsic::cttz:
+        return PseudoInst::VecCttzStore;
+    case Intrinsic::ctpop:
+        return PseudoInst::VecCtpopStore;
+    default:
+        return PseudoInst::Invalid;
+    }
+}
+
+// For binary/unary ops on vectors where the result is stored to a
+// pointer
+//
+//   %3 = <NxM> %1 [op] <NxM> %2
+//   store <NxM> %3, ptr %0
+//
+// to
+//
+//   call @Vec[Op]Store.*(%0, %1, %2)
+//
+// This deals with the duality of pointers and vectors, and
+// simplifies the backend.  We previously kept a map on the
+// side to propagate "vector"-ness from %3 to %4 via the store,
+// no longer!
+static void convertVecStoreToPseudoInst(InstructionVector &InstToErase,
+                                        Module &M, StoreInst *Store) {
+    Value *ValueOp = Store->getValueOperand();
+    Type *ValueTy = ValueOp->getType();
+    if (!ValueTy->isVectorTy()) {
+        return;
+    }
+
+    // Ensure store and binary op. are in the same basic
+    // block since the op. is moved to the store.
+    bool InSameBB =
+        cast<Instruction>(ValueOp)->getParent() == Store->getParent();
+    if (!InSameBB) {
+        return;
+    }
+
+    SmallVector<Value *, 3> Args;
+    Value *PtrOp = Store->getPointerOperand();
+    if (auto *BinOp = dyn_cast<BinaryOperator>(ValueOp)) {
+        Instruction *Inst = cast<Instruction>(ValueOp);
+        PseudoInst::ID NewInst =
+            instructionToStorePseudoInst(BinOp->getOpcode());
+        IRBuilder<> Builder(Store);
+        // Add one to account for extra store pointer argument of Vec*Store
+        // pseudo instructions.
+        const uint8_t SharedArgCount = PseudoInst::argCount(NewInst) - 1;
+        Args.push_back(PtrOp);
+        for (unsigned I = 0; I < SharedArgCount; ++I) {
+            Value *Op = Inst->getOperand(I);
+            Args.push_back(Op);
+        }
+        PseudoInst::createCall(Builder, NewInst, Builder.getVoidTy(), Args);
+    } else if (auto *Call = dyn_cast<CallInst>(ValueOp)) {
+        Function *F = Call->getCalledFunction();
+        PseudoInst::ID OldInst = PseudoInst::fromCall(Call);
+        if (OldInst != PseudoInst::Invalid) {
+            // Map scalar vector pseudo instructions to store variants
+            PseudoInst::ID NewInst = pseudoInstToStorePseudoInst(OldInst);
+            if (NewInst == PseudoInst::Invalid) {
+                return;
+            }
+            IRBuilder<> Builder(Store);
+            Args.push_back(PtrOp);
+            for (Value *Op : Call->args()) {
+                Args.push_back(Op);
+            }
+            if (NewInst == PseudoInst::VecSplatStore) {
+                // When converting a `VecSplat` to a `VecSplatStore` we lose the
+                // vector type and therefore size information, append the vector
+                // size as a last argument.
+                auto *VecTy = cast<VectorType>(ValueTy);
+                const uint64_t Bytes =
+                    compat::getVectorElementCount(VecTy) *
+                    VecTy->getElementType()->getIntegerBitWidth() / 8;
+                Args.push_back(Builder.getInt64(Bytes));
+            }
+            PseudoInst::createCall(Builder, NewInst, Builder.getVoidTy(), Args);
+        } else if (F->isIntrinsic()) {
+            Instruction *Inst = cast<Instruction>(ValueOp);
+            PseudoInst::ID NewInst =
+                intrinsicToStorePseudoInst(F->getIntrinsicID());
+            if (NewInst == PseudoInst::Invalid) {
+                return;
+            }
+            // Add one to account for extra store pointer argument of Vec*Store
+            // pseudo instructions.
+            const uint8_t SharedArgCount = PseudoInst::argCount(NewInst) - 1;
+            IRBuilder<> Builder(Store);
+            Args.push_back(PtrOp);
+            for (unsigned I = 0; I < SharedArgCount; ++I) {
+                Args.push_back(Inst->getOperand(I));
+            }
+            PseudoInst::createCall(Builder, NewInst, Builder.getVoidTy(), Args);
+        }
+    } else if (auto *Load = dyn_cast<LoadInst>(ValueOp)) {
+        auto *VecTy = cast<VectorType>(Load->getType());
+        auto *IntTy = cast<IntegerType>(VecTy->getElementType());
+        uint32_t LlvmSize = IntTy->getBitWidth();
+        uint32_t VectorElements = compat::getVectorElementCount(VecTy);
+        IRBuilder<> Builder(Store);
+        // The size of llvm.memcpy is in bytes
+        auto *Size = Builder.getInt64(LlvmSize * VectorElements / 8);
+        Builder.CreateMemCpy(Store->getPointerOperand(),
+                             Store->getPointerAlignment(M.getDataLayout()),
+                             Load->getPointerOperand(),
+                             Load->getPointerAlignment(M.getDataLayout()),
+                             Size);
+    } else {
+        auto *Inst = dyn_cast<Instruction>(ValueOp);
+        if (!Inst) {
+            return;
+        }
+
+        PseudoInst::ID NewInst =
+            instructionToStorePseudoInst(Inst->getOpcode());
+        if (NewInst == PseudoInst::Invalid) {
+            return;
+        }
+        // Add one to account for extra store pointer argument of Vec*Store
+        // pseudo instructions.
+        const uint8_t SharedArgCount = PseudoInst::argCount(NewInst) - 2;
+
+        assert(SharedArgCount > 0 and
+               SharedArgCount <= (uint8_t)Inst->getNumOperands());
+        IRBuilder<> Builder(Store);
+        SmallVector<Value *, 8> Args;
+        auto SizeTy = Type::getInt8Ty(M.getContext());
+        Args.push_back(ConstantInt::get(
+            SizeTy,
+            cast<VectorType>(ValueTy)->getElementType()->getIntegerBitWidth()));
+        Args.push_back(PtrOp);
+        for (uint8_t I = 0; I < SharedArgCount; ++I) {
+            Args.push_back(Inst->getOperand(I));
+        }
+        PseudoInst::createCall(Builder, NewInst, Builder.getVoidTy(), Args);
+    }
+
+    // Remove store instructions, this ensures DCE can cleanup the rest, we also
+    // remove ValueOp here since if it's a call or load since those aren't
+    // cleaned up by DCE.
+    InstToErase.push_back(Store);
+    if (isa<LoadInst>(ValueOp) or isa<CallInst>(ValueOp)) {
+        InstToErase.push_back(cast<Instruction>(ValueOp));
+    }
+}
diff --git a/subprojects/helper-to-tcg/src/PrepareForTcgPass/TcgInstructionSelection.hpp b/subprojects/helper-to-tcg/src/PrepareForTcgPass/TcgInstructionSelection.hpp
new file mode 100644
index 0000000000..3b5e26bddc
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/PrepareForTcgPass/TcgInstructionSelection.hpp
@@ -0,0 +1,25 @@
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
+#include <llvm/IR/PassManager.h>
+
+struct VectorLayout;
+
+void tcgInstructionSelection(llvm::Module &M, llvm::ModuleAnalysisManager &MAM,
+                             const VectorLayout &VL);
-- 
2.52.0


