Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4547D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=bFPenIeI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=gYW6XI/Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=qZsLTq7Q5MzuC6FGO17ac+cu+mcYT+adJH3q+S3w4W0=; b=bFPenIeIsxqYeZdmmYVIG5
	TviSW8fY3jpUTnNszXnNImiSSIfC3km4tMdQSPBfZn9dfzaza4S3FZnes7cfkvJpd4Eb473dhJk2K
	sU9D24LRhpWRaOoCk0AbRe1rzgoq/NVjAp6JEalN/e3AmkgQXgcLeBx33/QfPxNeSE1SV8oHD4/IF
	jfWcSar0l6KQvxQ2ATLEOu88v7LrbjbtaMYJ24kc+eJiLtBh9SHGN+7XUMogMXt3ZXM820KimB6t/
	/2ol0c/17d24yXpyP10IO9hgFJ5OEIP9y9HC6rR0xk2JZQ/3ViXpeNM93KBPCdY2wv1CZzQ4o4Wbn
	hTyqzsteU7tw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibwL-0005gk-84; Tue, 29 Dec 2026 13:28:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvD-0004fv-GV
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:55 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvB-0001qu-2i
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=qZsLTq7Q5MzuC6FGO17ac+cu+mcYT+adJH3q+S3w4W0=; b=gYW6XI/ZjiDdz9Q
 mjKc1RrcpBdvdmCTyqocsBBBDSVBg2KFLrmaT5UGKlwmT127Xi3RStoUzSRsy9+5CFcl8njOrIkBM
 tSe66c0cJXA16ckz2j57jJRQQSzycMZiCGTFSAtB1FKWiYpHXkUlIF7tZR6128L2SX/E5gZZV2TLv
 ms=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 25/56] helper-to-tcg: PrepareForTcgPass,
 remove unsupported functions
Date: Tue, 29 Dec 2026 19:32:40 +0100
Message-ID: <20261229183312.27880-26-anjo@rev.ng>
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

Make another pass over the functions in the module to simplify
downstream passes.

Functions with indirect calls aren't handled properly during TCG
instruction selection, and are ignored in the backend, filter
them early.

Next, remove functions with loops as a simplifying assumption for
TCG register allocation, the absence of cycles simplifies our
"best-effort" allocation algorithm.  Functions with cycles
post-optimization are usually quite "complicated" and might be
better suited as helpers anyway.

Lastly, remove functions with either more than one return
instruction, or a return instruction that's not at the end of the
function.

Signed-off-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alessandro Di Federico <ale@rev.ng>
---
 .../PrepareForTcgPass/PrepareForTcgPass.cpp   | 81 +++++++++++++++++++
 1 file changed, 81 insertions(+)

diff --git a/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp b/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
index 4dc1377f8a..bd88e5df27 100644
--- a/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
+++ b/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
@@ -17,8 +17,12 @@
 
 #include "PrepareForTcgPass.hpp"
 
+#include <llvm/ADT/PostOrderIterator.h>
+#include <llvm/ADT/SCCIterator.h>
+#include <llvm/ADT/SmallPtrSet.h>
 #include <llvm/ADT/SmallVector.h>
 #include <llvm/IR/Function.h>
+#include <llvm/IR/InstIterator.h>
 #include <llvm/IR/Instructions.h>
 #include <llvm/IR/Module.h>
 #include <llvm/Support/CommandLine.h>
@@ -26,6 +30,82 @@
 
 using namespace llvm;
 
+// Post-optimization, make another pass over the functions in the module and
+// drop anything unsupported by downstream part of the pipeline. Functions with
+// cycles are removed for three primary reasons:
+//
+//   * As a simplifying assumption for register allocation which occurs down
+//     the line, and;
+//
+//   * If a function contains cycles post-optimization neither unrolling or
+//     loop vectorization were deemed beneficial, and the function _might_ be
+//     better suited as a helper anyway.
+//
+//   * Translation of backedges as TCG branches (tcg_gen_br*()) proved slower
+//     than the helper counterpart.  Translation-time "for (...)" loops are
+//     still worthwhile but not something we handle currently.
+
+static bool hasSingleTerminatingReturn(Function &F) {
+    ReversePostOrderTraversal<Function *> RPOT(&F);
+    BasicBlock *Exit = nullptr;
+    BasicBlock *Last = nullptr;
+    for (BasicBlock *BB : RPOT) {
+        if (isa<ReturnInst>(BB->getTerminator())) {
+            if (Exit) {
+                return false;
+            }
+            Exit = BB;
+        }
+        Last = BB;
+    }
+    return Exit and Exit == Last;
+}
+
+static void removeUnsupportedFunctions(Module &M, ModuleAnalysisManager &MAM) {
+    SmallPtrSet<Function *, 16> FunctionsToRemove;
+    for (Function &F : M) {
+        if (F.isDeclaration()) {
+            continue;
+        }
+        // Drop functions with indirect calls, or vectors of pointers, these
+        // break TCG instruction selection and the backend.
+        for (Instruction &I : instructions(F)) {
+            auto *Call = dyn_cast<CallBase>(&I);
+            if (Call && !Call->getCalledFunction()) {
+                FunctionsToRemove.insert(&F);
+                break;
+            }
+            if (I.getType()->isPtrOrPtrVectorTy() and
+                I.getType()->isVectorTy()) {
+                FunctionsToRemove.insert(&F);
+                break;
+            }
+        }
+        // Previously we relied on `UnifyFunctionExitNodes` (which was dropped
+        // in LLVM 22) to guarantee a single terminating `return`, nowadays the
+        // default O2 pipeline does a good enough job and we only have to reject
+        // functions with multiple exits or a non-terminating-block exit.
+        if (!hasSingleTerminatingReturn(F)) {
+            FunctionsToRemove.insert(&F);
+            continue;
+        }
+        // Drop functions with cycles by iterating over all Strongly Connected
+        // Components (SCCs), a SCC implies the existence of loops if: it has
+        // more than one node, or; it has a self-edge.
+        for (auto It = scc_begin(&F); !It.isAtEnd(); ++It) {
+            if (It.hasCycle()) {
+                FunctionsToRemove.insert(&F);
+                break;
+            }
+        }
+    }
+
+    for (Function *F : FunctionsToRemove) {
+        F->setComdat(nullptr);
+        F->deleteBody();
+    }
+}
+
 // A `switch` instruction covering all values still has a default branch that is
 // just an empty block with a `unreachable`.  Drop the `unreachable` block.
 static void dropUnreachableSwitchDefaults(Function &F) {
@@ -58,5 +138,6 @@ PreservedAnalyses PrepareForTcgPass::run(Module &M,
     for (Function &F : M) {
         dropUnreachableSwitchDefaults(F);
     }
+    removeUnsupportedFunctions(M, MAM);
     return PreservedAnalyses::none();
 }
-- 
2.52.0


