Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90279606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=fpdrtPsq;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=AeT8ykCM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=qoFX0HTbv4dHui7Ei5h9aZ5xkkIj2RVzL7T4XbMZV6U=; b=fpdrtPsqvoj8eQBL4uUI2W
	WDQbtmaJ0+jkVk9N4nXQo2Qu/pryodmI/Qvfr+0E0dFHfmYqQOUIEPW2+NsMhG4iSRTbLoqPPHRv2
	ud1c7xKBMQJP5mlF4SoovihC6QCSjWjDjU6+NEdIUFR+jk4ZjtJtrr696dXhto1mVo7fv03bAJr/u
	ELis5bQOxO/q9DkARP1O2T3e7V3OYQLzkSyJlORBQYzh39yd0pe5lzvBumsxaXmBi5FdGjYqurXA0
	9Hqt5yXfhWfIH2LGR8EraJogQDcBDWE4/RjE9yyFh9TBgdfleEhGl0DJTl6lJeJfXVVYgkzcTBr1Z
	pXYMFLRF8RJQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxK-0007qM-5n; Tue, 29 Dec 2026 13:29:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibux-0004VI-Kd
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:29 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibut-0007kk-Q0
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=qoFX0HTbv4dHui7Ei5h9aZ5xkkIj2RVzL7T4XbMZV6U=; b=AeT8ykCMEJt6wWw
 GdYQ5Xw5vTkzY5HxqIQci/Hb9OFHleDTG/zXOdj4Y5uqFELRp4CzR/JRxYEIPOEjQ1SdpaZZ+PbnV
 bNu8/KBxPDHDBYghDeWNbn+6Xd2A1fSOlVInJHBC4aZINRRiq+jMnRjxCj+sg8pQchT3ojKvnlzlS
 JY=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 13/56] helper-to-tcg: PrepareForOptPass,
 demangle function names
Date: Tue, 29 Dec 2026 19:32:28 +0100
Message-ID: <20261229183312.27880-14-anjo@rev.ng>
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

Since input LLVM IR might come from languages which mangle function
names, e.g. C++, take extra care to demangle all function names and save
them on the side for future lookup.

Signed-off-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alessandro Di Federico <ale@rev.ng>
---
 .../PrepareForOptPass/PrepareForOptPass.cpp   | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp b/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
index 05ea11be69..e59a4b8015 100644
--- a/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
+++ b/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
@@ -17,9 +17,46 @@
 
 #include "PrepareForOptPass.hpp"
 
+#include <llvm/ADT/StringRef.h>
+#include <llvm/ADT/StringSet.h>
+#include <llvm/Demangle/Demangle.h>
+
 using namespace llvm;
 
+static void demangleFunctionNames(Module &M) {
+    ItaniumPartialDemangler Demangler;
+    StringSet DemangledNames;
+    for (Function &F : M) {
+        if (Demangler.partialDemangle(F.getName().str().c_str())) {
+            // partialDemangle() returns true on failure,
+            // name not mangled so skip.
+            continue;
+        }
+
+        char *BaseName = Demangler.getFunctionBaseName(nullptr, nullptr);
+        if (!BaseName) {
+            continue;
+        }
+
+        // If another function had the same basename we just accept and
+        // use the mangled name.
+        if (DemangledNames.contains(BaseName)) {
+            free(BaseName);
+            continue;
+        }
+        DemangledNames.insert(BaseName);
+
+        // Overwrite function name by its base name, this gives us better
+        // naming in generated code without having to carry around a separate
+        // Function -> StringRef mapping for names.
+        F.setName(BaseName);
+
+        free(BaseName);
+    }
+}
+
 PreservedAnalyses PrepareForOptPass::run(Module &M,
                                          ModuleAnalysisManager &MAM) {
+    demangleFunctionNames(M);
     return PreservedAnalyses::none();
 }
-- 
2.52.0


