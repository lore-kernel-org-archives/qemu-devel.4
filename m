Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FB9606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:29:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=GsOh92CP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=muhOMdHI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=Ca2IWMEST8PDKK68DCv2w26G0epXCHt3lrTvbbAoorQ=; b=GsOh92CPtvM+d+gewjbCo2
	Ss49uGZaERgNhp/2eUA3duVt81INTloCYw7FgirHNl1BsZOminetqZCVQXEKXrnlbA1x/Y85yWa5O
	6uQZNkHB+vb8JOaRMkCZ28Yx+bYF/vrK+hSxIdZOmz0neXi+Qz/ae4ZtiGhcNxfW+UVh7rsOiNr2G
	izqriJWFj3Ym8Wwx/2S5Yaq2Vf4qWRs6GhdnHL+GLUjulPjqO5Xjmr85GEiJGjAa59ch90Noj1Csw
	/4++Iz5xeUBzCkpLt7i6JMXREe1kEszg7tyimsrA6Eszt6TZF0thP/xcQMVJ8LgESLGNworTWSl2N
	HQM3YKv4o1YQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibwF-0005ZB-J9; Tue, 29 Dec 2026 13:28:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibv8-0004dn-DA
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:44 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibv5-0000sh-K8
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=Ca2IWMEST8PDKK68DCv2w26G0epXCHt3lrTvbbAoorQ=; b=muhOMdHI9MxGcfh
 N7PPIe1/L6t5gjML4GJ//tN274PYOAtwNzYdYdURDSx+zpCWTwRTKt5kzLikbh8l7+o+Y185jjM19
 GBFvvTXWwMvhwBmOhaozG20V41bUclyL3TBKEH9kAJtVI8/I7c7iSyAnWrxyXRmHj9+kUqxz04fTb
 t4=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 20/56] helper-to-tcg: Add guest vector layout description
Date: Tue, 29 Dec 2026 19:32:35 +0100
Message-ID: <20261229183312.27880-21-anjo@rev.ng>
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

Vectors are represented as arrays of host-endian blocks at least 64 bits in
size, the size of which is configurable.  Lane 0 in each block may be
placed either at the most- or least-significant bytes.

This covers a wide range of QEMU targets' vector representations.

Vector layout information is used later when mapping constant
expressions such as constant vectors, and when emitting helper functions
for performing size-changing operations.

Signed-off-by: Anton Johansson <anjo@rev.ng>
Reviewed-by: Alessandro Di Federico <ale@rev.ng>
---
 .../include/CmdLineCategories.hpp             |   1 +
 .../helper-to-tcg/include/VectorLayout.hpp    | 143 ++++++++++++++++++
 subprojects/helper-to-tcg/src/Pipeline.cpp    |  43 +++++-
 3 files changed, 186 insertions(+), 1 deletion(-)
 create mode 100644 subprojects/helper-to-tcg/include/VectorLayout.hpp

diff --git a/subprojects/helper-to-tcg/include/CmdLineCategories.hpp b/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
index d0eebe46df..def8ab748f 100644
--- a/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
+++ b/subprojects/helper-to-tcg/include/CmdLineCategories.hpp
@@ -18,3 +18,4 @@
 #include <llvm/Support/CommandLine.h>
 
 extern llvm::cl::OptionCategory CatPipeline;
