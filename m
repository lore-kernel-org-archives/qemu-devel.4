Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F80606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=LcfsfIGy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=qz26/RYa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=YC1Tsy8eSPaK4NVftxaD+j7BnztTQnLTfmxIijlARHM=; b=LcfsfIGyAYwUUCFy4aMvvz
	rrh/iPQbWEhtGRKiCdPXcrtK3AN2vRpOtHtuZ3Z5sDATHF09NW6NokEqqXTkhq4eprRsAz9gcTyrw
	XN+X9Oh9e6TWD4glVVGfuTY1SwHBz0Lodf4DFcp7MDIRPtp3IrjaP8Tu1hXqyCSn613GDujDBXB3g
	yzDIZazXHN16CQuvQWv40s+kXJiVj9RuLcHmXbw02O25coF/IElSHOHVOuPm9Xg6/bcim8ZhHbqJD
	AD7SLKRIBOofrXRYUcRH7E+VQjE00URIKxMpO70Gcg+bQ4I8k9gOvdpBqixkcoIj5IHNvQ7zYaq16
	WjR6KFH92XEQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiby4-0002j7-5x; Tue, 29 Dec 2026 13:30:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvA-0004fl-VH
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:51 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibv6-0001Mv-LY
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=YC1Tsy8eSPaK4NVftxaD+j7BnztTQnLTfmxIijlARHM=; b=qz26/RYaqg5UmsG
 8ewd8jKrpH6TfgX8ILryXfs+gO60nbgumrD4W4mLQZVbTJS1dXyitDd+sioVvAgOaTFKH+vYbHe/U
 Y1yLlJGrxZhqsjb1vpOKYrWSRTbriC8a3A1fZnmiadMG7xuL0zit0MBcRIDjgGM6+8Kx1vViwlsy8
 ZE=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 22/56] helper-to-tcg: Introduce MapTcgGlobalAnalysis
Date: Tue, 29 Dec 2026 19:32:37 +0100
Message-ID: <20261229183312.27880-23-anjo@rev.ng>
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

The input LLVM module may define an array of cpu_mapping structs,
describing the mapping between fields in a specified struct (usually
CPUArchState) and TCG globals.

Add an analysis over the module to produce a map between offsets into
the specified struct and TCG globals (name, size, number of elements,
stride) by iterating over the global cpu_mapping array.  The name of
this array is configurable via the --tcg-global-mappings flag.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 .../include/CmdLineCategories.hpp             |   1 +
 .../include/MapTcgGlobalAnalysis.hpp          |  67 +++++++
 subprojects/helper-to-tcg/meson.build         |   1 +
 .../src/MapTcgGlobalAnalysis.cpp              | 170 ++++++++++++++++++
 subprojects/helper-to-tcg/src/Pipeline.cpp    |   9 +-
 5 files changed, 247 insertions(+), 1 deletion(-)
 create mode 100644 subprojects/helper-to-tcg/include/MapTcgGlobalAnalysis.hpp
 create mode 100644 subprojects/helper-to-tcg/src/MapTcgGlobalAnalysis.cpp

diff --git a/subprojects/helper-to-tcg/include/CmdLineCategories.hpp b/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
index def8ab748f..d26c22d8bc 100644
--- a/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
+++ b/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
@@ -18,4 +18,5 @@
 #include <llvm/Support/CommandLine.h>
 
 extern llvm::cl::OptionCategory CatPipeline;
+extern llvm::cl::OptionCategory CatQemu;
 extern llvm::cl::OptionCategory CatVector;
diff --git a/subprojects/helper-to-tcg/include/MapTcgGlobalAnalysis.hpp b/subprojects/helper-to-tcg/include/MapTcgGlobalAnalysis.hpp
new file mode 100644
index 0000000000..492435dd80
--- /dev/null
+++ b/subprojects/helper-to-tcg/include/MapTcgGlobalAnalysis.hpp
@@ -0,0 +1,67 @@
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
+#include <llvm/ADT/DenseMap.h>
+#include <llvm/ADT/SmallVector.h>
+#include <llvm/ADT/StringMap.h>
+#include <llvm/ADT/StringRef.h>
+#include <llvm/IR/PassManager.h>
+#include <stdint.h>
+#include <string>
+
+// `TcgGlobal` describes a field in a struct which has a mapping to a TCG
+// global.  `Size`, `NumElements`, and `Stride` describe the mapped type, all
+// types are assumed to be integer or arrays of integers.  `Code` is the
+// expression to be emitted when accessing the mapped global, usually the
+// variable name.  Note: `Code` is owned by `TcgGlobal` as the backing global
+// data may be removed during optimization.
+struct TcgGlobal {
+    std::string Code;
+    uint64_t Size;
+    uint64_t NumElements;
+    uint64_t Stride;
+};
+
+class MapTcgGlobalAnalysis : public llvm::AnalysisInfoMixin<MapTcgGlobalAnalysis> {
+    friend llvm::AnalysisInfoMixin<MapTcgGlobalAnalysis>;
+    static llvm::AnalysisKey Key;
+
+  public:
+    struct Result {
+        // Array of maps between offsets into a mapped struct to the resulting global
+        // type, outer array is indexed by the base struct type to handle multiple
+        // struct-to-global mappings.
+        using Map = llvm::SmallVector<llvm::DenseMap<uint32_t, TcgGlobal>, 1>;
+
+        Map Globals;
+        llvm::StringMap<size_t> TypeIndexMap;
+
+        // Make sure our mapped data persist across invalidations, the
+        // mappings global is internal and will be removed as dead by the
+        // optimization pipeline.
+        bool invalidate(llvm::Module &, const llvm::PreservedAnalyses &,
+                        llvm::ModuleAnalysisManager::Invalidator &) {
+            return false;
+        }
+    };
+
+    Result run(llvm::Module &M, llvm::ModuleAnalysisManager &MAM);
+};
+
+using TcgGlobalMapTy = MapTcgGlobalAnalysis::Result::Map;
diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index 3565cf4def..6fa777d597 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -42,6 +42,7 @@ sources = [
     'src/Pipeline.cpp',
     'src/MapAnnotationAnalysis.cpp',
     'src/MapDebugInfoAnalysis.cpp',
+    'src/MapTcgGlobalAnalysis.cpp',
     'src/PrepareForOptPass/PrepareForOptPass.cpp',
     'src/PseudoInst.cpp',
 ]
