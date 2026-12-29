Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE96D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=NuU9xWY/;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=t+xfBw46
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=eH8EBgnr5pNk3l6zhj6b8Th/FtbCvO/DzgXWzyZZvik=; b=NuU9xWY/rssdW2VKftWlGM
	xmbaVBSSImSqGLhuIDrdkw1C9n1JCLjh1lLYVgCaKKbnuJ1LhTBjCnUXOxJS/GgDUmRrU1jonFXOr
	4OyJQTSddTtKUsEcSwMWT2GYNRw6MKRepDjPfemPzQ7/uHA1nJpO/VtDjb81BJyaWEWTJeqVEUpym
	tTqF6B2A5TxRltA/LisABmmaLXg8aseKoZEVMwedvFqImfS7tc3hPmvAg7LsgYpQDQuQkrzArE9Ct
	jXHhfz3x9kZBobf2+RVQ62eXS6UaZWR50Md2XxVesD9HswGHG3gktkkgu3fXdq69vjhglbwvFw98Z
	3BNdEnPff+Pw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibyY-0003F3-JB; Tue, 29 Dec 2026 13:31:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvD-0004fw-HS
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:55 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibv5-00016h-QW
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=eH8EBgnr5pNk3l6zhj6b8Th/FtbCvO/DzgXWzyZZvik=; b=t+xfBw468ckxe79
 FeUVv/XaA2a+e5erTg1NMmuBRVf9mE146xciaQ8GAOvYetcu6hyro+YTkZRMkOfltlwAWzo8BFhjC
 h855OmlYBH2C6ddNUWn88EXCX+ocvcCHsed0a3ZlhxDrBWCb7kgQMnikPtpHLe3thGKUXDFmYPa7T
 5E=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 21/56] helper-to-tcg: Introduce TcgV structure
Date: Tue, 29 Dec 2026 19:32:36 +0100
Message-ID: <20261229183312.27880-22-anjo@rev.ng>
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

Adds a structure representing everything a LLVM value might map to in
TCG, this includes:

  * TCGv_i* (IrValue);
  * TCGv_ptr (IrPtr);
  * TCGLabel (IrLabel);
  * 123123ull (IrImmediate);
  * TCGv_ptr + offset (IrPtrToVector).

Every `TcgV` value is assigned an increasing identifier, a kind
(list above), a size, and optionally a name along with some extra
flags.  Two values are considered equal if their identifiers are equal.
For instance, this can mean one identifier might describe different LLVM
sizes at different points in a function, which is very useful when mapping
semantics from LLVM IR to TCG.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 subprojects/helper-to-tcg/include/TcgType.hpp | 301 ++++++++++++++++++
 1 file changed, 301 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/include/TcgType.hpp

