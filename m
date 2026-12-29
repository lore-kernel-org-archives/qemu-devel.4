Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45123606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=G1SreUa0;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=AmUaFj/T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=sPeG8nV3zfhd2KTtcjg2U9dCC1WHr9k3Q9Z+AOAewGY=; b=G1SreUa0dLn2kuROuPlnJw
	wATwdzC94DeGOan70CHE8x9Ffh+UoYY4GQSnj5XzZHqI7s5K5OdVbZBDoPJy5Mj7q48Bgmparkdxx
	fSxrRnbBOFOCOziD3WwVqAvi7U28c+pRZumomXPNtplGcMYHBlWSdE8YDEroEx0gg7zgOv43RVCw6
	CQbgDR/F5M3S/Wrs/fkkkj8AadfMX+NCrx7nALyDOtjE2isPwxI6dOPSEwDZ17SHvluzMz3yv0RAo
	/8CwHX5DCekcC5KjP652wTSjQQrOaFQiKMTrGWfjk/X1UYc6DEMGYEkOdM+GM0sV/kZsTIfi2mT4G
	jDzbFiNoZ2fQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibxK-0007qO-6F; Tue, 29 Dec 2026 13:29:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibv3-0004XB-KS
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:34 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibuz-0000Fi-H7
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=sPeG8nV3zfhd2KTtcjg2U9dCC1WHr9k3Q9Z+AOAewGY=; b=AmUaFj/TEL63vwb
 FhDo7mLdvKDdyeqVzXy0UdDqyXnxcrqqu85K6AGgLqiGskY4Jg7hiQCjmyS0Ygukaqj7JmWoU6iMB
 XwJUmOVpGepJqTikO/sKtDJTVcEJaK/dTDSUU/h8L+zek6Pz2GLyz0o3jzR0lF8igqgZHaTYAD8d6
 7Q=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 17/56] helper-to-tcg: Introduce MapDebugInfoAnalysis
Date: Tue, 29 Dec 2026 19:32:32 +0100
Message-ID: <20261229183312.27880-18-anjo@rev.ng>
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

Add an analysis pass over the module to collect debug information before
any non-preserving optimization pass is ran.  Currently, only variable
definitions are parsed, and a map from `Value *` to name and typename is
produced.

Importantly, since LLVM 15+ uses opaque pointer types we rely on debug info
to give us information on GEP pointer types.  This is necessary to map GEP
accesses to global TCG accesses.  Debug info is also used in the backend
to figure out the size of the vector storage in `CPUArchState` from a
field name.

Signed-off-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alessandro Di Federico <ale@rev.ng>
---
 .../include/MapDebugInfoAnalysis.hpp          | 76 ++++++++++++++++
 subprojects/helper-to-tcg/meson.build         |  1 +
 .../src/MapDebugInfoAnalysis.cpp              | 86 +++++++++++++++++++
 subprojects/helper-to-tcg/src/Pipeline.cpp    |  5 ++
 .../PrepareForOptPass/PrepareForOptPass.cpp   |  1 -
 5 files changed, 168 insertions(+), 1 deletion(-)
 create mode 100644 subprojects/helper-to-tcg/include/MapDebugInfoAnalysis.hpp
 create mode 100644 subprojects/helper-to-tcg/src/MapDebugInfoAnalysis.cpp

diff --git a/subprojects/helper-to-tcg/include/MapDebugInfoAnalysis.hpp b/subprojects/helper-to-tcg/include/MapDebugInfoAnalysis.hpp
new file mode 100644
index 0000000000..cf099570f4
--- /dev/null
+++ b/subprojects/helper-to-tcg/include/MapDebugInfoAnalysis.hpp
@@ -0,0 +1,76 @@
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
+#include <llvm/ADT/StringRef.h>
+#include <llvm/IR/PassManager.h>
+#include <llvm/IR/ValueMap.h>
+#include <memory>
+
+namespace llvm {
+class Value;
+}
+
+// Variable names improve generated code, while base type names identify
+// pointers to structs mapped to TCG globals. The latter are required for
+// translation because opaque LLVM pointers do not carry the C type name.
+// StringRefs refer to debug metadata fields which have the same lifetime as
+// the LLVMContext and survive optimizations and deletions of values.
+struct DebugInfo {
+    llvm::StringRef VarName;
+    llvm::StringRef BaseTypeName;
+};
+
+class DebugInfoMapTy {
+    using MapTy = llvm::ValueMap<const llvm::Value *, DebugInfo>;
+    // ValueMap cannot be moved because its callbacks refer to the map itself.
+    // Keep it at a stable address while the analysis result is moved.
+    std::unique_ptr<MapTy> Map = std::make_unique<MapTy>();
+
+  public:
+    DebugInfo &operator[](const llvm::Value *V) { return (*Map)[V]; }
+    MapTy::const_iterator find(const llvm::Value *V) const {
+        return Map->find(V);
+    }
+    MapTy::const_iterator end() const { return Map->end(); }
+
+    // Helper to get the variable name from debug info associated with a particular
+    // value, or default construct an empty name.
+    llvm::StringRef getVarName(const llvm::Value *V) const {
+        auto It = find(V);
+        if (It != end()) {
+            return It->second.VarName;
+        }
+        return {};
+    }
+
+    // Make sure our debug info map persists across invalidations.
+    bool invalidate(llvm::Module &, const llvm::PreservedAnalyses &,
+                    llvm::ModuleAnalysisManager::Invalidator &) {
+        return false;
+    }
+};
+
+class MapDebugInfoAnalysis : public llvm::AnalysisInfoMixin<MapDebugInfoAnalysis> {
+    friend llvm::AnalysisInfoMixin<MapDebugInfoAnalysis>;
+    static llvm::AnalysisKey Key;
+
+  public:
+    using Result = DebugInfoMapTy;
+    Result run(llvm::Module &M, llvm::ModuleAnalysisManager &MAM);
+};
diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index 2ef231b134..230ed14e07 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -41,6 +41,7 @@ sources = [
     'src/LlvmCompat.cpp',
     'src/Pipeline.cpp',
     'src/MapAnnotationAnalysis.cpp',
+    'src/MapDebugInfoAnalysis.cpp',
     'src/PrepareForOptPass/PrepareForOptPass.cpp',
 ]
 
