Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B06D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=c2FTuRbX;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=FATZRhhW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=7/mMCk/3Pdg0kz4W43g5IWZ6WducfZRQvvI4EftXLcU=; b=c2FTuRbX1tuzgVUZ6HYZfm
	8xmS+icEW3cXqNr/X/iQDY1C8h6PcwoqKL7LZYDzPP2v2XBpggxMQAI8Vnh7NgaElaKTZS7wRB7vJ
	9IGmICAA4oc88/qQwD000RQ6kdNnTy0gphtLOkfNdOZxUCE85PM3CNLPxiseQRbsDM2TtpM4wJc+t
	xqt+T7kgSrQmlKquWB0MjuUZw8fIgcj9eR4MHu+LDTSfMALXEro/YMWD1iYpqAFcEpkkgrBdWg/lU
	zc0zL3IRuoVDBR/9fk9Cf7Wg+wjSrEfYKwGe7UDaw2Wvxyu8DEzj7udkWBJowkpeAhsDzDDdnjDEA
	9fkBoad2EwEA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiby9-0002r6-7R; Tue, 29 Dec 2026 13:30:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvd-0004sn-Ol
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:15 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvT-0003KT-Sh
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=7/mMCk/3Pdg0kz4W43g5IWZ6WducfZRQvvI4EftXLcU=; b=FATZRhhWeDUSrvd
 8uavRJiv32HK0Tv5Hp6Ntxa6kdflZ2nxcbFziozL8WNH4fovFganBMwgJubFGjqd92OHu3vfYZU1d
 LkFniqHxWi3lauQhD6x5SvSVenfTLF0GbPzAwaJ9pMNpwoNkOdw8tNCQKqgk/3RhJgXae/8bQUjPh
 hs=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 37/56] helper-to-tcg: TcgGenPass,
 propagate constant expressions
Date: Tue, 29 Dec 2026 19:32:52 +0100
Message-ID: <20261229183312.27880-38-anjo@rev.ng>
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

In a forward pass over the instructions, fold and propagate constant
expressions to `TcgV`s with a string representing the expression.

This needs to be performed before register allocation where `TcgV`
registers are assigned to `Value`s to get the best register reuse.
Register allocation is also performed in a backwards pass over the
instructions, so these two passes cannot be nicely combined.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 subprojects/helper-to-tcg/meson.build         |   1 +
 .../src/TcgGenPass/MapConstantExpressions.cpp | 352 ++++++++++++++++++
 .../src/TcgGenPass/TcgGenPass.cpp             |   8 +
 .../src/TcgGenPass/ValueMapping.hpp           |  14 +
 4 files changed, 375 insertions(+)
 create mode 100644 subprojects/helper-to-tcg/src/TcgGenPass/MapConstantExpressions.cpp

