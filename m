Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B1A606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=Vrx6G+7B;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=d6tWfV/f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=dTd40E9JD8m0DXf8HQeYiMUn8nmWCGbbVfvADCMp0mQ=; b=Vrx6G+7BHljqrn7CSFK7SY
	XC6h2ifDyQf+8vtF/h3SxoF9wO8T2Dh5vdlQwgDHUJsBtovPu7wgT/hZOjAYuAWfPK5KmbOTsp/M7
	p6D9UzUbmZIZtd2lM3cBzyRQNgEcmiX4r2PRQIuXZDi6rzRHMIAy2ATiMGzDhnScpH+wLjf0w5OoK
	c8WKd+mPDQDlnR7YBO1SN+M9kMy06ss4EY8NwVqFO6ZlS7V+86N5Fc6sGA5uldJoJ5wWLzVG+FDKk
	kg6qvegm1vRsX1gx2n8+iZkgU2/o0s7X0VxOuLd9fTfM1Rx89CumWdDuRWtUAQNKmdLEHpqUZPn+m
	NEqUcRIoIvvQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibwa-00066y-0q; Tue, 29 Dec 2026 13:29:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvT-0004ji-9q
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:04 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvI-0002S9-Si
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=dTd40E9JD8m0DXf8HQeYiMUn8nmWCGbbVfvADCMp0mQ=; b=d6tWfV/f7lUTtuH
 2lJpcwHbRU9xco0tsHBtUBSAcHTddX8BdkBVUgFoIdJhRRSlHw7HZmZ2jaCSHxA1kEaDQ1xhl1Pli
 nDb6SIYx8CthF1AVYegBuxy03OqLpCdfkBjexfBHxMUK/K9pIsWR7vYqXeFHxMp1syxP+oDBSoke0
 Hw=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 30/56] helper-to-tcg: Introduce TcgGenPass
Date: Tue, 29 Dec 2026 19:32:45 +0100
Message-ID: <20261229183312.27880-31-anjo@rev.ng>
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

Adds a final backend pass over the LLVM module, taking
previously optimized and canonicalized LLVM IR and for
each function:

  1. Maps arguments, and propagates constant expressions;
  2. Allocates TCG values to non-constants;
  3. Emits the final TCG.

Points above will be implemented in following commits, this commit adds
boilerplate and some scaffolding for translating and emitting code.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 .../helper-to-tcg/include/TcgGenPass.hpp      |  44 ++++
 subprojects/helper-to-tcg/meson.build         |   1 +
 subprojects/helper-to-tcg/src/Pipeline.cpp    |  11 +
 .../src/TcgGenPass/TcgGenPass.cpp             | 234 ++++++++++++++++++
 4 files changed, 290 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/include/TcgGenPass.hpp
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp

diff --git a/subprojects/helper-to-tcg/include/TcgGenPass.hpp b/subprojects/helper-to-tcg/include/TcgGenPass.hpp
new file mode 100644
index 0000000000..c3315d4307
--- /dev/null
+++ b/subprojects/helper-to-tcg/include/TcgGenPass.hpp
@@ -0,0 +1,44 @@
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
+#include "VectorLayout.hpp"
+
+#include <llvm/IR/PassManager.h>
+
+//
+// TcgGenPass
+//
+// Backend pass responsible for emitting the final TCG code.
+//
+// This pass is further diveded into smaller passes that map arguments,
+// propagate constants, allocate registers, and emit finally TCG.
+//
+// Note, the incoming IR is broken and linearized to an array of basic blocks,
+// which acts to simplify the various backend passes.
+//
+
+class TcgGenPass : public llvm::PassInfoMixin<TcgGenPass> {
+    const VectorLayout &VL;
+
+  public:
+    TcgGenPass(const VectorLayout &VL = {}) : VL(VL) {}
+
+    llvm::PreservedAnalyses run(llvm::Module &M,
+                                llvm::ModuleAnalysisManager &MAM);
+};
diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index d079fe3789..65457719b2 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -49,6 +49,7 @@ sources = [
     'src/PrepareForTcgPass/TransformGEPs.cpp',
     'src/PrepareForTcgPass/TcgInstructionSelection.cpp',
     'src/PrepareForTcgPass/IdentityMap.cpp',
+    'src/TcgGenPass/TcgGenPass.cpp',
 ]
 
 clang = bindir / 'clang'
