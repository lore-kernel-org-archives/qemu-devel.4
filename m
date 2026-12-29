Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4501606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:28:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=h/L3e1P/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=hPdRR+/i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=eTPGJsE6n7hHMIo6pBjnm6HbqpxG5y7Bnm/7NPWu9s0=; b=h/L3e1P/83lNGkIbBGLgsI
	hcgpLBxeRvjwxQ/kj4tQCMIUG5tylmKRSFynov9V2HXTTi3Yt26ZsKMcu1MQ6PuqQLdDeH0wVzQ6I
	gffJP3m9dYei7GGzHnOFU6M2PnqwLpXk7NOaLRIJE1JPUvW14KBzG+0TXCEyO0WJ0GtqFrComFhk8
	sZ6DE5wo0y2sjHGxccGLD3OyQeCr73a+Q3AzYbQcc4YUMmDaIZIOSkHi+6XArj2joKaGCrPuuMhc0
	W7KkkmINEUhtndjB3rJ8Jpa0lTQJxu4AN8eRs975JQCyHbZtyatBrvcPvdz8XRpyyq+Htiwsbe27f
	wDAr1r4WoFnQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibvt-00054G-NC; Tue, 29 Dec 2026 13:28:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibuz-0004W7-Ip
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:31 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibuv-00082S-Iw
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=eTPGJsE6n7hHMIo6pBjnm6HbqpxG5y7Bnm/7NPWu9s0=; b=hPdRR+/i8ujS59R
 lMvfuSSBIsHPurJWahEirVBiCx/Zx70Zx2cKp6BdfKrOHa35TExe/OLxD0B96O/W+o9QVtFrMLTnz
 0uaE5k64s+35qGR4nuRTWjgslWlvaDun6i0hTfj6Af5N3pKFLKYMajxfHaes+ZgCI+bezTWjPYam5
 a4=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 14/56] helper-to-tcg: PrepareForOptPass,
 purge unused functions
Date: Tue, 29 Dec 2026 19:32:29 +0100
Message-ID: <20261229183312.27880-15-anjo@rev.ng>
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

Make an early pass over all functions in the input module and filter out
functions with:

  1. Invalid return type, or;

  2. No helper-to-tcg annotation and not called by a function with such
     an annotation.

Commandline options are added to both force translation of all helper
functions and to specify the helper "target-prefix".  A function is
added to check for helper functions using this prefix.

Signed-off-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alessandro Di Federico <ale@rev.ng>
---
 .../helper-to-tcg/include/HelperName.hpp      | 36 +++++++
 subprojects/helper-to-tcg/src/Pipeline.cpp    |  8 ++
 .../PrepareForOptPass/PrepareForOptPass.cpp   | 95 +++++++++++++++++++
 3 files changed, 139 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/include/HelperName.hpp

diff --git a/subprojects/helper-to-tcg/include/HelperName.hpp b/subprojects/helper-to-tcg/include/HelperName.hpp
new file mode 100644
index 0000000000..61b0ddf7c6
--- /dev/null
+++ b/subprojects/helper-to-tcg/include/HelperName.hpp
@@ -0,0 +1,36 @@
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
+#pragma once
+
+#include <llvm/ADT/StringRef.h>
+#include <llvm/Support/CommandLine.h>
+
+#include <string>
+
+// Prefix of target helper names "<HelperPrefix>helper_".
+extern llvm::cl::opt<std::string> HelperPrefix;
+
+// Consumes "<HelperPrefix>helper_" for target specific helpers and "helper_"
+// for generic onces.
+inline bool consumeHelperPrefix(llvm::StringRef &Name) {
+    Name.consume_front(HelperPrefix);
+    return Name.consume_front("helper_");
+}
+
+inline bool isHelperName(llvm::StringRef Name) {
+    return consumeHelperPrefix(Name);
+}
diff --git a/subprojects/helper-to-tcg/src/Pipeline.cpp b/subprojects/helper-to-tcg/src/Pipeline.cpp
index b52aef43c3..7f5dd70412 100644
--- a/subprojects/helper-to-tcg/src/Pipeline.cpp
+++ b/subprojects/helper-to-tcg/src/Pipeline.cpp
@@ -15,6 +15,7 @@
 //  along with this program; if not, see <http://www.gnu.org/licenses/>.
 //
 
+#include "HelperName.hpp"
 #include "LlvmCompat.hpp"
 #include "MapAnnotationAnalysis.hpp"
 #include "PrepareForOptPass.hpp"
@@ -47,6 +48,13 @@ using namespace llvm;
 
 cl::OptionCategory CatPipeline("Pipeline Options");
 
+cl::opt<std::string>
+    HelperPrefix("helper-prefix",
+                 cl::desc("Prefix of target helper names, e.g. "
+                          "\"target_hexagon_\" for "
+                          "\"target_hexagon_helper_A2_add\""),
+                 cl::init(""), cl::cat(CatPipeline));
+
 static cl::opt<std::string> InputFile(cl::Positional,
                                       cl::desc("[input LLVM module]"),
                                       cl::cat(CatPipeline));
