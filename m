Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51918606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=D5IZu3U+;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=XfNXKpe+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=FUYWMhzFSGwaFqSuYrqNNqwIIT49UfKODCVfUEsKOWc=; b=D5IZu3U+RSmcztGy6YLROn
	7t/pf7wrlWnGDp5VPBKVDch8bjtSl6B3Jem4TafssTJMnN4Tf9xYrEVV0ol/fBTbVLn8oa+SZ2Umo
	VP/4sUXATiGsyOUaIwSxVIPia1dSGP1fIvEy5ds1WgzN+De9v1ZH9TLemtTykHoRlKCHXYw07oUBY
	UlpRhS7OyYwPKBmcKlPOad2ZyVViNjip6eVg4MkM+58PAK9nAS/nK3E2B1va8FrFc1iE0SYDGpu4t
	+FgSzrRLIVLjSp98raP/kgGwSBiInkmXlpM+ZTqyyJdEzdrKztDr6zEWjMscXEIe5N1Bh4e+0tDzm
	JSrxd5+yR2ow==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibx3-00072h-0g; Tue, 29 Dec 2026 13:29:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvd-0004sm-Oa
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:15 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvU-0003Bj-3X
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=FUYWMhzFSGwaFqSuYrqNNqwIIT49UfKODCVfUEsKOWc=; b=XfNXKpe+QWVyTFy
 naYcqY139BQiggCD86E9o5lsvKrccDEMTqpktDzJ31UpNe9D4DeOmk0dIwEOpoIeNz8lrfqUo3HNq
 xl0BCduRs7K8Io4PXwIoQW8GJ7+yGhUh7R4Iv4cYoIex2+ZH7Aqm24JRamek3YtrPRXmkVGp5ja3T
 ro=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 36/56] helper-to-tcg: TcgGenPass, map arguments to TCG
Date: Tue, 29 Dec 2026 19:32:51 +0100
Message-ID: <20261229183312.27880-37-anjo@rev.ng>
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

Mapping for arguments is slightly different than other `Value`s and
depend on function annotations, perform it as a separate pass.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 subprojects/helper-to-tcg/meson.build         |   1 +
 .../src/TcgGenPass/MapArguments.cpp           | 123 ++++++++++++++++++
 .../src/TcgGenPass/TcgGenPass.cpp             |   5 +
 .../src/TcgGenPass/ValueMapping.hpp           |  10 ++
 4 files changed, 139 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/MapArguments.cpp

diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index d37262b21a..c208cccb88 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -52,6 +52,7 @@ sources = [
     'src/TcgGenPass/TcgGenPass.cpp',
     'src/TcgGenPass/TcgEmit.cpp',
     'src/TcgGenPass/LinearizeBlocks.cpp',
+    'src/TcgGenPass/MapArguments.cpp',
 ]
 
 clang = bindir / 'clang'
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/MapArguments.cpp b/subprojects/helper-to-tcg/src/TcgGenPass/MapArguments.cpp
new file mode 100644
index 0000000000..ae7648a831
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/MapArguments.cpp
@@ -0,0 +1,123 @@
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
+#include "ValueMapping.hpp"
+
+#include "Error.hpp"
+#include "MapAnnotationAnalysis.hpp"
+#include "TcgType.hpp"
+
+#include <llvm/IR/Constants.h>
+#include <llvm/IR/DerivedTypes.h>
+#include <llvm/IR/Function.h>
+#include <llvm/IR/Module.h>
+
+#define DEBUG_TYPE "map-arguments"
+
+//
+// Map Arguments
+//
+// Assign `TcgV`s to function arguments, taking function annotations into
+// account to force types.  Mapping them early and separately both makes sure
+// that no other pass accidently assign to them, and separates out any special
+// case logic that's necessary.
+//
+
+using namespace llvm;
+
+static Expected<TcgV> mapIntegerArgument(TempAllocationData &TAD,
+                                         const DebugInfoMapTy &DebugInfo,
+                                         const Argument *Arg,
+                                         uint8_t Annotations) {
+    auto *IntTy = cast<IntegerType>(Arg->getType());
+    auto Size = ValueSize::fromLlvmType(IntTy);
+    if (!Size) {
+        return Size.takeError();
+    }
+
+    StringRef Name = DebugInfo.getVarName(Arg);
+
+    TcgV Tcg;
+    if ((Annotations & (uint8_t)ArgumentAnnotation::Immediate) != 0) {
+        Tcg = TcgV::makeImmediate(Name, *Size);
+    } else {
+        Tcg = TcgV::makeTemp(*Size, IrValue);
+        Tcg.Name = Name;
+    }
+    Tcg.Flags |= MappedToArgument;
+    return TAD.map(Arg, Tcg);
+}
+
+static Expected<TcgV> mapPointerArgument(TempAllocationData &TAD,
+                                         const DebugInfoMapTy &DebugInfo,
+                                         const Argument *Arg,
+                                         uint8_t Annotations) {
+    // If the value has an associated name from the debug information, use it
+    StringRef Name{};
+    if (auto It = DebugInfo.find(Arg); It != DebugInfo.end()) {
+        Name = It->second.VarName;
+    }
+
+    TcgV Tcg;
+    if ((Annotations & (uint8_t)ArgumentAnnotation::PtrToVector) != 0) {
+        Tcg = TcgV::makeVector({});
+    } else {
+        Tcg = TcgV::makeTemp({}, IrPtr);
+    }
+    Tcg.Flags |= MappedToArgument;
+    Tcg.Name = Name;
+    return TAD.map(Arg, Tcg);
+}
+
+static Expected<TcgV> mapArgument(TempAllocationData &Data,
+                                  const DebugInfoMapTy &DebugInfo,
+                                  const Argument *Arg, uint8_t Annotations) {
+    // We only map each argument once, assert it's not been mapped previously.
+    assert(!Data.Map.count(Arg));
+
+    Type *Ty = Arg->getType();
+    if (isa<IntegerType>(Ty)) {
+        return mapIntegerArgument(Data, DebugInfo, Arg, Annotations);
+    } else if (isa<PointerType>(Ty)) {
+        return mapPointerArgument(Data, DebugInfo, Arg, Annotations);
+    }
+
+    return mkError("Unable to map value ", Arg);
+}
+
+Error mapArguments(const llvm::Function &F,
+                   const AnnotationMapTy &AnnotationMap,
+                   const DebugInfoMapTy &DebugInfo, TempAllocationData &Data) {
+    // Map arguments
+    for (size_t I = 0; I < F.arg_size(); ++I) {
+        const Argument *Arg = F.getArg(I);
+        auto It = AnnotationMap.find(&F);
+        const uint8_t Annotations =
+            (It != AnnotationMap.end()) ? It->second.getArgFlag(I) : 0;
+        Expected<TcgV> TcgArg = mapArgument(Data, DebugInfo, Arg, Annotations);
+        if (!TcgArg) {
+            return TcgArg.takeError();
+        }
+        LLVM_DEBUG({
+            dbgs() << "Mapped argument " << *Arg << " to: \n";
+            TcgArg->dump(dbgs());
+        });
+    }
+
+    return Error::success();
+}
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp b/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
index b0d7ec09eb..5e397ce860 100644
--- a/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
@@ -165,6 +165,11 @@ static Expected<TranslatedFunction> translateFunction(
                 dbgs() << *BB << "\n";
             }
         });
+
+        // Map arguments to `TcgV`, store results in `TempAllocationData`.
+        if (auto Err = mapArguments(*F, Annotations, DebugInfo, TAD); Err) {
+            return Err;
+        }
     }
 
     SmallVector<TcgV, 4> CArgs;
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp b/subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp
index efcd6ac864..25cf70f857 100644
--- a/subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp
@@ -17,6 +17,8 @@
 
 #pragma once
 
+#include "MapAnnotationAnalysis.hpp"
+#include "MapDebugInfoAnalysis.hpp"
 #include "TcgType.hpp"
 
 #include <llvm/ADT/SmallSet.h>
@@ -78,3 +80,11 @@ getOperands(const llvm::Instruction *const I) {
         return I->operands();
     }
 }
+
+// Map arguments of function `F` to `TcgV`.
+//
+// Defined in MapArguments.cpp
+llvm::Error mapArguments(const llvm::Function &F,
+                         const AnnotationMapTy &AnnotationMap,
+                         const DebugInfoMapTy &DebugInfo,
+                         TempAllocationData &TAD);
-- 
2.52.0


