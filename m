Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B976F606A687
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=vauF6j7F;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=i53B4zRZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=Mruc/Fpi/gnMd6WZsqpDAY+9bvzZ608mmXOrThQn06A=; b=vauF6j7F51h+uMiLfbCCqK
	tG2tSoNu2pn/kzq0sRrTE4g6TwFYyWBtBklIOWq7SNpYOZC7XI+vZpKBYbASB8YZKAZqQ1CoOTmy2
	fmNlsfa3wYDKZPjphVPeFmnQm/6FWyGHSvKyuuUI/8QBhdfPWR1ZFDLw/RZPihLUnyKVOxpdtREla
	YKF0ssD+P+guILzReLNtX4phWhgRgcZoo6KoVZhcb7jO8N1ReNCaZ117NKE0aknjqW8SOQgSY+DPX
	F+bTSnwhNFR3osvLrt2fTATNhp7lz5l4v+gGAD6/b8S9xtt/YmHDWyu5iDHPRPMfnmxoxbRSpchJ2
	4ifnIn3MSDtA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibvX-0004fd-Ti; Tue, 29 Dec 2026 13:28:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibuw-0004V1-2i
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:27 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibur-0007N8-6O
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=Mruc/Fpi/gnMd6WZsqpDAY+9bvzZ608mmXOrThQn06A=; b=i53B4zRZUDfiznY
 rRHhwrA5l0R5fRQGZmVQaAyCSS2M+5d0hdV7oYf1ESetB8PDCgHE19JJfPcayTtmtuFGpsWWChBEY
 H15clHS6fQgOyp+jEMCKYDYpax7qVKUbFl52B03wPhYi4jXxhKkKWlIiy8rESAUkpAMFP+pp0JKYc
 hQ=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 11/56] helper-to-tcg: Introduce MapAnnotationAnalysis
Date: Tue, 29 Dec 2026 19:32:26 +0100
Message-ID: <20261229183312.27880-12-anjo@rev.ng>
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

In the LLVM IR module, function annotations are stored in one big global
array of strings.  Introduce an analysis pass over the module to
traverse this array and parse the data into a format more useful for future
passes.  A map between Functions * and an `Annotations` structure is
produced.

Signed-off-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alessandro Di Federico <ale@rev.ng>
---
 .../include/MapAnnotationAnalysis.hpp         | 145 ++++++++++++++++++
 subprojects/helper-to-tcg/meson.build         |   1 +
 .../src/MapAnnotationAnalysis.cpp             | 135 ++++++++++++++++
 subprojects/helper-to-tcg/src/Pipeline.cpp    |   3 +
 4 files changed, 284 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/include/MapAnnotationAnalysis.hpp
 create mode 100644 subprojects/helper-to-tcg/src/MapAnnotationAnalysis.cpp