diff --git a/subprojects/helper-to-tcg/src/MapTcgGlobalAnalysis.cpp b/subprojects/helper-to-tcg/src/MapTcgGlobalAnalysis.cpp
new file mode 100644
index 0000000000..a92c57aa5c
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/MapTcgGlobalAnalysis.cpp
@@ -0,0 +1,170 @@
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
+#include "MapTcgGlobalAnalysis.hpp"
+#include "CmdLineCategories.hpp"
+#include "Error.hpp"
+#include "LlvmCompat.hpp"
+
+#include <llvm/IR/Constants.h>
+#include <llvm/IR/GlobalVariable.h>
+#include <llvm/IR/Module.h>
+
+using namespace llvm;
+using Result = MapTcgGlobalAnalysis::Result;
+
+AnalysisKey MapTcgGlobalAnalysis::Key;
+
+static cl::opt<std::string> TcgGlobalMappingsName(
+    "tcg-global-mappings",
+    cl::desc("Name of global cpu_mappings[] used for mapping accesses"
+             "into a struct to TCG globals"),
+    cl::init("mappings"), cl::cat(CatQemu));
+
+static StringRef parseCString(Constant *C) {
+    auto *GV = dyn_cast<GlobalVariable>(C);
+    if (!GV->getType()->isPointerTy() or !GV->hasInitializer()) {
+        return {};
+    }
+    auto *Str = dyn_cast<ConstantDataArray>(GV->getInitializer());
+    if (!Str or !Str->isCString()) {
+        return {};
+    }
+    return Str->getAsCString();
+}
+
+static Expected<Result> parseTcgMappingsStruct(Module &M) {
+    Result Mappings;
+    auto &ResultTcgGlobalMap = Mappings.Globals;
+    auto &TypeIndexMap = Mappings.TypeIndexMap;
+    auto *Map = M.getGlobalVariable(TcgGlobalMappingsName,
+                                    /* AllowInternal= */ true);
+    if (!Map) {
+        return Mappings;
+    }
+
+    // In case the `tcg_global_mappings` array is empty,
+    // casting to `ConstantArray` will fail, even though it's a
+    // `[0 x %struct.cpu_tcg_mapping]`.
+    auto *MapElems = dyn_cast<ConstantArray>(Map->getOperand(0));
+    if (!MapElems) {
+        return Mappings;
+    }
+
+    for (auto Row : MapElems->operand_values()) {
+        // parse struct cpu_tcg_mapping from QEMU,
+        // this must be in sync with the struct definition in
+        // include/tcg/tcg-global-mappings.h
+        //
+        // TODO: We don't check for padding elements here, an alternative is to
+        //       use debug info and offsets.
+        //
+        auto *ConstRow = dyn_cast<ConstantStruct>(Row);
+        if (!ConstRow) {
+            return mkError("invalid cpu_tcg_mapping[] given ", Row);
+        }
+        if (ConstRow->getNumOperands() < 8) {
+            return mkError(
+                "cpu_tcg_mapping may have drifted, different element count ",
+                Row);
+        }
+
+        // 1st field should be a C string with the name of the destination
+        //     TCG variable.
+        const StringRef CodeStr = parseCString(ConstRow->getOperand(0));
+        if (CodeStr.empty()) {
+            return mkError(
+                "invalid cpu_tcg_mapping: field 1 expected C string");
+        }
+
+        // 2nd field is unused by helper-to-tcg.
+
+        // 3rd field should be a C string with the name of the base struct
+        //     being mapped from, e.g. "CPUArchState" when mapping "env".
+        const StringRef TypeNameStr = parseCString(ConstRow->getOperand(2));
+        if (TypeNameStr.empty()) {
+            return mkError(
+                "invalid cpu_tcg_mapping: field 3 expected C string");
+        }
+
+        // 4th field is unused by helper-to-tcg.
+
+        // 5th field should be the integer offset of the source field being
+        //     mapped.
+        auto *Offset = dyn_cast<ConstantInt>(ConstRow->getOperand(4));
+        if (!Offset) {
+            return mkError(
+                "invalid cpu_tcg_mapping: field 5 expected constant integer");
+        }
+
+        // 6th field should be the stride in bytes of the source field being
+        //     mapped, only useful for array types.
+        auto *Stride = dyn_cast<ConstantInt>(ConstRow->getOperand(5));
+        if (!Stride) {
+            return mkError(
+                "invalid cpu_tcg_mapping: field 6 expected constant integer");
+        }
+
+        // 7th field should be the number of elements in the source field being
+        //     mapped, only useful for array types.
+        auto *NumElements = dyn_cast<ConstantInt>(ConstRow->getOperand(6));
+        if (!NumElements) {
+            return mkError(
+                "invalid cpu_tcg_mapping: field 7 expected constant integer");
+        }
+
+        // 8th field is the TCG type of the destination variable, must
+        //     be TCG_TYPE_I32 or TCG_TYPE_I64.
+        auto *TcgType = dyn_cast<ConstantInt>(ConstRow->getOperand(7));
+        if (!TcgType) {
+            return mkError(
+                "invalid cpu_tcg_mapping: field 8 expected constant integer");
+        }
+        const uint8_t TypeVal = TcgType->getLimitedValue();
+        if (TypeVal != 0 and TypeVal != 1) {
+            return mkError(Twine("invalid cpu_tcg_mapping: Mapped variable ")
+                               .concat(CodeStr)
+                               .concat(" must be a 32/64-bit integer")
+                               .str());
+        }
+        const unsigned SizeInBits = 8 * (4 << TypeVal);
+
+        if (auto It = TypeIndexMap.find(TypeNameStr);
+            It == TypeIndexMap.end()) {
+            TypeIndexMap[TypeNameStr] = ResultTcgGlobalMap.size();
+            ResultTcgGlobalMap.emplace_back();
+        }
+
+        const size_t Index = TypeIndexMap[TypeNameStr];
+        ResultTcgGlobalMap[Index][Offset->getLimitedValue()] = {
+            CodeStr.str(),
+            SizeInBits,
+            NumElements->getLimitedValue(),
+            Stride->getLimitedValue(),
+        };
+    }
+    return Mappings;
+}
+
+MapTcgGlobalAnalysis::Result
+MapTcgGlobalAnalysis::run(Module &M, ModuleAnalysisManager &MAM) {
+    Expected<Result> Mappings = parseTcgMappingsStruct(M);
+    if (!Mappings) {
+        compat::reportFatalUsageError(Mappings.takeError());
+    }
+    return *Mappings;
+}
diff --git a/subprojects/helper-to-tcg/src/Pipeline.cpp b/subprojects/helper-to-tcg/src/Pipeline.cpp
index 0f3f8982c0..688009b222 100644
--- a/subprojects/helper-to-tcg/src/Pipeline.cpp
+++ b/subprojects/helper-to-tcg/src/Pipeline.cpp
@@ -20,6 +20,7 @@
 #include "LlvmCompat.hpp"
 #include "MapAnnotationAnalysis.hpp"
 #include "MapDebugInfoAnalysis.hpp"
