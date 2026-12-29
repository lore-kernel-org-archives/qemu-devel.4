Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0010A606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:29:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=Na/sDKqC;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=EgX1YWYq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=BwWX9VhxkuJE+ELIhtR8F1TTfOgAMpn5NUbt3ihac74=; b=Na/sDKqCgMrQIKuQg9I47I
	PSO5DRVQCvdKiz4dUgGw2bQEC7P+Vg+KBld9XyYQbpQeVcGbFvFVHB6IAanL3xVjIDNeNSx1MiZva
	Y5OzuvaVBgY/98cw9oivLWrqxd6b/BpY9yojeStY46Cxx40lIyqQmEZ1f/UAxWw4azkQbjmiDWx3X
	P+5TnMdjPJRLihi3kX8hVBvVkmy4/CLMCz4HWUTfO5aPec97GEfqkGz/KWetE1vajp5FAutv/AW9c
	Os1S69UgEz8kQoSUh4HfNJEQCQEQRvDc72Qddsjs/SIUL/m4E0bXA5gUhktaaTEVJIFgMWfFi9z9H
	mFLGKqWaEN/Q==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibwU-0005xq-Nd; Tue, 29 Dec 2026 13:29:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvT-0004jf-2g
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:03 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvH-0002OG-Uw
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=BwWX9VhxkuJE+ELIhtR8F1TTfOgAMpn5NUbt3ihac74=; b=EgX1YWYqoZZx3Os
 td8HEZU6NtnTedabaAMkjjB8ZfvbMcTcR45fMN/Zt+IA78sJaQdObJXP7EW8/CTs/QfuZfKJQVMxW
 BtoaOgn74jPECD7l9cgEdNneVP/WaIjh9asFU3k4+X3zDHqdfpRitLkjbSWOOzBVJjzglTTkCVje4
 Yg=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 29/56] helper-to-tcg: PrepareForTcgPass,
 identity map trivial expressions
Date: Tue, 29 Dec 2026 19:32:44 +0100
Message-ID: <20261229183312.27880-30-anjo@rev.ng>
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

Transformation of the IR, identity mapping expressions which
would amount to nothing more than a move when emitted as TCG, but is
required in LLVM IR to not break the IR.

Trivial expressions are mapped to a `@IdentityMap` pseudo instruction
allowing them to be dealt with in a uniform manner down the line.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 subprojects/helper-to-tcg/meson.build         |   1 +
 .../src/PrepareForTcgPass/IdentityMap.cpp     | 102 ++++++++++++++++++
 .../src/PrepareForTcgPass/IdentityMap.hpp     |  39 +++++++
 .../PrepareForTcgPass/PrepareForTcgPass.cpp   |   4 +
 4 files changed, 146 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForTcgPass/IdentityMap.cpp
 create mode 100644 subprojects/helper-to-tcg/src/PrepareForTcgPass/IdentityMap.hpp

diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index 3af9cbb3c7..d079fe3789 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -48,6 +48,7 @@ sources = [
     'src/PrepareForTcgPass/PrepareForTcgPass.cpp',
     'src/PrepareForTcgPass/TransformGEPs.cpp',
     'src/PrepareForTcgPass/TcgInstructionSelection.cpp',
+    'src/PrepareForTcgPass/IdentityMap.cpp',
 ]
 
 clang = bindir / 'clang'