diff --git a/subprojects/helper-to-tcg/include/MapAnnotationAnalysis.hpp b/subprojects/helper-to-tcg/include/MapAnnotationAnalysis.hpp
new file mode 100644
index 0000000000..a50161c9c4
--- /dev/null
+++ b/subprojects/helper-to-tcg/include/MapAnnotationAnalysis.hpp
@@ -0,0 +1,145 @@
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
+#include "llvm/IR/Module.h"
+#include <llvm/ADT/DenseMap.h>
+#include <llvm/IR/Function.h>
+#include <llvm/IR/PassManager.h>
+#include <llvm/Support/Format.h>
+#include <llvm/Support/raw_ostream.h>
+#include <stdint.h>
+
+namespace llvm {
+class Function;
+}
+
+// Different kind of function annotations which control the behaviour
+// of helper-to-tcg.
+enum class ArgumentAnnotation : uint8_t {
+    // Declares a list of arguments as immediates
+    Immediate = 1 << 0,
+    // Declares a list of arguments as vectors, represented by offsets into
+    // the CPU state
+    PtrToVector = 1 << 1,
+};
+
+constexpr uint8_t ArgumentMask = (1 << 2) - 1;
+constexpr uint8_t MaxArgumentCount = 2;
+static_assert(((uint8_t)ArgumentAnnotation::Immediate |
+               (uint8_t)ArgumentAnnotation::PtrToVector) == ArgumentMask);
+
+// Different kind of function annotations which control the behaviour
+// of helper-to-tcg.
+enum class FunctionAnnotation : uint8_t {
+    // Function should be translated.
+    HelperToTcg = 1 << 0,
+    // Return value of function is an immediate.
+    ReturnsImmediate = 1 << 1,
+    // Forward `DisasContext` to translated function.
+    ForwardContext = 1 << 2,
+};
+
+// Annotation data which may be attached to a function
+class Annotations {
+    // Packed per-argument flags, if we run out of fields in the below integer
+    // annotations will silently be dropped.  We do this to keep the size of
+    // `Annotations` at most 128-bits since they're stored inline in a
+    // `DenseMap`, `SmallVector<uint8_t, 0>` with no backing storage is 24
+    // bytes.
+    uint64_t ArgumentAnnotations = 0;
+    // Flag of function annotations, fields defined by `FunctionsAnnotations`.
+    uint8_t FunctionAnnotations = 0;
+
+  public:
+    // Getters and setters for annotations flags.
+
+    bool validArgumentIndex(size_t Index) const {
+        return Index < 8 * sizeof(ArgumentAnnotations) / MaxArgumentCount;
+    }
+
+    uint8_t getArgFlag(size_t Index) const {
+        const uint8_t NumFields = MaxArgumentCount;
+        if (!validArgumentIndex(Index)) {
+            return 0;
+        }
+        return (ArgumentAnnotations >> NumFields * Index) & ArgumentMask;
+    }
+
+    void set(FunctionAnnotation FA) { FunctionAnnotations |= (uint8_t)FA; }
+
+    void set(size_t Index, ArgumentAnnotation AA) {
+        const uint8_t NumFields = MaxArgumentCount;
+        assert(validArgumentIndex(Index));
+        ArgumentAnnotations |= (uint64_t)AA << NumFields * Index;
+    }
+
+    bool isSet(FunctionAnnotation FA) const {
+        return (FunctionAnnotations & (uint8_t)FA) != 0;
+    }
+
+    bool isSet(size_t Index, ArgumentAnnotation AA) const {
+        uint8_t Flag = getArgFlag(Index);
+        return (Flag & (uint8_t)AA) != 0;
+    }
+
+    // Pretty printing debug information
+    void dump(llvm::raw_ostream &Out) const {
+        Out << "Annotations:\n";
+        Out << "  Function: " << llvm::format_hex(FunctionAnnotations, 4)
+            << "\n";
+        Out << "  Argument: " << llvm::format_hex(ArgumentAnnotations, 10)
+            << "\n";
+    }
+};
+
+// Mapping from functions to annotations, this is the main structure to be used
+// by other parts of the codebase when referencing annotations, filled out by
+// `MapAnnotationAnalysis`.
+static_assert(sizeof(Annotations) <= 16);
+using AnnotationMapTy = llvm::DenseMap<llvm::Function *, Annotations>;
+
+inline bool isForwardDecl(const AnnotationMapTy &Annotations,
+                          const llvm::Function *F) {
+    if (F and F->isDeclaration()) {
+        auto It = Annotations.find(F);
+        if (It != Annotations.end()) {
+            return It->second.isSet(FunctionAnnotation::HelperToTcg);
+        }
+    }
+    return false;
+}
+
+class MapAnnotationAnalysis
+    : public llvm::AnalysisInfoMixin<MapAnnotationAnalysis> {
+    friend llvm::AnalysisInfoMixin<MapAnnotationAnalysis>;
+    static llvm::AnalysisKey Key;
+
+  public:
+    struct Result {
+        AnnotationMapTy Annotations;
+
+        // Make sure our mapped data persist across invalidations.
+        bool invalidate(llvm::Module &, const llvm::PreservedAnalyses &,
+                        llvm::ModuleAnalysisManager::Invalidator &) {
+            return false;
+        }
+    };
+
+    Result run(llvm::Module &M, llvm::ModuleAnalysisManager &MAM);
+};
diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index 2dba0dbb49..17d8b01650 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -40,6 +40,7 @@ endif
 sources = [
     'src/LlvmCompat.cpp',
     'src/Pipeline.cpp',
+    'src/MapAnnotationAnalysis.cpp',
 ]
 
 clang = bindir / 'clang'