+extern llvm::cl::OptionCategory CatVector;
diff --git a/subprojects/helper-to-tcg/include/VectorLayout.hpp b/subprojects/helper-to-tcg/include/VectorLayout.hpp
new file mode 100644
index 0000000000..808612725b
--- /dev/null
+++ b/subprojects/helper-to-tcg/include/VectorLayout.hpp
@@ -0,0 +1,143 @@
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
+#include <llvm/ADT/ArrayRef.h>
+#include <llvm/ADT/SmallVector.h>
+
+#include <algorithm>
+#include <assert.h>
+#include <stddef.h>
+#include <stdint.h>
+
+// Vector Layout
+//
+// Vector layouts among QEMU guests is quite diverse, this header aims to be
+// simple but still capture a large subset of targets.
+//
+// Guest vectors are assumed to be divided into host-endian blocks of a
+// configurable size (>= 64-bit and power-of-two), with block 0 always being at
+// the lowest address.  Blocks in turn are divided into 64-bit columns which are
+// used when interfacing with QEMUs `gvec` API.
+//
+// Below is a 32-byte <32 x i8> guest vector consisting of 16-byte blocks,
+// 8-byte columns, and 1-byte lanes for each element in the vector.  Elements
+// count from 1-32 in hex to indicate their position in memory.  Note this
+// example is for a little-endian host with `LeastSignificant` lane preference
+// meaning lane 0 is at the least significant bytes of each block.
+//
+//   Guest vector <32 x i8> {1, 2, 3, ..., 32}
+//   +---------------------------------+---------------------------------+
+//   |              BLOCK 0            |              BLOCK 1            |
+//   +----------------+----------------+----------------+----------------+
+//   |    COLUMN 0    |    COLUMN 1    |    COLUMN 2    |    COLUMN 3    |
+//   |0102030405060708|090A0B0C0D0E0F10|1112131415161718|191A1B1C1D1E1F20|
+//
+//   LOW ADDRESS                                              HIGH ADDRESS
+//
+// On a big-endian host, the vector would instead be expressed in memory as
+//
+//   Guest vector <32 x i8> {1, 2, 3, ..., 32}
+//   +---------------------------------+---------------------------------+
+//   |              BLOCK 0            |              BLOCK 1            |
+//   +----------------+----------------+----------------+----------------+
+//   |    COLUMN 1    |    COLUMN 0    |    COLUMN 3    |    COLUMN 2    |
+//   |100F0E0D0C0B0A09|0807060504030201|201F1E1D1C1B1A19|1817161514131211|
+//
+//   LOW ADDRESS                                              HIGH ADDRESS
+//
+// with the column order having shifted to make sure the host-endian blocks
+// retain the same value.  Blocks are also allowed to be equal or greater in
+// size that the guest vector, at which point the entire memory view of the
+// vector would reverse when going from a little to big-endian host.
+//
+// The lane preference may also be changed to `MostSignificant` which for the
+// little-endian example places lane 0 and the highest address of block 0.
+// Note, that `MostSignificant` on little-endian and `LeastSignificant` on
+// big-endian hosts are equivalent in their memory representation, but will
+// differ in how they are emitted in C:
+//
+//   // MostSignificant, little endian
+//   uint64_t vec[] = {0x90A0B0C0D0E0F10, 0x102030405060708, ...};
+//
+//   // LeastSignificant, big endian
+//   uint64_t vec[] = {0x100F0E0D0C0B0A09, 0x807060504030201, ...};
+//
+
+enum LanePreference {
+    LeastSignificant,
+    MostSignificant,
+};
+
+struct VectorLayout {
+    bool HostBigEndian = false;
+    LanePreference Lane0 = LeastSignificant;
+    size_t BlockBytes = 8;
+
+    size_t index(bool Reverse, size_t Count, size_t I, size_t J) const {
+        if (Reverse) {
+            return Count * I + (J ^ (Count - 1));
+        } else {
+            return Count * I + J;
+        }
+    }
+
+    // Return the index into a linear array of lane L in column C
+    size_t indexLane(size_t LanesPerColumn, size_t C, size_t L) const {
+        const bool Reverse = (Lane0 == MostSignificant);
+        return index(Reverse, LanesPerColumn, C, L);
+    }
+
+    // Return the index into a linear array of
+    size_t indexBlock(size_t BlocksPerVec, size_t I) const {
+        const bool Reverse = (HostBigEndian ^ (Lane0 == MostSignificant));
+        return index(Reverse, BlocksPerVec, 0, I);
+    }
+
+    // Given a logical LLVM vector `Lanes` with zero-exented elements of size
+    // `LaneBits`, pack the element corresponding to column `C` to a 64-bit
+    // integer.  Lanes past the end of the vector are treated as 0.
+    uint64_t packColumn(llvm::ArrayRef<uint64_t> Lanes, size_t LaneBits,
+                        size_t C) const {
+        const size_t LanesPerColumn = 64 / LaneBits;
+        uint64_t Column = 0;
+        for (size_t L = 0; L < LanesPerColumn; ++L) {
+            const size_t Index = indexLane(LanesPerColumn, C, L);
+            if (Index < Lanes.size()) {
+                Column |= Lanes[Index] << (LaneBits * L);
+            }
+        }
+        return Column;
+    }
+
+    // Given a logical LLVM vector `Lanes` with zero-exented elements of size
+    // `LaneBits`, pack all lanes into 64-bit columns, returned in host-order.
+    // Lanes past the end of the vector are treated as 0.
+    llvm::SmallVector<uint64_t, 8> packColumns(llvm::ArrayRef<uint64_t> Lanes,
+                                               size_t LaneBits) const {
+        assert(BlockBytes >= 8);
+        const size_t ColumnCount = (Lanes.size() * (LaneBits / 8) + 7) / 8;
+        const size_t ColumnsPerBlock = std::min(ColumnCount, BlockBytes / 8);
+        llvm::SmallVector<uint64_t, 8> Columns(ColumnCount);
+        for (size_t C = 0; C < ColumnCount; ++C) {
+            Columns[indexBlock(ColumnsPerBlock, C)] =
+                packColumn(Lanes, LaneBits, C);
+        }
+        return Columns;
+    }
+};
diff --git a/subprojects/helper-to-tcg/src/Pipeline.cpp b/subprojects/helper-to-tcg/src/Pipeline.cpp
index c65bc821f2..0f3f8982c0 100644
--- a/subprojects/helper-to-tcg/src/Pipeline.cpp
+++ b/subprojects/helper-to-tcg/src/Pipeline.cpp
@@ -15,11 +15,13 @@
 //  along with this program; if not, see <http://www.gnu.org/licenses/>.
 //
 