diff --git a/subprojects/helper-to-tcg/meson.build b/subprojects/helper-to-tcg/meson.build
index c208cccb88..da5fab9d80 100644
--- a/subprojects/helper-to-tcg/meson.build
+++ b/subprojects/helper-to-tcg/meson.build
@@ -53,6 +53,7 @@ sources = [
     'src/TcgGenPass/TcgEmit.cpp',
     'src/TcgGenPass/LinearizeBlocks.cpp',
     'src/TcgGenPass/MapArguments.cpp',
+    'src/TcgGenPass/MapConstantExpressions.cpp',
 ]
 
 clang = bindir / 'clang'
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/MapConstantExpressions.cpp b/subprojects/helper-to-tcg/src/TcgGenPass/MapConstantExpressions.cpp
new file mode 100644
index 0000000000..4b430a926b
--- /dev/null
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/MapConstantExpressions.cpp
@@ -0,0 +1,352 @@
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
+#include "ValueMapping.hpp"
+
+#include "Error.hpp"
+#include "MapDebugInfoAnalysis.hpp"
+#include "MapTcgGlobalAnalysis.hpp"
+#include "PseudoInst.hpp"
+#include "TcgEmit.hpp"
+#include "TcgType.hpp"
+
+#include <llvm/IR/BasicBlock.h>
+#include <llvm/IR/Constants.h>
+#include <llvm/IR/DerivedTypes.h>
+#include <llvm/IR/Function.h>
+#include <llvm/IR/Instructions.h>
+#include <llvm/IR/Module.h>
+
+using namespace llvm;
+
+//
+// Functions for mapping an LLVM Value to a TcgV
+//
+
+// Prints a C representation of a ConstantInt
+static void printConstantInt(raw_ostream &OS, const ConstantInt *C) {
+    SmallString<20> ResultStr;
+    auto *Int = cast<ConstantInt>(C);
+    const APInt Value = Int->getUniqueInteger();
+    const unsigned BitWidth = Int->getBitWidth();
+    if (BitWidth == 1) {
+        // Emit i1 as bool.
+        OS << ((Value.getBoolValue()) ? "true" : "false");
+    } else if (BitWidth == 8 or BitWidth == 16) {
+        // Emit i8 and i16 as unsigned constants to avoid accidental sign
+        // extensions due to C integer promotion rules.
+        Value.toString(ResultStr, 10, false);
+        OS << ResultStr;
+    } else if (BitWidth == 64 and !Int->isNegative() and Int->uge(0xefff)) {
+        // Emit non-negative i64 (minimum value is a heuristic) as hex-formatted
+        // integers, these often occur in vector expressions and are easier to
+        // read.
+        Value.toString(ResultStr, 16, false, true);
+        OS << ResultStr;
+    } else {
+        // Emit i32 and i64 as signed integers.
+        const char *SuffixStr = "";
+        if (Value.ugt(UINT32_MAX) or C->getBitWidth() == 64) {
+            SuffixStr = (Int->isZero() or Int->isNegative()) ? "ll" : "ull";
+        }
+        bool IsMax =
+            (Int->isNegative()) ? Value.isMaxSignedValue() : Value.isMaxValue();
+        bool IsMin = Int->isNegative() and Value.isMinSignedValue();
+        unsigned Bitwidth = Value.getBitWidth();
+        if (IsMax) {
+            OS << "INT" << Bitwidth << "_MAX";
+        } else if (IsMin) {
+            OS << "INT" << Bitwidth << "_MIN";
+        } else {
+            Value.toString(ResultStr, 10, Value.isNegative(), true);
+            OS << ResultStr << SuffixStr;
+        }
+    }
+}
+
+static Expected<TcgV> mapIntegerConstant(StringBuilder &SB,
+                                         TempAllocationData &TAD,
+                                         const ConstantInt *V) {
+    auto Size = ValueSize::fromLlvmType(cast<IntegerType>(V->getType()));
+    if (!Size) {
+        return Size.takeError();
+    }
+    auto Tcg = TcgV::makeTemp(*Size, IrImmediate);
+    StringStream SS(SB);
+    // Negative literals are of type `int`, cast to zero-extend narrow ones.
+    const int BitWidth = Tcg.llvmBitWidth();
+    if ((BitWidth == 8 or BitWidth == 16) and V->isNegative()) {
+        SS << "(uint" << BitWidth << "_t) ";
+    }
+    printConstantInt(SS, V);
+    Tcg.Name = SS.ref();
+    return TAD.map(V, Tcg);
+}
+
+static Expected<TcgV> mapVectorConstant(StringBuilder &SB,
+                                        TempAllocationData &TAD, const Value *V,
+                                        VectorType *VecTy) {
+    auto *Const = dyn_cast<Constant>(V);
+    if (!Const) {
+        return mkError("Non-constant vector");
+    }
+
+    auto Size = VectorSize::fromLlvmType(VecTy);
+    if (!Size) {
+        return Size.takeError();
+    }
+    auto Tcg = TcgV::makeVector(*Size);
+
+    // At this point, splatted vectors should have been converted to calls to
+    // @VecSplat, to more closely match TCG and benefit from future variable
+    // assignments.
+    assert(!Const->getSplatValue());
+
+    // Map constant elements of vector where elements differ
+    //   <32 x i32> <i32 1, i32 2, ..., i32 16>
+    StringStream SS(SB);
+    SS << "{";
+    for (unsigned I = 0; I < Size->ElementCount; ++I) {
+        ConstantInt *C = cast<ConstantInt>(Const->getAggregateElement(I));
+        printConstantInt(SS, C);
+        if (I + 1 < Size->ElementCount) {
+            SS << ", ";
+        }
+    }
+    SS << "}";
+    Tcg.Name = SS.ref();
+    Tcg.Flags |= ConstantExpression;
+
+    return TAD.map(V, Tcg);
+}
+
+// Given a LLVM value, assigns a TcgV by type (integer, pointer, vector).  If
+// the given value has already been mapped to a TcgV, return it.
+static Expected<TcgV> mapConstant(StringBuilder &SB, TempAllocationData &TAD,
+                                  const Value *V) {
+    // Return previously mapped value
+    auto It = TAD.Map.find(V);
+    if (It != TAD.Map.end()) {
+        return It->second;
+    }
+
+    Type *Ty = V->getType();
+    if (auto *ConstInt = dyn_cast<ConstantInt>(V)) {
+        return mapIntegerConstant(SB, TAD, ConstInt);
+    } else if (isa<VectorType>(Ty)) {
+        return mapVectorConstant(SB, TAD, V, cast<VectorType>(Ty));
+    }
+
+    return mkError("Unable to map value ", V);
+}
+
+// Iterate forward over the linearized blocks `Blocks` and propagate/construct
+// constant expressions of instructions known at translation time.
+Error propagateConstantExpressions(const LinearBlocks &Blocks,
+                                   const AnnotationMapTy &AnnotationMap,
+                                   const DebugInfoMapTy &DebugInfo,
+                                   const TcgGlobalMapTy &TcgGlobals,
+                                   TempAllocationData &TAD, CEmitter &CE) {
+    SmallVector<Value *, 16> Worklist;
+    for (BasicBlock *BB : Blocks) {
+        for (Instruction &I : *BB) {
+            // `switch` needs some special attention, with LLVM 22 case values
+            // are no longer stored as operands, so the operand mapping below
+            // fails.
+            if (auto *Switch = dyn_cast<SwitchInst>(&I)) {
+                for (auto &Case : Switch->cases()) {
+                    Expected<TcgV> T =
+                        mapConstant(CE.strings(), TAD, Case.getCaseValue());
+                    // Try and map all operands irregardless of earlier
+                    // failures.
+                    (void)T;
+                }
+                continue;
+            }
+
+            // Skip all instructions for which all operands have not been
+            // mapped, at this point we're only mapping constant expressions, so
+            // this is equivalent to all operands being constant expressions.
+            bool SkipInstruction = false;
+            SmallVector<TcgV, 4> Ops;
+            for (Value *V : getOperands(&I)) {
+                // Try and map `V` as a constant, or return previously mapped
+                // value. At this point any previously mapped value must be an
+                // argument to the function.
+                Expected<TcgV> T = mapConstant(CE.strings(), TAD, V);
+                if (!T or T->Kind == IrValue or T->Kind == IrPtr) {
+                    // Do not break out here, we still need to map all operands,
+                    // consider
+                    //
+                    //   call @func(i32 %nonconst, i32 0).
+                    SkipInstruction = true;
+                    continue;
+                }
+                Ops.push_back(*T);
+            }
+            if (SkipInstruction) {
+                continue;
+            }
+
+            switch (I.getOpcode()) {
+            case Instruction::SExt:
+            case Instruction::ZExt: {
+                auto *IntTy = dyn_cast<IntegerType>(I.getType());
+                if (!IntTy) {
+                    continue;
+                }
+                auto Size = ValueSize::fromLlvmType(IntTy);
+                if (!Size) {
+                    return Size.takeError();
+                }
+                Signedness S =
+                    (I.getOpcode() == Instruction::SExt) ? Signed : Unsigned;
+                TAD.Map[&I] = CE.extend(S, Ops[0], *Size);
+            } break;
+            case Instruction::Trunc: {
+                auto Trunc = cast<TruncInst>(&I);
+                auto *IntTy = dyn_cast<IntegerType>(Trunc->getDestTy());
+                if (!IntTy) {
+                    continue;
+                }
+                auto Size = ValueSize::fromLlvmType(IntTy);
+                if (!Size) {
+                    return Size.takeError();
+                }
+                TAD.Map[&I] = CE.trunc(Ops[0], *Size);
+            } break;
+            case Instruction::Add:
+            case Instruction::And:
+            case Instruction::AShr:
+            case Instruction::LShr:
+            case Instruction::Mul:
+            case Instruction::UDiv:
+            case Instruction::SDiv:
+            case Instruction::Or:
+            case Instruction::Shl:
+            case Instruction::Sub:
+            case Instruction::Xor: {
+                auto Bin = cast<BinaryOperator>(&I);
+                if (!isa<IntegerType>(Bin->getType())) {
+                    continue;
+                }
+                assert(Ops[0].Kind == Ops[1].Kind);
+                TAD.Map[&I] = CE.binop(Bin->getOpcode(), Ops[0], Ops[1]);
+            } break;
+            case Instruction::ICmp: {
+                auto *ICmp = cast<ICmpInst>(&I);
+                assert(Ops[0].Kind == Ops[1].Kind);
+                TAD.Map[&I] = CE.compare(ICmp->getPredicate(), Ops[0], Ops[1]);
+            } break;
+            case Instruction::Call: {
+                auto *Call = cast<CallInst>(&I);
+
+                // Rule out calls which are marked as returning integer
+                // immediates first, then handle specific pseudo instructions.
+
+                Type *RetTy = Call->getType();
+
+                if (auto IntTy = dyn_cast<IntegerType>(RetTy)) {
+                    auto It = AnnotationMap.find(Call->getCalledFunction());
+                    if (It != AnnotationMap.end() and
+                        It->second.isSet(
+                            FunctionAnnotation::ReturnsImmediate)) {
+                        auto Size = ValueSize::fromLlvmType(IntTy);
+                        if (!Size) {
+                            return Size.takeError();
+                        }
+                        auto Tcg = TcgV::makeTemp(*Size, IrImmediate);
+                        Tcg.Name = DebugInfo.getVarName(Call);
+                        Tcg.Kind = IrImmediate;
+                        TAD.Map[Call] = Tcg;
+                        continue;
+                    }
+                }
+
+                switch (PseudoInst::fromCall(Call)) {
+                case PseudoInst::IdentityMap: {
+                    TcgV Tcg = Ops[0];
+                    if (auto *IntTy = dyn_cast<IntegerType>(RetTy)) {
+                        auto Size = ValueSize::fromLlvmType(IntTy);
+                        if (!Size) {
+                            return Size.takeError();
+                        }
+                        assert(Tcg.Kind == IrImmediate);
+                        Tcg.Size.Val = *Size;
+                        TAD.Map[&I] = Tcg;
+                        continue;
+                    } else if (auto *VecTy = dyn_cast<VectorType>(RetTy)) {
+                        auto Size = VectorSize::fromLlvmType(VecTy);
+                        if (!Size) {
+                            return Size.takeError();
+                        }
+                        Tcg.Kind = IrPtrToVector;
+                        Tcg.Size.Vec = *Size;
+                    } else {
+                        abort();
+                    }
+                    Tcg.Flags |= ConstantExpression;
+                    TAD.Map[&I] = Tcg;
+                } break;
+                case PseudoInst::PtrAdd: {
+                    TAD.Map[&I] = CE.ptrAdd(Ops[0], Ops[1]);
+                } break;
+                case PseudoInst::Movcond: {
+                    auto LlvmPred = static_cast<ICmpInst::Predicate>(
+                        cast<ConstantInt>(Call->getOperand(0))->getZExtValue());
+                    const TcgV Cond = CE.compare(LlvmPred, Ops[1], Ops[2]);
+                    TAD.Map[&I] = CE.ternary(Cond, Ops[3], Ops[4]);
+                } break;
+                case PseudoInst::AccessGlobalArray: {
+                    const uint64_t TypeIndex =
+                        cast<ConstantInt>(Call->getArgOperand(0))
+                            ->getZExtValue();
+                    const uint64_t Offset =
+                        cast<ConstantInt>(Call->getArgOperand(1))
+                            ->getZExtValue();
+                    assert(TypeIndex < TcgGlobals.size());
+                    auto It = TcgGlobals[TypeIndex].find(Offset);
+                    assert(It != TcgGlobals[TypeIndex].end());
+                    if (Ops[2].Kind != IrImmediate) {
+                        return mkError(
+                            "Global array access with non-immediate index");
+                    }
+                    TAD.Map[&I] = CE.globalArrayAccess(It->second, Ops[2]);
+                } break;
+                case PseudoInst::AccessGlobalValue: {
+                    const uint64_t TypeIndex =
+                        cast<ConstantInt>(Call->getArgOperand(0))
+                            ->getZExtValue();
+                    const uint64_t Offset =
+                        cast<ConstantInt>(Call->getArgOperand(1))
+                            ->getZExtValue();
+                    assert(TypeIndex < TcgGlobals.size());
+                    auto It = TcgGlobals[TypeIndex].find(Offset);
+                    assert(It != TcgGlobals[TypeIndex].end());
+                    TAD.Map[&I] = CE.globalAccess(It->second);
+                } break;
+                default:
+                    continue;
+                }
+            } break;
+            default:
+                continue;
+            }
+        }
+    }
+    return Error::success();
+}
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp b/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
index 5e397ce860..4ab71b8213 100644
--- a/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/TcgGenPass.cpp
@@ -170,6 +170,14 @@ static Expected<TranslatedFunction> translateFunction(
         if (auto Err = mapArguments(*F, Annotations, DebugInfo, TAD); Err) {
             return Err;
         }
+
+        // Make a forward pass over the IR, and propagate constant expressions
+        // forward, assigning them to values in `TempAllocationData`.
+        if (auto Err = propagateConstantExpressions(
+                Blocks, Annotations, DebugInfo, TcgGlobals, TAD, CE);
+            Err) {
+            return Err;
+        }
     }
 
     SmallVector<TcgV, 4> CArgs;