diff --git a/subprojects/helper-to-tcg/src/MapDebugInfoAnalysis.cpp b/subprojects/helper-to-tcg/src/MapDebugInfoAnalysis.cpp
new file mode 100644
index 0000000000..8e00d9becc
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/MapDebugInfoAnalysis.cpp
@@ -0,0 +1,86 @@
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
+#include "MapDebugInfoAnalysis.hpp"
+
+#include <llvm/ADT/StringSet.h>
+#if LLVM_VERSION_MAJOR >= 19
+#include <llvm/IR/DebugProgramInstruction.h>
+#endif
+#include <llvm/IR/IntrinsicInst.h>
+#include <llvm/IR/Module.h>
+
+using namespace llvm;
+
+AnalysisKey MapDebugInfoAnalysis::Key;
+
+static StringRef getBaseTypeName(DIType *Ty) {
+    // The base type is `nullptr` for `void *`
+    auto *Derived = dyn_cast<DIDerivedType>(Ty);
+    if (Derived and Derived->getBaseType()) {
+        return Derived->getBaseType()->getName();
+    }
+    return {};
+}
+
+static void collectDebugInfo(Function &F, DebugInfoMapTy &ResultDebugInfo) {
+    // One variable name in C can map to multiple SSA values in LLVM IR,
+    // therefore keep track of encountered variables names and only assign the
+    // name to the first one.
+    StringSet EncounteredNames;
+    // Helper function to keep the LLVM_VERSION_MAJOR branches as minimal as
+    // possible.
+    auto SaveName = [&](Value *V, DILocalVariable *Var) {
+        const StringRef BaseType = getBaseTypeName(Var->getType());
+        const StringRef Name = Var->getName();
+        if (Name.empty() or EncounteredNames.contains(Name)) {
+            return;
+        }
+        if (ResultDebugInfo.find(V) == ResultDebugInfo.end()) {
+            ResultDebugInfo[V] = {Name, BaseType};
+            EncounteredNames.insert(Name);
+        }
+    };
+    for (auto &BB : F) {
+        for (Instruction &I : BB) {
+#if LLVM_VERSION_MAJOR >= 19
+            for (DbgVariableRecord &DVR :
+                 filterDbgVars(I.getDbgRecordRange())) {
+                if (!DVR.isDbgValue()) {
+                    continue;
+                }
+                SaveName(DVR.getValue(0), DVR.getVariable());
+            }
+#else
+            if (I.isDebugOrPseudoInst()) {
+                if (const auto *Dbg = dyn_cast<DbgValueInst>(&I)) {
+                    SaveName(Dbg->getValue(0), Dbg->getVariable());
+                }
+            }
+#endif
+        }
+    }
+}
+
+MapDebugInfoAnalysis::Result
+MapDebugInfoAnalysis::run(Module &M, ModuleAnalysisManager &MAM) {
+    Result DebugInfo;
+    for (Function &F : M) {
+        collectDebugInfo(F, DebugInfo);
+    }
+    return DebugInfo;
+}
diff --git a/subprojects/helper-to-tcg/src/Pipeline.cpp b/subprojects/helper-to-tcg/src/Pipeline.cpp
index 7f5dd70412..aefb8a5872 100644
--- a/subprojects/helper-to-tcg/src/Pipeline.cpp
+++ b/subprojects/helper-to-tcg/src/Pipeline.cpp
@@ -18,6 +18,7 @@
 #include "HelperName.hpp"
 #include "LlvmCompat.hpp"
 #include "MapAnnotationAnalysis.hpp"
+#include "MapDebugInfoAnalysis.hpp"
 #include "PrepareForOptPass.hpp"
 
 #include <llvm/Analysis/AliasAnalysis.h>
@@ -163,6 +164,7 @@ int main(int argc, char **argv) {
     });
 
     MAM.registerPass([] { return MapAnnotationAnalysis(); });
+    MAM.registerPass([] { return MapDebugInfoAnalysis(); });
 
     // Register other default LLVM Analyses
     PB.registerFunctionAnalyses(FAM);
@@ -186,6 +188,9 @@ int main(int argc, char **argv) {
     }
 
     MPM.addPass(PrepareForOptPass());
+    // Force `MapDebugInfoAnalysis` to run before any optimization passes can
+    // discard debug info.
+    MPM.addPass(RequireAnalysisPass<MapDebugInfoAnalysis, Module>());
 
     return 0;
 }
diff --git a/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp b/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
index 005f39096e..28325ce580 100644
--- a/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
+++ b/subprojects/helper-to-tcg/src/PrepareForOptPass/PrepareForOptPass.cpp
@@ -32,7 +32,6 @@
 #include <llvm/IR/Instructions.h>
 #include <llvm/IR/Intrinsics.h>
 #include <llvm/IR/Module.h>
-#include <llvm/Transforms/Utils/Local.h>
 
 using namespace llvm;
 
-- 
2.52.0