+#include "Error.hpp"
 #include "HelperName.hpp"
 #include "LlvmCompat.hpp"
 #include "MapAnnotationAnalysis.hpp"
 #include "MapDebugInfoAnalysis.hpp"
 #include "PrepareForOptPass.hpp"
+#include "VectorLayout.hpp"
 
 #include <llvm/Analysis/AliasAnalysis.h>
 #include <llvm/Analysis/CGSCCPassManager.h>
@@ -37,7 +39,9 @@
 #include <llvm/Passes/PassBuilder.h>
 #include <llvm/Support/CommandLine.h>
 #include <llvm/Support/Debug.h>
+#include <llvm/Support/FormatVariadic.h>
 #include <llvm/Support/InitLLVM.h>
+#include <llvm/Support/MathExtras.h>
 #include <llvm/Support/SourceMgr.h>
 #include <llvm/Support/TargetSelect.h>
 #include <llvm/Target/TargetMachine.h>
@@ -49,6 +53,7 @@
 using namespace llvm;
 
 cl::OptionCategory CatPipeline("Pipeline Options");
+cl::OptionCategory CatVector("Vector Layout Options");
 
 cl::opt<std::string>
     HelperPrefix("helper-prefix",
@@ -71,6 +76,27 @@ static cl::opt<std::string>
               cl::init(""), cl::cat(CatPipeline));
 #endif
 
+static llvm::cl::opt<bool> VecForceBigEndian(
+    "vec-force-big-endian",
+    cl::desc("Force emission of vector operations as if on a big-endian host."),
+    cl::init(false), cl::cat(CatVector));
+
+static llvm::cl::opt<size_t>
+    VecBlockBytes("vec-block-bytes",
+                  cl::desc("Sets the size of the host-endian blocks vector "
+                           "used to represent target vectors."),
+                  cl::init(64), cl::cat(CatVector));
+
+static llvm::cl::opt<LanePreference> VecLane0(
+    "vec-lane-0",
+    cl::desc("Set whether lane 0 is treated as the high- or low-end "
+             "bytes of the vector blocks ([most|least]-significant)."),
+    cl::values(clEnumVal(LeastSignificant,
+                         "Vector lane 0 is in the least-significant bytes"),
+               clEnumVal(MostSignificant,
+                         "Vector lane 0 is in the most-significant bytes")),
+    cl::init(LeastSignificant), cl::cat(CatVector));
+
 // Define a TargetTransformInfo (TTI) subclass, this allows for overriding
 // common per-llvm-target information expected by other LLVM passes, such
 // as the width of the largest scalar/vector registers.  Needed for consistent
@@ -111,7 +137,7 @@ class TcgTTI : public BasicTTIImplBase<TcgTTI> {
 
 int main(int argc, char **argv) {
     InitLLVM X(argc, argv);
-    cl::HideUnrelatedOptions(CatPipeline);
+    cl::HideUnrelatedOptions({&CatPipeline, &CatVector});
 
     InitializeAllTargets();
     InitializeAllTargetMCs();
@@ -137,10 +163,25 @@ int main(int argc, char **argv) {
     }
 #endif
 
+    if (!isPowerOf2_32(VecBlockBytes) or VecBlockBytes < 8) {
+        compat::reportFatalUsageError(mkError(
+            formatv("--{0} must be a power-of-two and at least 8 bytes.",
+                    VecBlockBytes.ArgStr)
+                .str()));
+    }
+
     LLVMContext Context;
     SMDiagnostic Err;
     std::unique_ptr<Module> M = parseIRFile(InputFile, Err, Context);
 
+    // After we have a module we can get the data layout and determine host
+    // endianness.
+    VectorLayout VL = {
+        .HostBigEndian = VecForceBigEndian or M->getDataLayout().isBigEndian(),
+        .Lane0 = VecLane0,
+        .BlockBytes = VecBlockBytes,
+    };
+
     // Create a new TargetMachine to represent a TCG target,
     // we use x86_64 as a base and derive from that using a
     // TargetTransformInfo to provide allowed scalar and vector
-- 
2.52.0