+#include "MapTcgGlobalAnalysis.hpp"
 #include "PrepareForOptPass.hpp"
 #include "VectorLayout.hpp"
 
@@ -53,6 +54,7 @@
 using namespace llvm;
 
 cl::OptionCategory CatPipeline("Pipeline Options");
+cl::OptionCategory CatQemu("QEMU Integration Options");
 cl::OptionCategory CatVector("Vector Layout Options");
 
 cl::opt<std::string>
@@ -137,7 +139,7 @@ class TcgTTI : public BasicTTIImplBase<TcgTTI> {
 
 int main(int argc, char **argv) {
     InitLLVM X(argc, argv);
-    cl::HideUnrelatedOptions({&CatPipeline, &CatVector});
+    cl::HideUnrelatedOptions({&CatPipeline, &CatQemu, &CatVector});
 
     InitializeAllTargets();
     InitializeAllTargetMCs();
@@ -207,6 +209,7 @@ int main(int argc, char **argv) {
 
     MAM.registerPass([] { return MapAnnotationAnalysis(); });
     MAM.registerPass([] { return MapDebugInfoAnalysis(); });
+    MAM.registerPass([] { return MapTcgGlobalAnalysis(); });
 
     // Register other default LLVM Analyses
     PB.registerFunctionAnalyses(FAM);
@@ -229,6 +232,10 @@ int main(int argc, char **argv) {
         MPM.addPass(createModuleToFunctionPassAdaptor(std::move(FPM)));
     }
 
+    // Force the TCG global mapping pass to run early, even if it's only used
+    // by later passes, as the backing global data may be removed by
+    // optimizations.
+    MPM.addPass(RequireAnalysisPass<MapTcgGlobalAnalysis, Module>());
     MPM.addPass(PrepareForOptPass());
     // Force `MapDebugInfoAnalysis` to run before any optimization passes can
     // discard debug info.
-- 
2.52.0