diff --git a/subprojects/helper-to-tcg/src/Pipeline.cpp b/subprojects/helper-to-tcg/src/Pipeline.cpp
index dd61e9fcba..170e0786cf 100644
--- a/subprojects/helper-to-tcg/src/Pipeline.cpp
+++ b/subprojects/helper-to-tcg/src/Pipeline.cpp
@@ -23,6 +23,7 @@
 #include "MapTcgGlobalAnalysis.hpp"
 #include "PrepareForOptPass.hpp"
 #include "PrepareForTcgPass.hpp"
+#include "TcgGenPass.hpp"
 #include "VectorLayout.hpp"
 
 #include <llvm/Analysis/AliasAnalysis.h>
@@ -47,6 +48,7 @@
 #include <llvm/Support/MathExtras.h>
 #include <llvm/Support/SourceMgr.h>
 #include <llvm/Support/TargetSelect.h>
+#include <llvm/Support/ToolOutputFile.h>
 #include <llvm/Target/TargetMachine.h>
 #include <llvm/TargetParser/Triple.h>
 #include <llvm/Transforms/Scalar/DCE.h>
@@ -270,5 +272,14 @@ int main(int argc, char **argv) {
         MPM.addPass(createModuleToFunctionPassAdaptor(std::move(FPM)));
     }
 
