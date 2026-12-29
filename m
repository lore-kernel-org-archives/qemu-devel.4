Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81684606A690
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=dOkTIA1e;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=r2gg/lX1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=IJKd1E+IrM3EbvprwWMljuRr4GxA7+pbLhIMYxRkq5c=; b=dOkTIA1eWHDIbdejA/mQga
	/hcKX0MRfSqqH/u819bJZsC16yzUIHIzJNKjUWjnOnhGCsnWw+CBshHOCZVVrsDR8DI+mSaZQFXFP
	CjTdiOUkyRvoXcHXAR/bqONpVYqRO84tjaXKrELNGGrfbjAhkTadUhF9upJ71jOeX1axx/Q7YaB2G
	AgcViE8bSkTIzgJPf7l9rsWPYHZsIHrVkLHbecR2FFFkAv/jwV6zFi/q4Q8coDExU068pm/6wcm/0
	NIRvfLpV4hVR7RNuLCcZ3rMAonmqXh5UYp858O8YO7fN+ZKNPQd4UPfoec4Nembq4ONtzvBSjlgsF
	VufXQvW22RyA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibwg-0006J8-4x; Tue, 29 Dec 2026 13:29:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibva-0004rk-Bv
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:11 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvS-00033l-2C
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=IJKd1E+IrM3EbvprwWMljuRr4GxA7+pbLhIMYxRkq5c=; b=r2gg/lX1LeEU97J
 lVD6k3cWr7ySrVn6GuxZNms+OlZrxJ4WlNf1gnq9HCS4aXUnzvomiZhHcYb1uRlepyg2PBCZ07ipb
 Mu5lfwMxhGAbwl+WtPy2cn0mwrHCVjVFM43T4vq+fTNXXnJwvWkmygPARRjOyAXBBYmdjq0tXv1qB
 Ls=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 35/56] helper-to-tcg: TcgGenPass, linearize basic blocks
Date: Tue, 29 Dec 2026 19:32:50 +0100
Message-ID: <20261229183312.27880-36-anjo@rev.ng>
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

Passes over the IR that will follow all depend on a specific iteration
order over the IR that must match between passes, establish that
iteration order.  Also replace conditional branches with a pseudo
instruction closer in semantics to TCG, this breaks the IR verification,
but as this is the last transformation of the IR in this tool that's
acceptable.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 subprojects/helper-to-tcg/meson.build         |   1 +
 .../src/TcgGenPass/LinearizeBlocks.cpp        | 125 ++++++++++++++++++
 .../src/TcgGenPass/LinearizeBlocks.hpp        |  34 +++++
 .../src/TcgGenPass/TcgGenPass.cpp             |  11 +-
 4 files changed, 170 insertions(+), 1 deletion(-)
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/LinearizeBlocks.cpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/LinearizeBlocks.hpp

diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index c04cfb992e..d37262b21a 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -51,6 +51,7 @@ sources = [
     'src/PrepareForTcgPass/IdentityMap.cpp',
     'src/TcgGenPass/TcgGenPass.cpp',
     'src/TcgGenPass/TcgEmit.cpp',
+    'src/TcgGenPass/LinearizeBlocks.cpp',
 ]
 
 clang = bindir / 'clang'
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/LinearizeBlocks.cpp b/subprojects/helper-to-tcg/src/TcgGenPass/LinearizeBlocks.cpp
new file mode 100644
index 0000000000..2755477191
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/LinearizeBlocks.cpp
@@ -0,0 +1,125 @@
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
+#include "LinearizeBlocks.hpp"
+#include "LlvmCompat.hpp"
+#include "PseudoInst.hpp"
+
+#include <llvm/ADT/PostOrderIterator.h>
+#include <llvm/ADT/SmallPtrSet.h>
+#include <llvm/ADT/SmallSet.h>
+#include <llvm/ADT/SmallVector.h>
+#include <llvm/Analysis/RegionInfo.h>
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
+#include <llvm/IR/PassManager.h>
+#include <llvm/IR/PatternMatch.h>
+#include <llvm/Support/Casting.h>
+
+using namespace llvm;
+using namespace PatternMatch;
+
+// Save instructions to be removed to not break iteration.
+using InstructionVector = SmallVector<Instruction *, 16>;
+
+// Fold
+//
+//   %0 = icmp %cond, iN %lhs, iN %rhs
+//   ...
+//   br %0, %true, %false
+//
+// into
+//
+//   call @Brcond(%cond, %lhs, %rhs, %true, %false)
+//
+// This allows us to directly map `@Brcond` into its TCG equivalent, and gives
+// us better TCG code in the end, but it comes at a heavy cost.
+//
+// `@Brcond` is not an LLVM branch instruction and by replacing `br` we break
+// the IR making it non-iterable from the `Function`. This is ok as we linearize
+// the block order here and will only iterate over the linearized blocks going
+// forward.  No further passes will run after this point.
+//
+// The main benefit to this transformation is simpler register allocation. If
+// the folding is instead done at TCG emission time, after TCG temporaries have
+// been allocated, we might accidendaly branch on incorrect values if the `icmp`
+// operands were deemed "dead" and reused, so the register allocator would have
+// to take the `br` <-> `icmp` link into account.
+static void convertICmpBrToBrcond(InstructionVector &InstToErase,
+                                  Instruction *I) {
+    // `icmp` instructions on integers whos only users are branching
+    // instructions can be folded into a `@Brcond`.
+    auto *ICmp = dyn_cast<ICmpInst>(I);
+    auto IsBranch = [](const User *U) { return compat::isBranch(U); };
+    if (!ICmp or !ICmp->getOperand(0)->getType()->isIntegerTy() or
+        !all_of(ICmp->users(), IsBranch)) {
+        return;
+    }
+
+    auto *CmpIntTy = cast<IntegerType>(ICmp->getOperand(0)->getType());
+    for (User *U : ICmp->users()) {
+        auto *Br = cast<Instruction>(U);
+        IRBuilder<> Builder(Br);
+        auto *True = BlockAddress::get(Br->getSuccessor(0));
+        auto *False = BlockAddress::get(Br->getSuccessor(1));
+        PseudoInst::createCall(
+            Builder, PseudoInst::Brcond, Builder.getVoidTy(),
+            {ConstantInt::get(CmpIntTy, ICmp->getPredicate()),
+             ICmp->getOperand(0), ICmp->getOperand(1), True, False});
+        // Insert an unreachable as a block terminator to keep LLVM happy, in
+        // the event that this block ends up in the verifier, the backend will
+        // no-op it.
+        Builder.CreateUnreachable();
+        InstToErase.push_back(Br);
+    }
+    InstToErase.push_back(ICmp);
+}
+
+LinearBlocks linearizeAndOptimizeBlocks(Function &F) {
+    assert(!F.isDeclaration());
+
+    LinearBlocks Blocks{};
+
+    InstructionVector InstToErase;
+
+    // "Linearize" basic blocks by flattening a reverse-post-order iteration
+    // into an array, this array will be used by subsequent parts of the backend
+    // to iterate over basic blocks.
+    for (BasicBlock *BB : ReversePostOrderTraversal<Function *>(&F)) {
+        Blocks.push_back(BB);
+        for (Instruction &I : *BB) {
+            convertICmpBrToBrcond(InstToErase, &I);
+        }
+    }
+
+    // Finally clean up instructions we need to remove manually
+    for (Instruction *I : InstToErase) {
+        I->eraseFromParent();
+    }
+
+    return Blocks;
+}
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/LinearizeBlocks.hpp b/subprojects/helper-to-tcg/src/TcgGenPass/LinearizeBlocks.hpp
new file mode 100644
index 0000000000..b269ed593e
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/LinearizeBlocks.hpp
@@ -0,0 +1,34 @@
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
+#include <llvm/ADT/SmallVector.h>
+#include <llvm/IR/PassManager.h>
+
+namespace llvm {
+class BasicBlock;
+class Function;
+class Module;
+} // namespace llvm
+
+using LinearBlocks = llvm::SmallVector<llvm::BasicBlock *, 16>;
+
+// Return an array of basic blocks representing the final ordering of blocks.
+// Simple optimizations which in one way or another break the IR will be
+// included here as a part of the backend pass.
+LinearBlocks linearizeAndOptimizeBlocks(llvm::Function &F);
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp b/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
index 8779b1c52f..b0d7ec09eb 100644
--- a/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
@@ -19,6 +19,7 @@
 #include "CmdLineCategories.hpp"
 #include "Error.hpp"
 #include "HelperName.hpp"
+#include "LinearizeBlocks.hpp"
 #include "LlvmCompat.hpp"
 #include "MapAnnotationAnalysis.hpp"
 #include "MapDebugInfoAnalysis.hpp"
@@ -155,7 +156,15 @@ static Expected<TranslatedFunction> translateFunction(
     // Following block of function calls make up the majority of the backend,
     // the rest is mostly string emission.
     {
-        // Populated in coming commits.
+        // Linearize blocks by putting them into a vector.  The LLVM IR is
+        // broken by replacing branches with pseudo instructions.
+        const LinearBlocks Blocks = linearizeAndOptimizeBlocks(*F);
+        LLVM_DEBUG({
+            dbgs() << "Translating " << F->getName() << "\n";
+            for (auto &BB : Blocks) {
+                dbgs() << *BB << "\n";
+            }
+        });
     }
 
     SmallVector<TcgV, 4> CArgs;
-- 
2.52.0


