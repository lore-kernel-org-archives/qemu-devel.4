Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B6F3606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=HB9CWxNs;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=p9wIcp2S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=Xq8GM/5tezgv2Kk9vywn7tD0X7Dbik2mXa6bS+oWHdU=; b=HB9CWxNsUylagP8EVsjzXb
	GWbV03SnPw1OQgmaZMMaXu+FuGAbnhlg9YvTx4korJaLKPyCPof/mIHb45NeEjvaKRs1HYutpnpGo
	hyiPhyLZKGm/50G9vj7h0ViyHjwwRSP27kqDU8/2BAeyz11bzwjthNYjnte32aGNMDFZ1lYFVX7k9
	OcNASm9zYZYGlCvpTXJDPy2ddI8b9Ho6DOoLAyL2RbRXXip85Xfb+8iEnbPHTtcAdgg7jcMT2wbda
	B3JQcDEGwDXGmPqklR+uWxarU7l4GzBpKvTGEKGvvbB8iv1JmNnPQ3ZykD9hd3cuowpVo/PD/h1Ew
	J8hfgj4+p5lQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxM-00087D-CQ; Tue, 29 Dec 2026 13:29:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibv1-0004Wj-Ae
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:33 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibux-0008Qr-Tj
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=Xq8GM/5tezgv2Kk9vywn7tD0X7Dbik2mXa6bS+oWHdU=; b=p9wIcp2SKujL0W4
 JqwCSDcO0bkmVkTqtWBwxBKbTzwOXCuNPwLayh4ViCGeHQvs0Y0FllszPDbPsNceH831RIqqCxUbr
 zkLaOFyZXGNlqaFrMso2vdAfH+uIDYuAxx2uIYRT+FAi785HYOqzZ6Rcv5l8Zgvl/NJJsG4TQthjZ
 2A=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 16/56] helper-to-tcg: PrepareForOptPass,
 fixup inline attributes
Date: Tue, 29 Dec 2026 19:32:31 +0100
Message-ID: <20261229183312.27880-17-anjo@rev.ng>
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

When producing LLVM IR using clang -O0, a noinline attribute is added.
Remove this attribute to not inhibit future optimization.  Also try and
force functions returning struct type to be inlined so they might be
translated.

Signed-off-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alessandro Di Federico <ale@rev.ng>
---
 .../src/PrepareForOptPass/PrepareForOptPass.cpp  | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp b/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
index a9d1394865..005f39096e 100644
--- a/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
+++ b/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
@@ -32,6 +32,7 @@
 #include <llvm/IR/Instructions.h>
 #include <llvm/IR/Intrinsics.h>
 #include <llvm/IR/Module.h>
+#include <llvm/Transforms/Utils/Local.h>
 
 using namespace llvm;
 
@@ -194,5 +195,20 @@ PreservedAnalyses PrepareForOptPass::run(Module &M,
     auto &Annotations = MAM.getResult<MapAnnotationAnalysis>(M).Annotations;
     purgeUnusedFunctions(M, Annotations);
     replaceRetaddrWithUndef(M);
+    // Remove noinline function attributes automatically added by -O0, add
+    // alwaysinline attribute to functions with a struct return value as these
+    // can not be translated to TCG and we rely on inlining to hopefully get
+    // rid of them.  Structs could ideally be translated to either tinycode
+    // vectors or as "return-value arguments", but these don't mesh well with
+    // already existing helper prototypes.
+    for (Function &F : M) {
+        if (F.hasFnAttribute(Attribute::AttrKind::NoInline)) {
+            F.removeFnAttr(Attribute::AttrKind::NoInline);
+        }
+        if (F.getReturnType()->isStructTy()) {
+            F.addFnAttr(Attribute::AttrKind::AlwaysInline);
+        }
+    }
+
     return PreservedAnalyses::none();
 }
-- 
2.52.0