diff --git a/subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp b/subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp
index 25cf70f857..a2f5e91d8d 100644
--- a/subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp
+++ b/subprojects/helper-to-tcg/src/TcgGenPass/ValueMapping.hpp
@@ -17,8 +17,11 @@
 
 #pragma once
 
+#include "LinearizeBlocks.hpp"
 #include "MapAnnotationAnalysis.hpp"
 #include "MapDebugInfoAnalysis.hpp"
+#include "MapTcgGlobalAnalysis.hpp"
+#include "TcgEmit.hpp"
 #include "TcgType.hpp"
 
 #include <llvm/ADT/SmallSet.h>
@@ -88,3 +91,14 @@ llvm::Error mapArguments(const llvm::Function &F,
                          const AnnotationMapTy &AnnotationMap,
                          const DebugInfoMapTy &DebugInfo,
                          TempAllocationData &TAD);
+
+// Pass over linearized `Blocks`, mapping immediates and constant expressions to
+// `TcgV`.  Builds composite constant expressions as well, such as a ternary
+// operator on immediate arguments.
+//
+// Defined in MapConstantExpressions.cpp
+llvm::Error propagateConstantExpressions(const LinearBlocks &Blocks,
+                                         const AnnotationMapTy &AnnotationMap,
+                                         const DebugInfoMapTy &DebugInfo,
+                                         const TcgGlobalMapTy &TcgGlobals,
+                                         TempAllocationData &TAD, CEmitter &CE);
-- 
2.52.0


