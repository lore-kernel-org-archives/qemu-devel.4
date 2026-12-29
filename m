Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B01606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=skxJD6DI;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=jnhMGEIU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=yQw1gkQO05nvHanSnsIP2uDHPq89c4A7Cssquc4fpQM=; b=skxJD6DIA9n2WFm4rlEuh0
	kW7oXBCxcB95bRMYzYc9X48s8vde3ahW0bAhQ6bdvtWg1GrUaecuvpQsPbn3+1Iy1GX517Q6lSjNJ
	Ho1M9tvVk6WXQ6tXoiGmlyRk+rIbYM5v/fRa4wkH5i31TbfiJ650dJAXPo+UTDgwkto7M4gNKDykG
	7k5nPvVpStmaWagqh2ZzBOHR4a7pknmodabiar9rZL7XFi7ODYV7OlaALkT1eR+K+6Mz3ugrQv5xJ
	V3gC3sCFjtbHcosl8GVGUGKql9cES+4lQkWPeslMBNbi5koCnxiKmAJ4aBft7h/ffjZ55ojrTfARg
	ykRmW0Fi47DA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibyp-0003iV-MB; Tue, 29 Dec 2026 13:31:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvd-0004sp-Vg
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:15 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvR-0002wz-FL
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=yQw1gkQO05nvHanSnsIP2uDHPq89c4A7Cssquc4fpQM=; b=jnhMGEIU3UZR7yk
 mvCVGK64FrtwoRls/EJDlLLJpT1mJBRx2DhSwntqgDGxzbj/pTQpM+fmrc42YFqLDDI5HNE8Aaa4F
 eanDAtsdY67/v/e/tQPb4GXzl7p/kZxIGZKrt5y3QpcUXzRskt8De1rHn0uA/mZI+J7hgwFe84Z5l
 Ns=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 34/56] helper-to-tcg: TcgGenPass,
 emit scaffolding for generated code
Date: Tue, 29 Dec 2026 19:32:49 +0100
Message-ID: <20261229183312.27880-35-anjo@rev.ng>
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

Emits strings and produces output files (helper-to-tcg-emitted.[c|h],
helper-to-tcg-enabled, helper-to-tcg-manual).

No TCG code is produced for functions in this commit, only declarations,
empty definitions, `gen_helper_*()` overrides, and support functions are
emitted.  This commit emits all scaffolding required by the translated
TCG code.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 .../src/TcgGenPass/TcgGenPass.cpp             | 182 +++++++++++++++++-
 1 file changed, 174 insertions(+), 8 deletions(-)

diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp b/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
index 927b8ba925..8779b1c52f 100644
--- a/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
@@ -23,7 +23,10 @@
 #include "MapAnnotationAnalysis.hpp"
 #include "MapDebugInfoAnalysis.hpp"
 #include "MapTcgGlobalAnalysis.hpp"
+#include "StringBuilder.hpp"
+#include "TcgEmit.hpp"
 #include "TcgType.hpp"
+#include "ValueMapping.hpp"
 
 #include <llvm/ADT/PostOrderIterator.h>
 #include <llvm/ADT/SmallBitVector.h>
@@ -32,6 +35,7 @@
 #include <llvm/Analysis/CallGraph.h>
 #include <llvm/IR/BasicBlock.h>
 #include <llvm/IR/Constants.h>
+#include <llvm/IR/DebugInfo.h>
 #include <llvm/IR/DerivedTypes.h>
 #include <llvm/IR/Function.h>
 #include <llvm/IR/Module.h>
@@ -79,19 +83,59 @@ static cl::opt<bool>
                  cl::desc("Don't log failed translations to stderr"),
                  cl::init(false), cl::cat(CatVector));
 
+static cl::opt<std::string>
+    TempVectorBlock("temp-vector-block",
+                    cl::desc("Name of uint8_t[...] field in CPUArchState used "
+                             "for allocating temporary gvec variables"),
+                    cl::cat(CatVector));
+
+static cl::opt<uint32_t> MaxVectorInstructions(
+    "max-vector-instructions",
+    cl::desc(
+        "Maximum number of vector instructions an emitted function may have"),
+    cl::init(0), cl::cat(CatVector));
+
+// Size in bytes of the `--temp-vector-block` field in `CPUArchState`, which
+// limits the vector temporaries of a translated function.  Returns 0 if the
+// field does not exist.
+static uint64_t findTempVectorBlockBytes(const Module &M) {
+    // Field names are only available in debug info.
+    DebugInfoFinder Finder;
+    Finder.processModule(M);
+    for (const DIType *Ty : Finder.types()) {
+        auto *Struct = dyn_cast<DICompositeType>(Ty);
+        if (!Struct or Struct->getName() != "CPUArchState") {
+            continue;
+        }
+        for (const DINode *Element : Struct->getElements()) {
+            auto *Field = dyn_cast<DIDerivedType>(Element);
+            if (Field and Field->getName() == TempVectorBlock) {
+                return Field->getSizeInBits() / 8;
+            }
+        }
+    }
+
+    return 0;
+}
+
+// Strings are owned by the module-level `StringBuilder`.
 struct TranslatedFunction {
     StringRef Name;
     StringRef Decl;
     StringRef Code;
     StringRef DispatchCode;
     bool IsHelper = false;
+    bool IsVectorInstruction = false;
+    bool NeedDisasContext = false;
+    bool HasVectorTemporaries = false;
+    bool NeedVectorSizeChangeOps = false;
 };
 
