Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFCD606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:30:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=ECgIF6q4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=isb1ptkt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=9EvQt5T7ied7GP4UltNTAlmadhg7lQP5e6Vvsj1IG3k=; b=ECgIF6q4W9ulJkoyiaQH24
	CRMQU3kTW2Pd02Dmdv+6a7Fd2w87dlIlYLOAIZ5Z7HPGUzGbIb18+xNyEEsdQACHC+VJfEdZsBhda
	e9MdYs8eyBJ14F2sLte5ZLdYhk4ZoavgHysmjMaVfAS6DcWxczt19AGCMQdHEZ2aMcSiVBbWzKFRr
	ujgQ14cncgKPT2uNvo6T7lAE8s3HJRtIBrr4zOHCg/GqNFf1zu28VGGemoDhr8iges6kSMld+6JLA
	rMgfaejwgR1q31L3aQugAjOsEMZ6ZYwwRUneNsmcV2+9h6n/IN2eFZSWBrU5YW2ZqRtNJFEzrglK/
	uevTmglYfzjg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibui-0004Qu-KH; Tue, 29 Dec 2026 13:27:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibug-0004P7-0g
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:10 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibud-0006tD-Og
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=9EvQt5T7ied7GP4UltNTAlmadhg7lQP5e6Vvsj1IG3k=; b=isb1ptktiqVNJ8f
 ym5jCQJaVSMaACWievS3L68KSsowh9z+ITfiKp0p+9ztpi0mCzmEsuMd8yH8PDWfVJY1OwEZiZe/Y
 Rj1jMD3lYln0Zb+a+wKUdnEA0/XnLFnVcrQS4IWwI6YRMGCdftvCCAjxyqESf77ge+PXWAcJ6sy9D
 Yc=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 09/56] helper-to-tcg: Add pipeline --debug and --debug-only
Date: Tue, 29 Dec 2026 19:32:24 +0100
Message-ID: <20261229183312.27880-10-anjo@rev.ng>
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

These options are normally added by LLVM, however since we want a
minimal set of options in --help we have to readd them ourselves.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 subprojects/helper-to-tcg/src/Pipeline.cpp | 25 +++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/subprojects/helper-to-tcg/src/Pipeline.cpp b/subprojects/helper-to-tcg/src/Pipeline.cpp
index c8a4645f69..61963dfc93 100644
--- a/subprojects/helper-to-tcg/src/Pipeline.cpp
+++ b/subprojects/helper-to-tcg/src/Pipeline.cpp
@@ -31,12 +31,15 @@
 #include <llvm/PassRegistry.h>
 #include <llvm/Passes/PassBuilder.h>
 #include <llvm/Support/CommandLine.h>
+#include <llvm/Support/Debug.h>
 #include <llvm/Support/InitLLVM.h>
 #include <llvm/Support/SourceMgr.h>
 #include <llvm/Support/TargetSelect.h>
 #include <llvm/Target/TargetMachine.h>
 #include <llvm/TargetParser/Triple.h>
 
+#define DEBUG_TYPE "pipeline"
+
 using namespace llvm;
 
 cl::OptionCategory CatPipeline("Pipeline Options");
@@ -45,6 +48,16 @@ static cl::opt<std::string> InputFile(cl::Positional,
                                       cl::desc("[input LLVM module]"),
                                       cl::cat(CatPipeline));
 
+// Debug options
+#ifndef NDEBUG
+static cl::opt<bool> Debug("debug", cl::desc("Enable debug logging (slow)"),
+                           cl::init(false), cl::cat(CatPipeline));
+static cl::opt<std::string>
+    DebugOnly("debug-only",
+              cl::desc("Enable debug logging for a specific pass"),
+              cl::init(""), cl::cat(CatPipeline));
+#endif
+
 // Define a TargetTransformInfo (TTI) subclass, this allows for overriding
 // common per-llvm-target information expected by other LLVM passes, such
 // as the width of the largest scalar/vector registers.  Needed for consistent
@@ -100,8 +113,18 @@ int main(int argc, char **argv) {
 
     cl::ParseCommandLineOptions(argc, argv);
 
-    LLVMContext Context;
+    // Enable debug logging, -debug and -debug-only are normally provided by
+    // LLVMs default debug options, but since we want to hide most default
+    // options and keep them visible during a debug build it's easiest to add
+    // them back manually
+#ifndef NDEBUG
+    DebugFlag = Debug;
+    if (!DebugOnly.empty()) {
+        setCurrentDebugType(DebugOnly.c_str());
+    }
+#endif
 
+    LLVMContext Context;
     SMDiagnostic Err;
     std::unique_ptr<Module> M = parseIRFile(InputFile, Err, Context);
 
-- 
2.52.0


