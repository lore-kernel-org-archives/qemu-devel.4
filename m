Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6094D606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=qcBbrlrk;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=VUgnlPIH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=+vrCS5U4/hiKV6JXUCyyaqkyc4dC3HEKMeSD4k+HSwg=; b=qcBbrlrkNSGLfiXTjv+SYJ
	SXHC0pjzNhUUqFL7y6BQMCO3IOgdNPf02zBDAqqzXLe3UCyZF85EaAMp6b6uot/5/niqEP7XQiYbX
	oTt/MubH6SOdUKDmzV8h6PcQMCQsuNh9xxRu0Mt+GdlgbMEUxQslyD/mJp+z9oWjTQInEsF+TqfrX
	zcfL4wvHpMMYlhesg03ANOwmuDqyT7islHFYdwARiUNfc9BGn8lF9HzQZ3nlmjAVHhii4frBvk8l6
	RI/QW+ufsh/IJlayS+pzTq3p19UJL0BobkRXOL9y7aUJT47R2lB1DNR0SP6oXCbrUIx4wHtspI2F+
	g7TW38SS6JxQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibvz-0005AQ-KD; Tue, 29 Dec 2026 13:28:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibv3-0004X9-Jv
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:34 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibv0-0000SH-Ua
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=+vrCS5U4/hiKV6JXUCyyaqkyc4dC3HEKMeSD4k+HSwg=; b=VUgnlPIHGDRAN7n
 /Zk6FM9Ei+/EgarwL7o25E0JdG65qTTpbjNrjVHxBOReGaWvx4SvsEqjR4oaI6tyUDB2xua/kdyrC
 zye9YIncFm+4gXWiiNdQYuOG3jLU+GfjMod9hJj6HoHEzxQ5L8Vy+gKgiD/K1iZP5nRtdYGGoMXaL
 BM=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 18/56] helper-to-tcg: Pipeline, run optimization pass
Date: Tue, 29 Dec 2026 19:32:33 +0100
Message-ID: <20261229183312.27880-19-anjo@rev.ng>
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

Run a standard LLVM -O2 optimization pass, which makes up the bulk of
optimizations in helper-to-tcg.

Signed-off-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alessandro Di Federico <ale@rev.ng>
---
 subprojects/helper-to-tcg/src/Pipeline.cpp | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/subprojects/helper-to-tcg/src/Pipeline.cpp b/subprojects/helper-to-tcg/src/Pipeline.cpp
index aefb8a5872..c65bc821f2 100644
--- a/subprojects/helper-to-tcg/src/Pipeline.cpp
+++ b/subprojects/helper-to-tcg/src/Pipeline.cpp
@@ -32,6 +32,7 @@
 #include <llvm/IRReader/IRReader.h>
 #include <llvm/InitializePasses.h>
 #include <llvm/Linker/Linker.h>
+#include <llvm/Pass.h>
 #include <llvm/PassRegistry.h>
 #include <llvm/Passes/PassBuilder.h>
 #include <llvm/Support/CommandLine.h>
@@ -192,5 +193,16 @@ int main(int argc, char **argv) {
     // discard debug info.
     MPM.addPass(RequireAnalysisPass<MapDebugInfoAnalysis, Module>());
 
+    //
+    // Run a -O2 optimization pass.  Prefer -O2 compared to -O3 as it's a
+    // smaller pipeline and tend to produces smaller code, which in TCG
+    // corresponds to smaller TBs.
+    //
+
+    // Optimization passes
+    MPM.addPass(PB.buildModuleSimplificationPipeline(OptimizationLevel::O2,
+                                                     ThinOrFullLTOPhase::None));
+    MPM.addPass(PB.buildModuleOptimizationPipeline(OptimizationLevel::O2, {}));
+
     return 0;
 }
-- 
2.52.0