-static Expected<TranslatedFunction>
-translateFunction(Module &M, FunctionAnalysisManager &FAM, Function *F,
-                  const TcgGlobalMapTy &TcgGlobals,
-                  const AnnotationMapTy &Annotations,
-                  const DebugInfoMapTy &DebugInfo) {
+static Expected<TranslatedFunction> translateFunction(
+    Module &M, FunctionAnalysisManager &FAM, Function *F,
+    const TcgGlobalMapTy &TcgGlobals, const AnnotationMapTy &Annotations,
+    const DebugInfoMapTy &DebugInfo, uint64_t TempVectorBlockBytes,
+    StringBuilder &Scratch, StringBuilder &Output) {
     assert(!F->isDeclaration());
 
     TranslatedFunction TF = {
@@ -103,7 +147,67 @@ translateFunction(Module &M, FunctionAnalysisManager &FAM, Function *F,
         TF.IsHelper = consumeHelperPrefix(TF.Name);
     }
 
-    return mkError("Not implemented.");
+    StringStream Body(Output);
+    CEmitter CE(Scratch);
+    TcgEmitter TE(Body, CE, Scratch);
+    TempAllocationData TAD;
+
+    // Following block of function calls make up the majority of the backend,
+    // the rest is mostly string emission.
+    {
+        // Populated in coming commits.
+    }
+
+    SmallVector<TcgV, 4> CArgs;
+    if (!F->getReturnType()->isVoidTy()) {
+        assert(TAD.hasReturnValue());
+        TF.IsVectorInstruction = (TAD.ReturnValue.Kind == IrPtrToVector);
+        CArgs.push_back(TAD.ReturnValue);
+    }
+    for (const Argument &Arg : F->args()) {
+        TcgV T = TAD.Map[&Arg];
+        TF.IsVectorInstruction |= (T.Kind == IrPtrToVector);
+        CArgs.push_back(T);
+    }
+
+    StringRef GenHelperCall =
+        translatedHelperCall(TE, CE, Output, TF.Name, CArgs);
+    StringRef Declaration =
+        translatedDeclaration(TE, Output, TF.Name, CArgs, TE.NeedDisasContext);
+    StringRef Definition =
+        translatedDefinition(Output, F, Declaration, Body.ref());
+
+    TF.DispatchCode = GenHelperCall;
+    TF.Decl = Declaration;
+    TF.Code = Definition;
+
+    if (TE.allocatedVectorMemory() > TempVectorBlockBytes) {
+        if (TempVectorBlockBytes > 0) {
+            return mkError(formatv("Uses too much vector memory: {0} > {1}",
+                                   TE.allocatedVectorMemory(),
+                                   TempVectorBlockBytes)
+                               .str());
+        } else {
+            return mkError(
+                formatv("Requires vector memory but --{0} is not set.",
+                        TempVectorBlock.ArgStr)
+                    .str());
+        }
+    }
+
+    if (MaxVectorInstructions > 0 and
+        TE.numVectorInstructions() > MaxVectorInstructions) {
+        return mkError(formatv("Uses too many vector instructions: {0} > {1}",
+                               TE.numVectorInstructions(),
+                               MaxVectorInstructions)
+                           .str());
+    }
+
+    TF.HasVectorTemporaries = (TE.allocatedVectorMemory() > 0);
+    TF.NeedVectorSizeChangeOps = TE.NeedVectorSizeChangeOps;
+    TF.NeedDisasContext |= TE.NeedDisasContext;
+
+    return TF;
 }
 
 // Backend pass to translate a LLVM IR module to TCG, producing:
@@ -119,6 +223,18 @@ translateFunction(Module &M, FunctionAnalysisManager &FAM, Function *F,
 //                                    `gen_helper_*()` override).
 //
 PreservedAnalyses TcgGenPass::run(Module &M, ModuleAnalysisManager &MAM) {
+    uint64_t TempVectorBlockBytes = 0;
+    if (TempVectorBlock.getNumOccurrences() > 0) {
+        TempVectorBlockBytes = findTempVectorBlockBytes(M);
+        if (TempVectorBlockBytes == 0) {
+            compat::reportFatalUsageError(
+                mkError(formatv("--{0}: no field \"{1}\" in debug info of "
+                                "CPUArchState",
+                                TempVectorBlock.ArgStr, TempVectorBlock)
+                            .str()));
+        }
+    }
+
     const auto &Annotations =
         MAM.getResult<MapAnnotationAnalysis>(M).Annotations;
     const auto &DebugInfo = MAM.getResult<MapDebugInfoAnalysis>(M);
@@ -151,6 +267,13 @@ PreservedAnalyses TcgGenPass::run(Module &M, ModuleAnalysisManager &MAM) {
     // already been translated, or the translation failed.
     SmallPtrSet<Function *, 16> FailedToTranslateFunction;
     SmallPtrSet<Function *, 16> HasTranslatedFunction;
+    bool NeedVectorMem = false;
+    bool NeedVectorSizeChangeOps = false;
+    bool NeedDisasContext = false;
+    // `Output` owns the emitted code of all translated functions, `Scratch`
+    // owns function-local strings and is reset between functions.
+    StringBuilder Output;
+    StringBuilder Scratch;
 
     // Iterate over and try to translate all non-declaration functions that
     // remain in the module.  Take some care to propagate translation failures
@@ -184,9 +307,11 @@ PreservedAnalyses TcgGenPass::run(Module &M, ModuleAnalysisManager &MAM) {
             // Reset variable IDs for the current function, since al TcgVs are
             // function-local.
             TcgV::resetId();
+            Scratch.reset();
 
-            auto Translated = translateFunction(M, FAM, F, TcgGlobals,
-                                                Annotations, DebugInfo);
+            auto Translated =
+                translateFunction(M, FAM, F, TcgGlobals, Annotations, DebugInfo,
+                                  TempVectorBlockBytes, Scratch, Output);
             if (!Translated) {
                 FailedToTranslateFunction.insert(F);
                 if (!SilentErrors) {
@@ -199,6 +324,9 @@ PreservedAnalyses TcgGenPass::run(Module &M, ModuleAnalysisManager &MAM) {
             } else {
                 TranslatedFunctions.push_back(*Translated);
                 HasTranslatedFunction.insert(F);
+                NeedVectorMem |= Translated->HasVectorTemporaries;
+                NeedVectorSizeChangeOps |= Translated->NeedVectorSizeChangeOps;
+                NeedDisasContext |= Translated->NeedDisasContext;
             }
         }
     }
@@ -217,11 +345,49 @@ PreservedAnalyses TcgGenPass::run(Module &M, ModuleAnalysisManager &MAM) {
     HeaderPath = HeaderPath.substr(HeaderPath.find_last_of('/') + 1);
     OutSource << "#include \"" << HeaderPath << "\"\n";
 
+    if (NeedVectorSizeChangeOps) {
+        emitVectorSizeChangeOps(OutSource, OutHelpers, VL);
+    }
+
+    if (NeedVectorMem) {
+        emitVectorMem(OutSource, TempVectorBlock);
+    }
+
+    if (NeedDisasContext) {
+        // Forward declare `DisasContext` in the header, if necessary.
+        OutHeader << "struct DisasContext;\n";
+        OutHeader << "typedef struct DisasContext DisasContext;\n";
+    }
+
     // Emit translated functions
     for (auto &TF : TranslatedFunctions) {
         OutSource << '\n' << TF.Code;
         OutHeader << TF.Decl << '\n';
         OutEnabled << TF.Name << '\n';
+        if (TF.NeedDisasContext) {
+            OutManual << TF.Name << '\n';
+        }
+    }
+
+    OutHeader << "#include \"tcg/helper-info.h\"\n";
+    OutHeader << "#include \"exec/helper-head.h.inc\"\n";
+    for (Function &F : M) {
+        StringRef Name = F.getName();
+        if (!consumeHelperPrefix(Name)) {
+            continue;
+        }
+        if (!HasTranslatedFunction.contains(&F)) {
+            SmallVector<Type *> ArgTys;
+            for (auto &A : F.args()) {
+                ArgTys.push_back(A.getType());
+            }
+            emitHelperGen(OutHeader, Name, F.getReturnType(), ArgTys);
+        }
+    }
+    for (TranslatedFunction &TF : TranslatedFunctions) {
+        if (!TF.NeedDisasContext) {
+            OutHeader << TF.DispatchCode;
+        }
     }
 
     OutSourceFile.keep();
-- 
2.52.0