diff --git a/subprojects/helper-to-tcg/src/PrepareForTcgPass/IdentityMap.cpp b/subprojects/helper-to-tcg/src/PrepareForTcgPass/IdentityMap.cpp
new file mode 100644
index 0000000000..a81ee8a429
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/PrepareForTcgPass/IdentityMap.cpp
@@ -0,0 +1,102 @@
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
+#include "IdentityMap.hpp"
+#include "PseudoInst.hpp"
+#include "TcgType.hpp"
+
+#include <llvm/ADT/SmallVector.h>
+#include <llvm/IR/IRBuilder.h>
+#include <llvm/IR/InstIterator.h>
+#include <llvm/IR/Instruction.h>
+#include <llvm/IR/Value.h>
+
+using namespace llvm;
+
+void identityMap(Module &M, Function &F) {
+    SmallVector<Instruction *, 8> InstToErase;
+
+    for (Instruction &I : instructions(F)) {
+        auto *ZExt = dyn_cast<ZExtInst>(&I);
+        if (ZExt) {
+            // Identity map small zero extensions.
+            auto *SrcIntTy =
+                dyn_cast<IntegerType>(ZExt->getOperand(0)->getType());
+            auto *DstIntTy = dyn_cast<IntegerType>(ZExt->getType());
+            if (!SrcIntTy or !DstIntTy) {
+                continue;
+            }
+
+            auto SrcSize = ValueSize::fromLlvmType(SrcIntTy);
+            auto DstSize = ValueSize::fromLlvmType(DstIntTy);
+            if (!SrcSize or !DstSize) {
+                continue;
+            }
+
+            // TODO: Hack again to get bit width from icmp arguments, should
+            // widen in canonicalization phase.
+            if (SrcSize->LlvmBitWidth == 1) {
+                auto *ICmp = dyn_cast<ICmpInst>(ZExt->getOperand(0));
+                if (ICmp) {
+                    auto *ICmpOp = ICmp->getOperand(0);
+                    auto OpSize = ValueSize::fromLlvmType(
+                        cast<IntegerType>(ICmpOp->getType()));
+                    if (!OpSize) {
+                        continue;
+                    }
+                    SrcSize = *OpSize;
+                }
+            }
+
+            // Only identity map when TCG sizes match.
+            if (SrcSize->TcgBitWidth != DstSize->TcgBitWidth) {
+                continue;
+            }
+
+            IRBuilder<> Builder(&I);
+            ZExt->replaceAllUsesWith(
+                PseudoInst::createCall(Builder, PseudoInst::IdentityMap,
+                                       DstIntTy, {ZExt->getOperand(0)}));
+            InstToErase.push_back(&I);
+        } else if (auto *Load = dyn_cast<LoadInst>(&I);
+                   Load and Load->getType()->isVectorTy()) {
+            // Identity map pointer-to-vector loads.  In C vector arguments are
+            // passed as `void *` just as a decayed array-pointer, these produce
+            // loads in the IR mapping from "pointer to vector" to "vector".
+            // These loads are not needed in TCG as we still refer to vectors by
+            // their pointer.
+            Value *Ptr = Load->getPointerOperand();
+            IRBuilder<> Builder(&I);
+            Load->replaceAllUsesWith(PseudoInst::createCall(
+                Builder, PseudoInst::IdentityMap, Load->getType(), {Ptr}));
+            InstToErase.push_back(&I);
+        } else if (isa<FreezeInst>(&I)) {
+            // Identity map freeze instructions, which turn `undef` and `poison`
+            // values into arbitrary valid values.  `undef` is encountered
+            // specifically for vectors which are mapped to `0` in later passes.
+            IRBuilder<> Builder(&I);
+            I.replaceAllUsesWith(
+                PseudoInst::createCall(Builder, PseudoInst::IdentityMap,
+                                       I.getType(), {I.getOperand(0)}));
+            InstToErase.push_back(&I);
+        }
+    }
+
+    for (Instruction *I : InstToErase) {
+        I->eraseFromParent();
+    }
+}
diff --git a/subprojects/helper-to-tcg/src/PrepareForTcgPass/IdentityMap.hpp b/subprojects/helper-to-tcg/src/PrepareForTcgPass/IdentityMap.hpp
new file mode 100644
index 0000000000..6c6117b674
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/PrepareForTcgPass/IdentityMap.hpp
@@ -0,0 +1,39 @@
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
+#include <llvm/IR/Function.h>
+#include <llvm/IR/Module.h>
+
+//
+// Transformation of the input function IR, taking what would become trivial unary
+// operations and maps them to a single @IdentityMap pseudo instruction.
+//
+// To motivate further, in order to produce nice IR on the other end, generally
+// the operands of these trivial expressions needs to be forwarded and treated
+// as the destination value (identity mapped).  However, directly removing these
+// instructions will result in broken LLVM IR (consider zext i8, i32 where both
+// the source and destination would map to TCGv_i32).
+//
+// Moreover, handling these identity mapped values in an adhoc way quickly
+// becomes cumbersome and spreads throughout the codebase.  Therefore,
+// introducing @IdentityMap allows code further down the pipeline to ignore the
+// source of the identity map.
+//
+
+void identityMap(llvm::Module &M, llvm::Function &F);
diff --git a/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp b/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
index 6f36b90b7d..71e6aecfa6 100644
--- a/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
+++ b/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
@@ -16,6 +16,7 @@
 //
 
 #include "PrepareForTcgPass.hpp"
+#include "IdentityMap.hpp"
 #include "MapDebugInfoAnalysis.hpp"
 #include "MapTcgGlobalAnalysis.hpp"
 #include "TcgInstructionSelection.hpp"
@@ -170,6 +171,9 @@ PreservedAnalyses PrepareForTcgPass::run(Module &M,
         transformGEPs(M, F, Mappings.Globals, Mappings.TypeIndexMap, DebugInfo);
     }
     tcgInstructionSelection(M, MAM, VL);
+    for (Function &F : M) {
+        identityMap(M, F);
+    }
     // The mapping table is unchanged, and the generated pseudo instructions
     // refer to the type indices assigned by this analysis.
     PreservedAnalyses PA;
-- 
2.52.0