diff --git a/subprojects/helper-to-tcg/src/MapAnnotationAnalysis.cpp b/subprojects/helper-to-tcg/src/MapAnnotationAnalysis.cpp
new file mode 100644
index 0000000000..37eb078deb
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/MapAnnotationAnalysis.cpp
@@ -0,0 +1,135 @@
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
+#include "MapAnnotationAnalysis.hpp"
+#include "Error.hpp"
+
+#include <llvm/IR/Constants.h>
+#include <llvm/IR/Function.h>
+#include <llvm/IR/Module.h>
+#include <llvm/Support/Debug.h>
+
+#define DEBUG_TYPE "map-annotation"
+
+using namespace llvm;
+
+AnalysisKey MapAnnotationAnalysis::Key;
+
+static Error parseAnnotationStr(Annotations &Ann, StringRef Str,
+                                size_t NumArgs) {
+    Str = Str.trim();
+
+    // Function annotations, single string annotations.
+    if (Str == "helper-to-tcg") {
+        Ann.set(FunctionAnnotation::HelperToTcg);
+        return Error::success();
+    } else if (Str == "returns-immediate") {
+        Ann.set(FunctionAnnotation::ReturnsImmediate);
+        return Error::success();
+    } else if (Str == "forward-context") {
+        Ann.set(FunctionAnnotation::ForwardContext);
+        return Error::success();
+    }
+
+    // Argument annotations, string followed by argument indices,
+    // such as:
+    //
+    //  "immediate: 0, 1, 2".
+    //
+    ArgumentAnnotation AA;
+    if (Str.consume_front("immediate")) {
+        AA = ArgumentAnnotation::Immediate;
+    } else if (Str.consume_front("ptr-to-vector")) {
+        AA = ArgumentAnnotation::PtrToVector;
+    } else {
+        return mkError("Unknown annotation");
+    }
+
+    // parse the comma separated list of argument indices.
+    if (!Str.consume_front(":")) {
+        return mkError("Expected \":\"");
+    }
+    Str = Str.ltrim(' ');
+    do {
+        Str = Str.ltrim(' ');
+        size_t I = 0;
+        if (Str.consumeInteger(10, I) or I >= NumArgs or
+            !Ann.validArgumentIndex(I)) {
+            return mkError("Annotation has out of bounds argument index");
+        }
+        Ann.set(I, AA);
+    } while (Str.consume_front(","));
+
+    if (!Str.empty()) {
+        return mkError(Twine("Annotation string not empty post parsing: ")
+                           .concat(Str)
+                           .str());
+    }
+
+    return Error::success();
+}
+
+using Result = MapAnnotationAnalysis::Result;
+static Result collectAnnotations(Module &M) {
+    Result Res;
+    // `cast` is used over `dyn_cast` here to assert that the structure of
+    //
+    //     llvm.global.annotation
+    //
+    // is what we expect.
+
+    GlobalVariable *GA = M.getGlobalVariable("llvm.global.annotations");
+    if (!GA) {
+        return Res;
+    }
+
+    // Get the metadata which is stored in the first op
+    auto *CA = cast<ConstantArray>(GA->getOperand(0));
+    // Loop over metadata
+    for (Value *CAOp : CA->operands()) {
+        auto *Struct = cast<ConstantStruct>(CAOp);
+        assert(Struct->getNumOperands() >= 2);
+
+        Function *F = cast<Function>(Struct->getOperand(0));
+        ConstantDataArray *AnnData =
+            cast<ConstantDataArray>(Struct->getOperand(1)->getOperand(0));
+
+        StringRef AnnStr = AnnData->getAsString();
+        AnnStr = AnnStr.substr(0, AnnStr.size() - 1);
+        Annotations Ann = Res.Annotations[F];
+        if (auto Err = parseAnnotationStr(Ann, AnnStr, F->arg_size()); Err) {
+            errs() << "Failed to parse annotation: \"" << Err
+                   << "\" for function " << F->getName() << "\n";
+            continue;
+        }
+        Res.Annotations[F] = Ann;
+    }
+
+    LLVM_DEBUG({
+        for (auto &P : Res.Annotations) {
+            dbgs() << "Annotations for " << P.first->getName() << "\n";
+            P.second.dump(dbgs());
+        }
+    });
+
+    return Res;
+}
+
+MapAnnotationAnalysis::Result
+MapAnnotationAnalysis::run(Module &M, ModuleAnalysisManager &MAM) {
+    return collectAnnotations(M);
+}
diff --git a/subprojects/helper-to-tcg/src/Pipeline.cpp b/subprojects/helper-to-tcg/src/Pipeline.cpp
index 61963dfc93..6bf5e779cf 100644
--- a/subprojects/helper-to-tcg/src/Pipeline.cpp
+++ b/subprojects/helper-to-tcg/src/Pipeline.cpp
@@ -16,6 +16,7 @@
 //
 
 #include "LlvmCompat.hpp"
+#include "MapAnnotationAnalysis.hpp"
 
 #include <llvm/Analysis/AliasAnalysis.h>
 #include <llvm/Analysis/CGSCCPassManager.h>
@@ -151,6 +152,8 @@ int main(int argc, char **argv) {
             });
     });
 
+    MAM.registerPass([] { return MapAnnotationAnalysis(); });
+
     // Register other default LLVM Analyses
     PB.registerFunctionAnalyses(FAM);
     PB.registerModuleAnalyses(MAM);
-- 
2.52.0


