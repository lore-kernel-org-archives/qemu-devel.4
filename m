Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B189606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=hjEA5NLm;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=tjlTdxSb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=754eNL8HGb3/+/oWTlitZRkRDUwGozaKRzgXL97Nkuw=; b=hjEA5NLmX8NWXRa8Ck+CgT
	lpPJ4oD3+prBQ3bXQNWnwDrItVGYE9Onr2B4hpQM+iXU+J2UUOgzv1Ye0ZX72TFTJIxX9WMH5hTe7
	7tCab1bgD2FTms4A96ayi+CNFk/OiKSWXlWTz8QCwmqnNZWY6Hdvh2Dw57beK4jHY1NT+mllP6/5v
	wNPPyD+EwbGLXtT5beJMYK9GNN2r2JIqsDNT47VPbueab/rGAjH8cT7nkeAmBSoPuvV8nBP0mKzlR
	cMrbZ0u+oWfx/CKMuls2ii/xp2adA+4tz7pq2sP5WEs5C8HeNrMDxuQy/Go8KsuxIn+97sO/okD2t
	kE9FgKu/dM1Q==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibvx-00059T-Qx; Tue, 29 Dec 2026 13:28:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibuz-0004W9-Lc
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:31 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibuw-0008CL-No
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=754eNL8HGb3/+/oWTlitZRkRDUwGozaKRzgXL97Nkuw=; b=tjlTdxSbWcEmoZT
 SyFLH536CCRn2j5Mc1Hc/Pfdud+Z/ELt+aCS9uyKrqKHa7J+OVB/Y7DrwpK+PdvFMUj0JCnfAUT5W
 E4mhUcRY7DaFTQqm4ez8xzWw1FZ2QymUQ9/uCbJTey3ek7D5JpDx8NvOjxq7uPiC3SQpXzALJ92pi
 fU=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 15/56] helper-to-tcg: PrepareForOptPass,
 undef llvm.returnaddress
Date: Tue, 29 Dec 2026 19:32:30 +0100
Message-ID: <20261229183312.27880-16-anjo@rev.ng>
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

Convert llvm.returnaddress arguments to cpu_[ld|st]*() to undef, causing
the LLVM optimizer to discard the intrinsics.  Needed as
llvm.returnadress is not representable in TCG, and usually results from
usage of GETPC() in helper functions.

Signed-off-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alessandro Di Federico <ale@rev.ng>
---
 .../PrepareForOptPass/PrepareForOptPass.cpp   | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp b/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
index fbc3ca05f1..a9d1394865 100644
--- a/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
+++ b/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
@@ -30,6 +30,7 @@
 #include <llvm/IR/Function.h>
 #include <llvm/IR/Instruction.h>
 #include <llvm/IR/Instructions.h>
+#include <llvm/IR/Intrinsics.h>
 #include <llvm/IR/Module.h>
 
 using namespace llvm;
@@ -148,10 +149,50 @@ static void purgeUnusedFunctions(Module &M, AnnotationMapTy &Annotations) {
     }
 }
 
+static void replaceRetaddrWithUndef(Module &M) {
+    // Replace uses of `llvm.returnaddress` with `undef`, and let optimizations
+    // remove it.  In helper functions, `llvm.returnaddress` usually comes from
+    // `GETPC()` which is needed to correctly recover execution after e.g. a
+    // faulting load, and has no equivalent in tinycode.
+    SmallVector<const Use *, 24> UsesToReplace;
+    // Since LLVM 23 `llvm.returnaddress` is overloaded on the address spaces of
+    // the returned pointer, look for all definitions.
+    for (Function &Retaddr : M) {
+        if (Retaddr.getIntrinsicID() != Intrinsic::returnaddress) {
+            continue;
+        }
+        // Loop over all calls to `llvm.returnaddress`
+        for (auto *CallUser : Retaddr.users()) {
+            auto *Call = dyn_cast<CallInst>(CallUser);
+            if (!Call) {
+                continue;
+            }
+            // Find all `ptrtoint` users of the llvm.returnaddress call, and
+            // append its uses to a list for later replacement.
+            for (auto *PtrToIntUser : Call->users()) {
+                auto *Cast = dyn_cast<PtrToIntInst>(PtrToIntUser);
+                if (!Cast) {
+                    continue;
+                }
+                for (const Use &U : Cast->uses()) {
+                    UsesToReplace.push_back(&U);
+                }
+            }
+        }
+    }
+
+    // Defer replacement to not invalidate iterators
+    for (const Use *U : UsesToReplace) {
+        auto *Undef = UndefValue::get((*U)->getType());
+        U->getUser()->setOperand(U->getOperandNo(), Undef);
+    }
+}
+
 PreservedAnalyses PrepareForOptPass::run(Module &M,
                                          ModuleAnalysisManager &MAM) {
     demangleFunctionNames(M);
     auto &Annotations = MAM.getResult<MapAnnotationAnalysis>(M).Annotations;
     purgeUnusedFunctions(M, Annotations);
+    replaceRetaddrWithUndef(M);
     return PreservedAnalyses::none();
 }
-- 
2.52.0