+    //
+    // Finally we run a backend pass that converts from LLVM IR to TCG,
+    // and emits the final code.
+    //
+
+    MPM.addPass(TcgGenPass(VL));
+
+    MPM.run(*M.get(), MAM);
+
     return 0;
 }
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp b/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
new file mode 100644
index 0000000000..927b8ba925
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
@@ -0,0 +1,234 @@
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
+#include "TcgGenPass.hpp"
+#include "CmdLineCategories.hpp"
+#include "Error.hpp"
+#include "HelperName.hpp"
+#include "LlvmCompat.hpp"
+#include "MapAnnotationAnalysis.hpp"
+#include "MapDebugInfoAnalysis.hpp"
+#include "MapTcgGlobalAnalysis.hpp"
+#include "TcgType.hpp"
+
+#include <llvm/ADT/PostOrderIterator.h>
+#include <llvm/ADT/SmallBitVector.h>
+#include <llvm/ADT/StringRef.h>
+#include <llvm/ADT/StringSet.h>
+#include <llvm/Analysis/CallGraph.h>
+#include <llvm/IR/BasicBlock.h>
+#include <llvm/IR/Constants.h>
+#include <llvm/IR/DerivedTypes.h>
+#include <llvm/IR/Function.h>
+#include <llvm/IR/Module.h>
+#include <llvm/Support/Debug.h>
+#include <llvm/Support/FileSystem.h>
+#include <llvm/Support/FormatVariadic.h>
+#include <llvm/Support/ToolOutputFile.h>
+#include <llvm/Support/raw_ostream.h>
+
+#define DEBUG_TYPE "tcg-gen-pass"
+
+using namespace llvm;
+
+static cl::opt<std::string>
+    OutputSourceFilename("output-source", cl::desc("output .c file."),
+                         cl::init("helper-to-tcg-emitted.c"),
+                         cl::cat(CatPipeline));
+
+static cl::opt<std::string>
+    OutputHeaderFilename("output-header", cl::desc("output .h file."),
+                         cl::init("helper-to-tcg-emitted.h"),
+                         cl::cat(CatPipeline));
+
+static cl::opt<std::string> OutputHelpersFilename(
+    "output-helpers", cl::desc("output support helper.h file."),
+    cl::init("helper-to-tcg-support-helpers.h"), cl::cat(CatPipeline));
+
+static cl::opt<std::string> OutputEnabledFilename(
+    "output-enabled", cl::desc("output list of tranlated functions."),
+    cl::init("helper-to-tcg-enabled"), cl::cat(CatPipeline));
+
+static cl::opt<std::string> OutputManualFilename(
+    "output-manual-call",
+    cl::desc(
+        "output list of tranlated functions that need to be called manually."),
+    cl::init("helper-to-tcg-manual"), cl::cat(CatPipeline));
+
+static cl::opt<bool>
+    ErrorOnTranslationFailure("error-on-translation-failure",
+                              cl::desc("Abort translation on first failure."),
+                              cl::init(false), cl::cat(CatPipeline));
+
+static cl::opt<bool>
+    SilentErrors("silent-errors",
+                 cl::desc("Don't log failed translations to stderr"),
+                 cl::init(false), cl::cat(CatVector));
+
+struct TranslatedFunction {
+    StringRef Name;
+    StringRef Decl;
+    StringRef Code;
+    StringRef DispatchCode;
+    bool IsHelper = false;
+};
+
+static Expected<TranslatedFunction>
+translateFunction(Module &M, FunctionAnalysisManager &FAM, Function *F,
+                  const TcgGlobalMapTy &TcgGlobals,
+                  const AnnotationMapTy &Annotations,
+                  const DebugInfoMapTy &DebugInfo) {
+    assert(!F->isDeclaration());
+
+    TranslatedFunction TF = {
+        .Name = F->getName(),
+    };
+
+    {
+        // Remove prefix for helper functions to get cleaner emitted names
+        TF.IsHelper = consumeHelperPrefix(TF.Name);
+    }
+
+    return mkError("Not implemented.");
+}
+
+// Backend pass to translate a LLVM IR module to TCG, producing:
+//
+//   helper-to-tcg-emitted.c          Emitted translated and support function
+//                                    definitions.
+//   helper-to-tcg-emitted.h          Emitted declarations and `gen_helper_*()`
+//                                    overrides.
+//   helper-to-tcg-support-helpers.h  Emitted support-helper declarations.
+//   helper-to-tcg-enabled            List of successfully translated functions.
+//   helper-to-tcg-manual             List of successfully translated functions
+//                                    that need to be called manually (not via
+//                                    `gen_helper_*()` override).
+//
+PreservedAnalyses TcgGenPass::run(Module &M, ModuleAnalysisManager &MAM) {
+    const auto &Annotations =
+        MAM.getResult<MapAnnotationAnalysis>(M).Annotations;
+    const auto &DebugInfo = MAM.getResult<MapDebugInfoAnalysis>(M);
+    const auto &TcgGlobals = MAM.getResult<MapTcgGlobalAnalysis>(M).Globals;
+    auto &CG = MAM.getResult<CallGraphAnalysis>(M);
+    auto &FAM =
+        MAM.getResult<FunctionAnalysisManagerModuleProxy>(M).getManager();
+
+    // Open files
+    std::error_code EC;
+    auto OF = sys::fs::OF_TextWithCRLF;
+    ToolOutputFile OutSourceFile(OutputSourceFilename, EC, OF);
+    ToolOutputFile OutHeaderFile(OutputHeaderFilename, EC, OF);
+    ToolOutputFile OutHelpersFile(OutputHelpersFilename, EC, OF);
+    ToolOutputFile OutEnabledFile(OutputEnabledFilename, EC, OF);
+    ToolOutputFile OutManualFile(OutputManualFilename, EC, OF);
+    if (EC) {
+        compat::reportFatalUsageError(mkError("Failed to open output files"));
+    }
+    raw_ostream &OutSource = OutSourceFile.os();
+    raw_ostream &OutHeader = OutHeaderFile.os();
+    raw_ostream &OutHelpers = OutHelpersFile.os();
+    raw_ostream &OutEnabled = OutEnabledFile.os();
+    raw_ostream &OutManual = OutManualFile.os();
+
+    // Vector of translation results, order matters, lower indices are emitted
+    // higher up in the output file, and may be used by the higher indices.
+    SmallVector<TranslatedFunction, 16> TranslatedFunctions;
+    // Two sets used for quickly looking up whether or not a function has
+    // already been translated, or the translation failed.
+    SmallPtrSet<Function *, 16> FailedToTranslateFunction;
+    SmallPtrSet<Function *, 16> HasTranslatedFunction;
+
+    // Iterate over and try to translate all non-declaration functions that
+    // remain in the module.  Take some care to propagate translation failures
+    // deeper in the call-stack to shallower functions.
+    for (Function &F : M) {
+        if (F.isDeclaration()) {
+            continue;
+        }
+
+        // Depth first traversal of call graph.  Needed to ensure called
+        // functions are translated before the current function.
+        CallGraphNode *Node = CG[&F];
+        for (auto *N : post_order(Node)) {
+            Function *F = N->getFunction();
+            // Skip translation of invalid functions or those that have been
+            // successfully translated.
+            if (!F or F->isDeclaration() or HasTranslatedFunction.contains(F)) {
+                continue;
+            }
+
+            // If any of the functions callees have failed to translate, fail
+            // this one as well.
+            if (any_of(*N, [&](const auto &C) {
+                    return FailedToTranslateFunction.contains(
+                        C.second->getFunction());
+                })) {
+                FailedToTranslateFunction.insert(F);
+                continue;
+            }
+
+            // Reset variable IDs for the current function, since al TcgVs are
+            // function-local.
+            TcgV::resetId();
+
+            auto Translated = translateFunction(M, FAM, F, TcgGlobals,
+                                                Annotations, DebugInfo);
+            if (!Translated) {
+                FailedToTranslateFunction.insert(F);
+                if (!SilentErrors) {
+                    errs() << "Failed to translate " << F->getName() << " ("
+                           << Translated.takeError() << "), skipping callers\n";
+                }
+                if (ErrorOnTranslationFailure) {
+                    return PreservedAnalyses::all();
+                }
+            } else {
+                TranslatedFunctions.push_back(*Translated);
+                HasTranslatedFunction.insert(F);
+            }
+        }
+    }
+
+    // Preamble
+    OutSource << "#include \"qemu/osdep.h\"\n";
+    OutSource << "#include \"qemu/log.h\"\n";
+    OutSource << "#include \"cpu.h\"\n";
+    OutSource << "#include \"translate.h\"\n";
+    OutSource << "#include \"tcg/tcg-op.h\"\n";
+    OutSource << "#include \"tcg/tcg-op-gvec.h\"\n";
+    OutSource << "#include \"tcg/tcg.h\"\n";
+    OutSource << "#include \"tcg/tcg-global-mappings.h\"\n";
+
+    StringRef HeaderPath = OutputHeaderFilename;
+    HeaderPath = HeaderPath.substr(HeaderPath.find_last_of('/') + 1);
+    OutSource << "#include \"" << HeaderPath << "\"\n";
+
+    // Emit translated functions
+    for (auto &TF : TranslatedFunctions) {
+        OutSource << '\n' << TF.Code;
+        OutHeader << TF.Decl << '\n';
+        OutEnabled << TF.Name << '\n';
+    }
+
+    OutSourceFile.keep();
+    OutHeaderFile.keep();
+    OutHelpersFile.keep();
+    OutEnabledFile.keep();
+    OutManualFile.keep();
+
+    return PreservedAnalyses::all();
+}
-- 
2.52.0