diff --git a/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp b/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
index e59a4b8015..fbc3ca05f1 100644
--- a/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
+++ b/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
@@ -16,13 +16,29 @@
 //
 
 #include "PrepareForOptPass.hpp"
+#include "CmdLineCategories.hpp"
+#include "HelperName.hpp"
+#include "LlvmCompat.hpp"
+#include "MapAnnotationAnalysis.hpp"
 
+#include <llvm/ADT/SmallPtrSet.h>
 #include <llvm/ADT/StringRef.h>
 #include <llvm/ADT/StringSet.h>
+#include <llvm/Analysis/CallGraph.h>
 #include <llvm/Demangle/Demangle.h>
+#include <llvm/IR/Constants.h>
+#include <llvm/IR/Function.h>
+#include <llvm/IR/Instruction.h>
+#include <llvm/IR/Instructions.h>
+#include <llvm/IR/Module.h>
 
 using namespace llvm;
 
+static cl::opt<bool> TranslateAllHelpers(
+    "translate-all-helpers", cl::init(false),
+    cl::desc("Translate all functions starting with helper_*"),
+    cl::cat(CatPipeline));
+
 static void demangleFunctionNames(Module &M) {
     ItaniumPartialDemangler Demangler;
     StringSet DemangledNames;
@@ -55,8 +71,87 @@ static void demangleFunctionNames(Module &M) {
     }
 }
 
+static bool hasValidReturnTy(const Module &M, const Function *F) {
+    Type *RetTy = F->getReturnType();
+    return RetTy->isStructTy() || RetTy == Type::getVoidTy(F->getContext()) ||
+           RetTy == Type::getInt8Ty(M.getContext()) ||
+           RetTy == Type::getInt16Ty(M.getContext()) ||
+           RetTy == Type::getInt32Ty(M.getContext()) ||
+           RetTy == Type::getInt64Ty(M.getContext());
+}
+
+static bool hasValidAnnotation(const AnnotationMapTy &AnnotationMap,
+                               const Function *F) {
+    if (TranslateAllHelpers and isHelperName(F->getName())) {
+        // If --translate-all-helpers is provided and `F` starts with
+        // "helper_*", then don't skip it.
+        return true;
+    } else if (auto It = AnnotationMap.find(F); It != AnnotationMap.end()) {
+        // Otherwise check "helper-to-tcg" annotation.
+        const Annotations &Ann = It->second;
+        if (Ann.isSet(FunctionAnnotation::HelperToTcg)) {
+            return true;
+        }
+    }
+    return false;
+}
+
+static void purgeUnusedFunctions(Module &M, AnnotationMapTy &Annotations) {
+    // First mark functions with suitable return types and correct annotations.
+    SmallPtrSet<const Function *, 16> FunctionsToKeep;
+    for (const Function &F : M) {
+        if (hasValidAnnotation(Annotations, &F)) {
+            if (hasValidReturnTy(M, &F)) {
+                FunctionsToKeep.insert(&F);
+            } else {
+                errs() << "Function " << F.getName()
+                       << " marked for translation but has invalid return type "
+                          "and will be skipped.\n";
+            }
+        }
+    }
+
+    // Second, mark functions that are called downstream from functions in
+    // `FunctionsToKeep`.
+    CallGraph CG(M);
+    SmallPtrSet<const Function *, 16> Visited;
+    SmallVector<const CallGraphNode *, 16> Worklist;
+    for (const Function *KeepF : FunctionsToKeep) {
+        Worklist.clear();
+        Worklist.push_back(CG[KeepF]);
+
+        while (!Worklist.empty()) {
+            const CallGraphNode *N = Worklist.back();
+            const Function *F = N->getFunction();
+            Worklist.pop_back();
+
+            if (!F or Visited.contains(F)) {
+                continue;
+            }
+
+            if (hasValidReturnTy(M, F)) {
+                Visited.insert(F);
+                for (auto &[_, Callee] : *N) {
+                    Worklist.push_back(Callee);
+                }
+            }
+        }
+    }
+
+    // Finally, purge all functions which have not been marked for translation.
+    for (Function &F : M) {
+        if (!Visited.contains(&F)) {
+            Annotations.erase(&F);
+            F.setComdat(nullptr);
+            F.deleteBody();
+        }
+    }
+}
+
 PreservedAnalyses PrepareForOptPass::run(Module &M,
                                          ModuleAnalysisManager &MAM) {
     demangleFunctionNames(M);
+    auto &Annotations = MAM.getResult<MapAnnotationAnalysis>(M).Annotations;
+    purgeUnusedFunctions(M, Annotations);
     return PreservedAnalyses::none();
 }
-- 
2.52.0