diff --git a/subprojects/helper-to-tcg/include/TcgType.hpp b/subprojects/helper-to-tcg/include/TcgType.hpp
new file mode 100644
index 0000000000..3a5d58e61e
--- /dev/null
+++ b/subprojects/helper-to-tcg/include/TcgType.hpp
@@ -0,0 +1,301 @@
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
+#include "Error.hpp"
+#include "LlvmCompat.hpp"
+
+#include <llvm/ADT/ArrayRef.h>
+#include <llvm/ADT/StringRef.h>
+#include <llvm/IR/DerivedTypes.h>
+#include <llvm/Support/raw_ostream.h>
+
+#include <assert.h>
+#include <stdint.h>
+#include <utility> // std::pair
+
+// Data representing allowed vector and value sizes.
+
+// Sizes corresponding to a TCGv_i* register.
+enum AllowedTcgSize : uint8_t {
+    T32 = 32,
+    T64 = 64,
+    T128 = 128,
+};
+
+// Sizes corresponding of allowed LLVM values, operations smaller than
+// `AllowedTcgSize` act on these sizes.
+enum AllowedLlvmSize : uint8_t {
+    I1 = 1,
+    I8 = 8,
+    I16 = 16,
+    I32 = 32,
+    I64 = 64,
+};
+
+// Despite limiting sizes to an enum, when assigned from runtime values they may
+// still differ.
+inline bool verifyLlvmSize(AllowedLlvmSize S) {
+    switch (S) {
+    case I1:
+    case I8:
+    case I16:
+    case I32:
+    case I64:
+        return true;
+    default:
+        return false;
+    };
+}
+
+// Size of an integer value, combining a TCG and LLVM size.
+struct ValueSize {
+    AllowedTcgSize TcgBitWidth;
+    AllowedLlvmSize LlvmBitWidth;
+
+    static llvm::Expected<ValueSize> fromBitWidth(size_t BitWidth) {
+        ValueSize Ret;
+        if (BitWidth <= 32) {
+            Ret.TcgBitWidth = T32;
+        } else if (BitWidth <= 64) {
+            Ret.TcgBitWidth = T64;
+        } else {
+            Ret.TcgBitWidth = T128;
+        }
+        Ret.LlvmBitWidth = (AllowedLlvmSize)BitWidth;
+        // There's no runtime sanity checks that an enum is not just any integer
+        // value, so verify manually.
+        if (verifyLlvmSize(Ret.LlvmBitWidth)) {
+            return Ret;
+        } else {
+            return mkError("Invalid bit width");
+        }
+    }
+
+    static llvm::Expected<ValueSize> fromLlvmType(const llvm::IntegerType *Ty) {
+        return fromBitWidth(Ty->getBitWidth());
+    }
+};
+
+struct VectorSize {
+    uint8_t ElementCount;
+    AllowedLlvmSize ElementBitWidth;
+
+    size_t bytes() const { return (ElementCount * ElementBitWidth) / 8; }
+
+    static llvm::Expected<VectorSize> fromLlvmType(llvm::VectorType *Ty) {
+        auto *IntTy = llvm::dyn_cast<llvm::IntegerType>(Ty->getElementType());
+        if (!IntTy) {
+            return mkError(
+                "Vectors of non-integer element type not supported!\n");
+        }
+        VectorSize Ret{
+            (uint8_t)compat::getVectorElementCount(Ty),
+            (AllowedLlvmSize)IntTy->getBitWidth(),
+        };
+        // There's no runtime sanity checks that an enum is not just any integer
+        // value, so verify manually.
+        if (verifyLlvmSize(Ret.ElementBitWidth)) {
+            return Ret;
+        } else {
+            return mkError("Invalid bit width");
+        }
+    }
+};
+
+union TcgSize {
+    VectorSize Vec;
+    ValueSize Val;
+};
+
+// clang-format off
+enum TcgKind : uint8_t {
+    IrInvalid     = 0,
+    IrValue       = 1 << 0, // TCG register value (TCGv_i*)
+    IrImmediate   = 1 << 1, // Immediate argument to TCG operation ([u]int*_t)
+    IrPtr         = 1 << 2, // TCG host pointer (TCGv_ptr)
+    IrPtrToVector = 1 << 3, // Target "gvec" vector (intptr_t)
+    IrLabel       = 1 << 4, // TCG label (TCGv_label)
+};
+// clang-format on
+
+// clang-format off
+enum TcgFlag : uint8_t {
+    // This `TcgV` represents an inline C expression in `Name` that can be
+    // printed upon each use without needing to be defined.  Extends
+    // `IrImmediate`-style semantics to the other kinds.
+    ConstantExpression = 1 << 0,
+    // This `TcgV` is mapped to an argument in the function being translated,
+    // take extra care not to clobber.
+    MappedToArgument   = 1 << 1,
+};
+// clang-format on
+
+// Describes a single value to be output in TCG, discriminated by `TcgKind`.
+//
+// This data is designed to be copied around and each value is identified via a
+// unique `Id`, as a result the "same" `TcgV` can take on e.g. different sizes
+// at different points in function, which allows one TCG variable to represent
+// multiple smaller "logical" LLVM sizes.
+//
+// TODO:
+//
+//  * Vectors `IrPtrToVector` are currently split in two, they have a `TcgV`
+//    which represents a pointer to the base of the vector, along with an offset
+//    in `VectorOffset`.  This is very ad-hoc and not too nice to work with.
+//
+//  * `TcgV`s are designed to be copied around and therefore need to remain
+//    small.  On LLVM 18 for Hexagon roughly ~1.5% out of the 23k `TcgV`s use
+//    `VectorOffset`.  Storing it out-of-line makes sense and removes 16-bytes
+//    in size.  `Name` on the other hand is used for ~60% of `TcgV` half of
+//    those uses are to represent an integer literal.
+//
+struct TcgV {
+    uint16_t Id = 0;
+    TcgKind Kind = IrInvalid;
+    TcgSize Size;
+    uint8_t Flags = 0;
+    // When `Kind == PtrToVector`, an inline offset expression is kept in
+    // `VectorOffset`.
+    llvm::StringRef VectorOffset;
+    // `Name` holds A C expression that can be printed when refrerring to this
+    // value, can be a variable name copied from debug info, an integer literal,
+    // a ternary expression, etc.
+    llvm::StringRef Name;
+
+    // Static id used to identify `TcgV`s
+    inline static uint16_t IdCounter = 0;
+    static void resetId() { IdCounter = 0; }
+    static uint16_t getId() { return IdCounter++; }
+
+    // Helper functions for accessing size fields.
+    ValueSize intSize() const {
+        assert(Kind == IrImmediate or Kind == IrValue);
+        return Size.Val;
+    }
+
+    VectorSize vecSize() const {
+        assert(Kind == IrPtrToVector);
+        return Size.Vec;
+    }
+
+    bool isSet(TcgFlag F) const { return (Flags & F) != 0; }
+
+    // `IrImmediate` and `ConstantExpression`s can be emitted as is, everything
+    // else needs to be defined first these are "temporaries".
+    bool isTemp() const {
+        return Kind != IrImmediate and !isSet(ConstantExpression);
+    }
+
+    // Return as `int` to reduce casts when printing and to ease comparisons.
+    int tcgBitWidth() const { return intSize().TcgBitWidth; }
+    int llvmBitWidth() const { return intSize().LlvmBitWidth; }
+
+    static TcgV makeVector(VectorSize Size) {
+        return TcgV({}, {.Vec = Size}, IrPtrToVector);
+    }
+
+    static TcgV makeImmediate(llvm::StringRef Name, ValueSize Size) {
+        return TcgV(Name, {.Val = Size}, IrImmediate);
+    }
+
+    static TcgV makeTemp(ValueSize Size, TcgKind Kind) {
+        return TcgV({}, {.Val = Size}, Kind);
+    }
+
+    static TcgV makeConstantExpression(llvm::StringRef Expression,
+                                       ValueSize Size, TcgKind Kind) {
+        TcgV Tcg(Expression, {.Val = Size}, Kind);
+        Tcg.Flags |= ConstantExpression;
+        return Tcg;
+    }
+
+    static TcgV makeLabel() { return TcgV({}, {.Val = {T32, I32}}, IrLabel); }
+
+    TcgV() = default;
+
+    TcgV(llvm::StringRef Name, TcgSize Size, TcgKind Kind)
+        : Id(getId()), Kind(Kind), Size(Size), Name(Name) {}
+
+    // Equality between two values it determined only by the assigned id,
+    // consider a 16- to 8-bit truncation:
+    //
+    //   %1 = trunc i8, i16 %0,
+    //
+    // which after identity mapping becomes
+    //
+    //   %1 = call i8 @IdentityMap.i16.i8(i16 %0).
+    //
+    // Identity mapping will copy the `TcgV` assigned to `%0` to `%1`, but `%1`
+    // will retain its `LlvmSize` needed to emit correctly sized operations down
+    // the line.  Despite differing in `LlvmSize` both `%0` and `%1` will be
+    // emitted as the same TCG value with type `TCGv_i32`.
+    bool operator==(const TcgV &Other) const { return Other.Id == Id; }
+    bool operator!=(const TcgV &Other) const { return !operator==(Other); }
+
+    // Print out struct fields, useful for debugging.
+    void dump(llvm::raw_ostream &Out) const {
+        Out << "TcgV " << Id;
+        if (!Name.empty()) {
+            Out << " (" << Name << ")";
+        }
+        Out << ":\n";
+        Out << "  Kind: ";
+        switch (Kind) {
+        case IrInvalid:
+            Out << "IrInvalid\n";
+            break;
+        case IrValue:
+            Out << "IrValue\n";
+            break;
+        case IrImmediate:
+            Out << "IrImmediate\n";
+            break;
+        case IrPtr:
+            Out << "IrPtr\n";
+            break;
+        case IrPtrToVector:
+            Out << "IrPtrToVector\n";
+            break;
+        case IrLabel:
+            Out << "IrLabel\n";
+            break;
+        }
+        if (Kind == IrPtrToVector) {
+            Out << "  VectorElementCount: " << (int)Size.Vec.ElementCount
+                << "\n";
+            Out << "  VectorElementBitWidth: " << (int)Size.Vec.ElementBitWidth
+                << "\n";
+        } else {
+            Out << "  TcgSize: " << (int)Size.Val.TcgBitWidth << "\n";
+            Out << "  LlvmSize: " << (int)Size.Val.LlvmBitWidth << "\n";
+        }
+        Out << "  Flags: " << llvm::format_hex(Flags, 4) << "\n";
+    }
+};
+
+// Helper function for verifying that a set of `TcgV` are of acceptable types,
+// use with flags like
+//
+//   assertKinds({{Dst, IrPtr}, {Src, IrValue | IrImmediate}))
+//
+inline void assertKinds(llvm::ArrayRef<std::pair<const TcgV, uint8_t>> Pairs) {
+    for (auto &[Tcg, Flag] : Pairs) {
+        assert(Tcg.Kind & Flag);
+    }
+}
-- 
2.52.0


