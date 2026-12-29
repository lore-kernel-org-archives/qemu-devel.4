Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71AE7606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=I06eW+Ox;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=hEqrJa/R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=7KkYGZ7by5KyiFCFQnQ8UTljGuLK4r2JbP28RGn1ilk=; b=I06eW+OxN3v/CHdvS1wEK7
	K14UeehOdinNF+B0Vm44zLAY9mqeOnZknYzt7IGRuZ7P5iWk/pgBvQQqS2RHwZlRUr8QMnvaH+212
	huWKGT3qRizqp9ZA3/sufCPhN/liR0Oco+o/w2mNqQqfHkUxpPlA39juSzlijjMeHFjbnWNDxwvrg
	sahE1DHaAXhP+mspf4ZGZ+XtOYpI+kwzM6tZ6sxw0+cl6S/ydCLqxSZHrwZ/CgNA8hQZeZdjCxpVn
	8jxe+lmWXIWYxSNOLPQujLA6QSz/cqgmp8JMqqu/xEpkboxi4Uym+9ybRG5xO8ZeGPAC8y49Lo4YA
	KXbb/mVJR1Gw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibyB-0002to-03; Tue, 29 Dec 2026 13:30:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvD-0004fu-Ga
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:55 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibv9-0001hp-F8
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=7KkYGZ7by5KyiFCFQnQ8UTljGuLK4r2JbP28RGn1ilk=; b=hEqrJa/RPX3yzXQ
 cACSG9WPNWa7CL7VdiahGgZm8u/uO2Y5un1nZD2+alTz8YyMsqxaqve2Kh70nwA6XVP3E1zw10jLX
 VLPYOsJqbmcpAj2FugR/mvYpV2Gn5eOCD47ORF3OsB3RNrNi97BzS+yYFjorf1bB414ltbZyU04Hm
 BM=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 24/56] helper-to-tcg: PrepareForTcgPass,
 drop empty switch blocks
Date: Tue, 29 Dec 2026 19:32:39 +0100
Message-ID: <20261229183312.27880-25-anjo@rev.ng>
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

For `switch`es where every possible value is covered, an empty default
branch is still present with an `unreachable` instruction, these often
occur for smaller integer types (i2, i4, ...).  This `unreachable`
block passes through to the backend and results in an extra branch to an
empty block, as we treat `unreachable` as no-op.

Drop the empty block and replace the default with the successor of the
last block.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 .../PrepareForTcgPass/PrepareForTcgPass.cpp   | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp b/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
index af8bd9a467..4dc1377f8a 100644
--- a/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
+++ b/subprojects/helper-to-tcg/src/PrepareForTcgPass/PrepareForTcgPass.cpp
@@ -17,11 +17,46 @@
 
 #include "PrepareForTcgPass.hpp"
 
+#include <llvm/ADT/SmallVector.h>
+#include <llvm/IR/Function.h>
+#include <llvm/IR/Instructions.h>
+#include <llvm/IR/Module.h>
 #include <llvm/Support/CommandLine.h>
+#include <llvm/Transforms/Utils/BasicBlockUtils.h>
 
 using namespace llvm;
 
+// A `switch` instruction covering all values still has a default branch that is
+// just an empty block with a `unreachable`.  Drop the `unreachable` block.
+static void dropUnreachableSwitchDefaults(Function &F) {
+    SmallVector<BasicBlock *, 4> DeadBlocks;
+    for (BasicBlock &BB : F) {
+        auto *Switch = dyn_cast<SwitchInst>(BB.getTerminator());
+        if (!Switch or Switch->getNumCases() == 0) {
+            continue;
+        }
+        // NOTE: SwitchInst::defaultDestUnreachable() was added in LLVM 21, just
+        // do it manually.
+        auto *Default = Switch->getDefaultDest();
+        if (!isa<UnreachableInst>(Default->getFirstNonPHIOrDbg())) {
+            continue;
+        }
+        auto LastCase = std::prev(Switch->case_end());
+        Switch->setDefaultDest(LastCase->getCaseSuccessor());
+        Switch->removeCase(LastCase);
+        if (pred_empty(Default)) {
+            DeadBlocks.push_back(Default);
+        }
+    }
+    for (BasicBlock *BB : DeadBlocks) {
+        DeleteDeadBlock(BB);
+    }
+}
+
 PreservedAnalyses PrepareForTcgPass::run(Module &M,
                                          ModuleAnalysisManager &MAM) {
+    for (Function &F : M) {
+        dropUnreachableSwitchDefaults(F);
+    }
     return PreservedAnalyses::none();
 }
-- 
2.52.0


