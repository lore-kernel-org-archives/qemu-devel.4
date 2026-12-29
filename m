Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EB8606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=oSg9MRV1;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=CcxL4JbO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=5KC7NVD4v6OK78y8dMv/GwzghrGyjszireyKaL+pHiA=; b=oSg9MRV1N5b2zYZTXDok9u
	UTEdEWUTQUAADiJVwK0LC5t7qk58wT/4JWha5g0Wsv+hInCyIUMw46H4HfcU3TzielHH6kHYMInMP
	ccwRn+YysCwp8xq2hmaWKwRcL5dRiVUV1OVXJ0W+IKtn45wXXyHWFdwh/TPCPCzoS+jZQZItRQvOk
	LPqdTUK+/Qhi9lymCmsxL7/NGSOJ8PwEWNu3d4XhfipHiRYygDq8uc+o3I/ffDFmEsdw54224+zSX
	swZWAokLErZMBvXcYN71NLKtEflVApJfKZCUSvfB0//hjh44pzmRE2AqXQSFsnKhvA+HbYE8/DV49
	d3EINtMAqZBw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibzf-0004NA-M2; Tue, 29 Dec 2026 13:32:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvU-0004mB-RG
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:05 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvO-0002q9-Iv
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=5KC7NVD4v6OK78y8dMv/GwzghrGyjszireyKaL+pHiA=; b=CcxL4JbOPLg9ipe
 azLhz3MZP1d/oAoxA7mX+ZZg3mYcqd0Cby2F42aMPjd9XlIyjU157Uo+feG1uEEYzjEcjXUlc9kmS
 jS5flb5QKP0VSx3hcZMg59PAnkq46It+nsltRlGjDrA/ntGQzyQodgrR21+oMq1ss8W9nwlr05pYI
 WM=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 33/56] helper-to-tcg: TcgGenPass,
 introduce Value to TcgV map
Date: Tue, 29 Dec 2026 19:32:48 +0100
Message-ID: <20261229183312.27880-34-anjo@rev.ng>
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

Adds a `TempAllocationData` structure which will be the primary struct
holding information about mappings between `Value`s and `TcgV`s.

Any identified return value is also stored along with flags for easier
use by other passes.  All functions which populate `TempAllocationData`
will be declared in this header.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 .../src/TcgGenPass/ValueMapping.hpp           | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp

diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp b/subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp
new file mode 100644
index 0000000000..efcd6ac864
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp
@@ -0,0 +1,80 @@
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
+#include "TcgType.hpp"
+
+#include <llvm/ADT/SmallSet.h>
+#include <llvm/ADT/StringRef.h>
+#include <llvm/IR/BasicBlock.h>
+#include <llvm/IR/Instructions.h>
+#include <llvm/Support/Error.h>
+
+//
+// Value Mapping
+//
+// Data structures and functions needed for mapping various LLVM `Value`s to
+// `TcgV`s.
+//
+
+namespace llvm {
+class Function;
+}
+
+// Flags reprensting common special cases for function return values, used when
+// emitted TCG to produce better output.
+// clang-format off
+enum TempAllocationFlags {
+    SkipReturnMov     = 1 << 0,
+    ReturnsImmediate  = 1 << 1,
+    ReturnsValue      = 1 << 2,
+
+    HasReturn = (ReturnsImmediate | ReturnsValue),
+};
+// clang-format on
+
+// Main data structure responsible for holding mappings between LLVM `Value`s
+// and `TcgV`s for a function being translated.
+struct TempAllocationData {
+    // Mapping of LLVM Values to the corresponding TcgV
+    llvm::DenseMap<const llvm::Value *, TcgV> Map;
+
+    // Whether or not the final mov in an instruction can safely
+    // be ignored or not.
+    uint8_t flags = 0;
+    TcgV ReturnValue;
+
+    bool hasReturnValue() const { return flags & HasReturn; }
+
+    TcgV map(const llvm::Value *V, const TcgV &T) {
+        return Map.try_emplace(V, T).first->second;
+    }
+};
+
+// Helper to deal with idiosyncrasies of operands().
+inline const llvm::iterator_range<llvm::User::const_op_iterator>
+getOperands(const llvm::Instruction *const I) {
+    switch (I->getOpcode()) {
+    case Instruction::GetElementPtr:
+        return llvm::cast<llvm::GetElementPtrInst>(I)->operands();
+    case Instruction::Call:
+        return llvm::cast<llvm::CallInst>(I)->args();
+    default:
+        return I->operands();
+    }
+}
-- 
2.52.0


