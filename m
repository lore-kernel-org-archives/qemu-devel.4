Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02AF1606A68B
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 16:13:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FJMKrqkb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjfFv-0000n0-Vn; Fri, 01 Jan 2027 11:13:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFh-0000ke-C3
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:13 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFe-0006Ps-A6
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798819989;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ltmeozjiACjE6BZF1rEoujfqW7zRa4nZf8g9cx/lJDI=;
 b=FJMKrqkbT8aT/X6BPVM/dF69Ou7vJg3CeYqw+oYcQ+XiC3BqsKugfcAnUfn3nlSprbhEPU
 Jl2qyyihfPuLkV8jAt7dMA8SB04k012fpBopy9+Mf6nag9nqWFCcY5Yx4XAzF5wVIyWqdK
 ZH9Ma+cGFvFNrE/6WtSEGqrcyOg6aCg=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-662-xgEOW_PuP5SLzOIy0uGj0w-1; Fri,
 1 Jan 2027 16:13:05 +0000
X-MC-Unique: xgEOW_PuP5SLzOIy0uGj0w-1
X-Mimecast-MFC-AGG-ID: xgEOW_PuP5SLzOIy0uGj0w_1798819984
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 99C3B1956095; Fri,  1 Jan 2027 16:13:04 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 71C45300517F; Fri,  1 Jan 2027 16:13:03 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org
Subject: [PATCH 4/5] tcg: add ternlog_vec operation
Date: Fri,  1 Jan 2027 17:12:53 +0100
Message-ID: <20270101161254.2300884-5-pbonzini@redhat.com>
In-Reply-To: <20270101161254.2300884-1-pbonzini@redhat.com>
References: <20270101161254.2300884-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.133.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_SBL_CSS=3.335, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add an optional ternlog_vec opcode that computes an arbitrary
three-input Boolean function, with the same immediate encoding
as tcg_gen_ternlog_vec() and x86 VPTERNLOGQ.

Hosts such as x86 with AVX512VL can then implement the whole function
with a single instruction, instead of up to four logical operations.
Emit the new opcode only when the function needs more than one logical
operation, otherwise specific opcodes are at least as efficient and
keep the operation more visible to the optimizer.

No host enables the opcode yet.

Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 docs/devel/tcg-ops.rst           |   6 ++
 include/tcg/tcg-opc.h            |   1 +
 tcg/aarch64/tcg-target-has.h     |   1 +
 tcg/loongarch64/tcg-target-has.h |   1 +
 tcg/ppc64/tcg-target-has.h       |   1 +
 tcg/riscv64/tcg-target-has.h     |   1 +
 tcg/s390x/tcg-target-has.h       |   1 +
 tcg/tcg-has.h                    |   1 +
 tcg/tcg-internal.h               |   2 +
 tcg/x86_64/tcg-target-has.h      |   1 +
 tcg/tcg-op-vec.c                 |  14 +++++
 tcg/tcg-ternlog.c                | 101 +++++++++++++++++++------------
 tcg/tcg.c                        |   2 +
 13 files changed, 95 insertions(+), 38 deletions(-)

diff --git a/docs/devel/tcg-ops.rst b/docs/devel/tcg-ops.rst
index 7ee419f9599..cfa3e342ad1 100644
--- a/docs/devel/tcg-ops.rst
+++ b/docs/devel/tcg-ops.rst
@@ -922,6 +922,12 @@ specifies the length of the element (if applicable) in log2 8-bit units.
 
      - | Bitwise select, *v0* = (*v2* & *v1*) | (*v3* & ~\ *v1*), across the entire vector.
 
+   * - ternlog_vec *v0*, *v1*, *v2*, *v3*, *imm*
+
+     - | Bitwise three-input function, across the entire vector.  Bit
+         (*A* << 2 | *B* << 1 | *C*) of *imm* is the result for bits *A*,
+         *B*, *C* of *v1*, *v2*, *v3*.  Only emitted if the host supports it.
+
    * - cmpsel_vec *v0*, *c1*, *c2*, *v3*, *v4*, *cond*
 
      - | Select elements based on comparison results:
diff --git a/include/tcg/tcg-opc.h b/include/tcg/tcg-opc.h
index 884345afe56..b3a981cb357 100644
--- a/include/tcg/tcg-opc.h
+++ b/include/tcg/tcg-opc.h
@@ -184,6 +184,7 @@ DEF(rotrv_vec, 1, 2, 0, TCG_OPF_VECTOR)
 DEF(cmp_vec, 1, 2, 1, TCG_OPF_VECTOR)
 
 DEF(bitsel_vec, 1, 3, 0, TCG_OPF_VECTOR)
+DEF(ternlog_vec, 1, 3, 1, TCG_OPF_VECTOR)
 DEF(cmpsel_vec, 1, 4, 1, TCG_OPF_VECTOR)
 
 DEF(last_generic, 0, 0, 0, TCG_OPF_NOT_PRESENT)
diff --git a/tcg/aarch64/tcg-target-has.h b/tcg/aarch64/tcg-target-has.h
index b0868e5827f..b4ecedc5fc6 100644
--- a/tcg/aarch64/tcg-target-has.h
+++ b/tcg/aarch64/tcg-target-has.h
@@ -50,6 +50,7 @@
 #define TCG_TARGET_HAS_sat_vec          1
 #define TCG_TARGET_HAS_minmax_vec       1
 #define TCG_TARGET_HAS_bitsel_vec       1
+#define TCG_TARGET_HAS_ternlog_vec      0
 #define TCG_TARGET_HAS_cmpsel_vec       0
 #define TCG_TARGET_HAS_tst_vec          1
 
diff --git a/tcg/loongarch64/tcg-target-has.h b/tcg/loongarch64/tcg-target-has.h
index 53b7ca40571..c9475b0da59 100644
--- a/tcg/loongarch64/tcg-target-has.h
+++ b/tcg/loongarch64/tcg-target-has.h
@@ -38,6 +38,7 @@
 #define TCG_TARGET_HAS_sat_vec          1
 #define TCG_TARGET_HAS_minmax_vec       1
 #define TCG_TARGET_HAS_bitsel_vec       1
+#define TCG_TARGET_HAS_ternlog_vec      0
 #define TCG_TARGET_HAS_cmpsel_vec       0
 #define TCG_TARGET_HAS_tst_vec          0
 
diff --git a/tcg/ppc64/tcg-target-has.h b/tcg/ppc64/tcg-target-has.h
index d11d82f1844..8c0d15d2cb5 100644
--- a/tcg/ppc64/tcg-target-has.h
+++ b/tcg/ppc64/tcg-target-has.h
@@ -50,6 +50,7 @@
 #define TCG_TARGET_HAS_sat_vec          1
 #define TCG_TARGET_HAS_minmax_vec       1
 #define TCG_TARGET_HAS_bitsel_vec       have_vsx
+#define TCG_TARGET_HAS_ternlog_vec      0
 #define TCG_TARGET_HAS_cmpsel_vec       1
 #define TCG_TARGET_HAS_tst_vec          0
 
diff --git a/tcg/riscv64/tcg-target-has.h b/tcg/riscv64/tcg-target-has.h
index 3cdeb5c3900..65edf846740 100644
--- a/tcg/riscv64/tcg-target-has.h
+++ b/tcg/riscv64/tcg-target-has.h
@@ -36,6 +36,7 @@
 #define TCG_TARGET_HAS_sat_vec          1
 #define TCG_TARGET_HAS_minmax_vec       1
 #define TCG_TARGET_HAS_bitsel_vec       0
+#define TCG_TARGET_HAS_ternlog_vec      0
 #define TCG_TARGET_HAS_cmpsel_vec       1
 
 #define TCG_TARGET_HAS_tst_vec          0
diff --git a/tcg/s390x/tcg-target-has.h b/tcg/s390x/tcg-target-has.h
index 33a3b72318e..dc58206f7a2 100644
--- a/tcg/s390x/tcg-target-has.h
+++ b/tcg/s390x/tcg-target-has.h
@@ -55,6 +55,7 @@ extern uint64_t s390_facilities[3];
 #define TCG_TARGET_HAS_sat_vec        0
 #define TCG_TARGET_HAS_minmax_vec     1
 #define TCG_TARGET_HAS_bitsel_vec     1
+#define TCG_TARGET_HAS_ternlog_vec    0
 #define TCG_TARGET_HAS_cmpsel_vec     1
 #define TCG_TARGET_HAS_tst_vec        0
 
diff --git a/tcg/tcg-has.h b/tcg/tcg-has.h
index 27771dc7f07..3942a1520dd 100644
--- a/tcg/tcg-has.h
+++ b/tcg/tcg-has.h
@@ -31,6 +31,7 @@
 #define TCG_TARGET_HAS_sat_vec          0
 #define TCG_TARGET_HAS_minmax_vec       0
 #define TCG_TARGET_HAS_bitsel_vec       0
+#define TCG_TARGET_HAS_ternlog_vec      0
 #define TCG_TARGET_HAS_cmpsel_vec       0
 #define TCG_TARGET_HAS_tst_vec          0
 #else
diff --git a/tcg/tcg-internal.h b/tcg/tcg-internal.h
index da1b9c9bab3..75b12d6e64a 100644
--- a/tcg/tcg-internal.h
+++ b/tcg/tcg-internal.h
@@ -99,6 +99,8 @@ QEMU_RET_NONNULL TCGOp *tcg_gen_op6(TCGOpcode, TCGType, TCGArg, TCGArg,
 void vec_gen_2(TCGOpcode, TCGType, unsigned, TCGArg, TCGArg);
 void vec_gen_3(TCGOpcode, TCGType, unsigned, TCGArg, TCGArg, TCGArg);
 void vec_gen_4(TCGOpcode, TCGType, unsigned, TCGArg, TCGArg, TCGArg, TCGArg);
+void vec_gen_5(TCGOpcode, TCGType, unsigned, TCGArg, TCGArg, TCGArg, TCGArg,
+               TCGArg);
 void vec_gen_6(TCGOpcode opc, TCGType type, unsigned vece, TCGArg r,
                TCGArg a, TCGArg b, TCGArg c, TCGArg d, TCGArg e);
 
diff --git a/tcg/x86_64/tcg-target-has.h b/tcg/x86_64/tcg-target-has.h
index f1d3d256eeb..7be210b6e97 100644
--- a/tcg/x86_64/tcg-target-has.h
+++ b/tcg/x86_64/tcg-target-has.h
@@ -56,6 +56,7 @@
 #define TCG_TARGET_HAS_sat_vec          1
 #define TCG_TARGET_HAS_minmax_vec       1
 #define TCG_TARGET_HAS_bitsel_vec       have_avx512vl
+#define TCG_TARGET_HAS_ternlog_vec      0
 #define TCG_TARGET_HAS_cmpsel_vec       1
 #define TCG_TARGET_HAS_tst_vec          have_avx512bw
 
diff --git a/tcg/tcg-op-vec.c b/tcg/tcg-op-vec.c
index 67e837174b2..d267e1a4ac7 100644
--- a/tcg/tcg-op-vec.c
+++ b/tcg/tcg-op-vec.c
@@ -78,6 +78,7 @@ bool tcg_can_emit_vecop_list(const TCGOpcode *list,
         case INDEX_op_ld_vec:
         case INDEX_op_st_vec:
         case INDEX_op_bitsel_vec:
+        case INDEX_op_ternlog_vec:
             /* These opcodes are mandatory and should not be listed.  */
             g_assert_not_reached();
         case INDEX_op_not_vec:
@@ -172,6 +173,19 @@ void vec_gen_4(TCGOpcode opc, TCGType type, unsigned vece,
     op->args[3] = c;
 }
 
+void vec_gen_5(TCGOpcode opc, TCGType type, unsigned vece, TCGArg r,
+               TCGArg a, TCGArg b, TCGArg c, TCGArg d)
+{
+    TCGOp *op = tcg_emit_op(opc, 5);
+    TCGOP_TYPE(op) = type;
+    TCGOP_VECE(op) = vece;
+    op->args[0] = r;
+    op->args[1] = a;
+    op->args[2] = b;
+    op->args[3] = c;
+    op->args[4] = d;
+}
+
 void vec_gen_6(TCGOpcode opc, TCGType type, unsigned vece, TCGArg r,
                TCGArg a, TCGArg b, TCGArg c, TCGArg d, TCGArg e)
 {
diff --git a/tcg/tcg-ternlog.c b/tcg/tcg-ternlog.c
index 75ed8fad6c6..704331e7909 100644
--- a/tcg/tcg-ternlog.c
+++ b/tcg/tcg-ternlog.c
@@ -13,6 +13,8 @@
 #include "tcg/tcg-temp-internal.h"
 #include "tcg/tcg-op-common.h"
 #include "tcg/tcg-op-gvec-common.h"
+#include "tcg-internal.h"
+#include "tcg-has.h"
 
 /*
  * Every function of three inputs is represented as an operation on two
@@ -26,6 +28,10 @@ typedef struct TernlogNode {
     uint8_t flags;
 } TernlogNode;
 
+enum {
+    F_CHEAP = 1,           /* leaf, or all children are leaves */
+};
+
 enum {
     /* intermediate nodes */
     OP_AND, OP_OR, OP_XOR, OP_ANDC, OP_ORC,
@@ -36,24 +42,24 @@ enum {
 };
 
 static const TernlogNode ternlog_nodes[256] = {
-    { 0xF0, 0xF0, OP_XOR, 0 }, /* 0x00 */
+    { 0xF0, 0xF0, OP_XOR, F_CHEAP }, /* 0x00 */
     { 0xF0, 0xEE, OP_NOR, 0 }, /* 0x01 */
     { 0xAA, 0xFC, OP_ANDC, 0 }, /* 0x02 */
-    { 0xF0, 0xCC, OP_NOR, 0 }, /* 0x03 */
+    { 0xF0, 0xCC, OP_NOR, F_CHEAP }, /* 0x03 */
     { 0xCC, 0xFA, OP_ANDC, 0 }, /* 0x04 */
-    { 0xF0, 0xAA, OP_NOR, 0 }, /* 0x05 */
+    { 0xF0, 0xAA, OP_NOR, F_CHEAP }, /* 0x05 */
     { 0x66, 0xF0, OP_ANDC, 0 }, /* 0x06 */
     { 0xF0, 0x88, OP_NOR, 0 }, /* 0x07 */
     { 0x0C, 0xAA, OP_AND, 0 }, /* 0x08 */
     { 0x66, 0xF0, OP_NOR, 0 }, /* 0x09 */
-    { 0xAA, 0xF0, OP_ANDC, 0 }, /* 0x0A */
+    { 0xAA, 0xF0, OP_ANDC, F_CHEAP }, /* 0x0A */
     { 0xBB, 0xF0, OP_ANDC, 0 }, /* 0x0B */
-    { 0xCC, 0xF0, OP_ANDC, 0 }, /* 0x0C */
+    { 0xCC, 0xF0, OP_ANDC, F_CHEAP }, /* 0x0C */
     { 0xDD, 0xF0, OP_ANDC, 0 }, /* 0x0D */
     { 0xEE, 0xF0, OP_ANDC, 0 }, /* 0x0E */
-    { 0xF0, 0xF0, OP_NAND, 0 }, /* 0x0F */
+    { 0xF0, 0xF0, OP_NAND, F_CHEAP }, /* 0x0F */
     { 0xF0, 0xEE, OP_ANDC, 0 }, /* 0x10 */
-    { 0xCC, 0xAA, OP_NOR, 0 }, /* 0x11 */
+    { 0xCC, 0xAA, OP_NOR, F_CHEAP }, /* 0x11 */
     { 0x5A, 0xCC, OP_ANDC, 0 }, /* 0x12 */
     { 0xA0, 0xCC, OP_NOR, 0 }, /* 0x13 */
     { 0x3C, 0xAA, OP_ANDC, 0 }, /* 0x14 */
@@ -70,7 +76,7 @@ static const TernlogNode ternlog_nodes[256] = {
     { 0xF0, 0xEE, OP_NAND, 0 }, /* 0x1F */
     { 0x30, 0xAA, OP_AND, 0 }, /* 0x20 */
     { 0x5A, 0xCC, OP_NOR, 0 }, /* 0x21 */
-    { 0xAA, 0xCC, OP_ANDC, 0 }, /* 0x22 */
+    { 0xAA, 0xCC, OP_ANDC, F_CHEAP }, /* 0x22 */
     { 0xAF, 0xCC, OP_ANDC, 0 }, /* 0x23 */
     { 0x3C, 0x66, OP_AND, 0 }, /* 0x24 */
     { 0xF0, 0xD5, OP_XOR, 0 }, /* 0x25 */
@@ -84,10 +90,10 @@ static const TernlogNode ternlog_nodes[256] = {
     { 0xF0, 0xDD, OP_XOR, 0 }, /* 0x2D */
     { 0xF0, 0xDE, OP_XOR, 0 }, /* 0x2E */
     { 0x22, 0xF0, OP_ORC, 0 }, /* 0x2F */
-    { 0xF0, 0xCC, OP_ANDC, 0 }, /* 0x30 */
+    { 0xF0, 0xCC, OP_ANDC, F_CHEAP }, /* 0x30 */
     { 0xF5, 0xCC, OP_ANDC, 0 }, /* 0x31 */
     { 0xFA, 0xCC, OP_ANDC, 0 }, /* 0x32 */
-    { 0xCC, 0xCC, OP_NAND, 0 }, /* 0x33 */
+    { 0xCC, 0xCC, OP_NAND, F_CHEAP }, /* 0x33 */
     { 0xF8, 0xCC, OP_XOR, 0 }, /* 0x34 */
     { 0xF9, 0xCC, OP_XOR, 0 }, /* 0x35 */
     { 0xFA, 0xCC, OP_XOR, 0 }, /* 0x36 */
@@ -96,15 +102,15 @@ static const TernlogNode ternlog_nodes[256] = {
     { 0xF5, 0xCC, OP_XOR, 0 }, /* 0x39 */
     { 0xF6, 0xCC, OP_XOR, 0 }, /* 0x3A */
     { 0x0A, 0xCC, OP_ORC, 0 }, /* 0x3B */
-    { 0xF0, 0xCC, OP_XOR, 0 }, /* 0x3C */
+    { 0xF0, 0xCC, OP_XOR, F_CHEAP }, /* 0x3C */
     { 0xF0, 0xCD, OP_XOR, 0 }, /* 0x3D */
     { 0xF0, 0xCE, OP_XOR, 0 }, /* 0x3E */
-    { 0xF0, 0xCC, OP_NAND, 0 }, /* 0x3F */
+    { 0xF0, 0xCC, OP_NAND, F_CHEAP }, /* 0x3F */
     { 0xF0, 0x44, OP_AND, 0 }, /* 0x40 */
     { 0x3C, 0xAA, OP_NOR, 0 }, /* 0x41 */
     { 0x5A, 0x66, OP_AND, 0 }, /* 0x42 */
     { 0xF0, 0xB3, OP_XOR, 0 }, /* 0x43 */
-    { 0xCC, 0xAA, OP_ANDC, 0 }, /* 0x44 */
+    { 0xCC, 0xAA, OP_ANDC, F_CHEAP }, /* 0x44 */
     { 0xCF, 0xAA, OP_ANDC, 0 }, /* 0x45 */
     { 0xEC, 0xAA, OP_XOR, 0 }, /* 0x46 */
     { 0xF0, 0x48, OP_EQV, 0 }, /* 0x47 */
@@ -116,29 +122,29 @@ static const TernlogNode ternlog_nodes[256] = {
     { 0xF0, 0xBD, OP_XOR, 0 }, /* 0x4D */
     { 0xF0, 0xBE, OP_XOR, 0 }, /* 0x4E */
     { 0x44, 0xF0, OP_ORC, 0 }, /* 0x4F */
-    { 0xF0, 0xAA, OP_ANDC, 0 }, /* 0x50 */
+    { 0xF0, 0xAA, OP_ANDC, F_CHEAP }, /* 0x50 */
     { 0xF3, 0xAA, OP_ANDC, 0 }, /* 0x51 */
     { 0xF8, 0xAA, OP_XOR, 0 }, /* 0x52 */
     { 0xF9, 0xAA, OP_XOR, 0 }, /* 0x53 */
     { 0xFC, 0xAA, OP_ANDC, 0 }, /* 0x54 */
-    { 0xAA, 0xAA, OP_NAND, 0 }, /* 0x55 */
+    { 0xAA, 0xAA, OP_NAND, F_CHEAP }, /* 0x55 */
     { 0xFC, 0xAA, OP_XOR, 0 }, /* 0x56 */
     { 0xFC, 0xAA, OP_NAND, 0 }, /* 0x57 */
     { 0xF0, 0xA8, OP_XOR, 0 }, /* 0x58 */
     { 0xF3, 0xAA, OP_XOR, 0 }, /* 0x59 */
-    { 0xF0, 0xAA, OP_XOR, 0 }, /* 0x5A */
+    { 0xF0, 0xAA, OP_XOR, F_CHEAP }, /* 0x5A */
     { 0xF1, 0xAA, OP_XOR, 0 }, /* 0x5B */
     { 0xF6, 0xAA, OP_XOR, 0 }, /* 0x5C */
     { 0x0C, 0xAA, OP_ORC, 0 }, /* 0x5D */
     { 0xF0, 0xAE, OP_XOR, 0 }, /* 0x5E */
-    { 0xF0, 0xAA, OP_NAND, 0 }, /* 0x5F */
+    { 0xF0, 0xAA, OP_NAND, F_CHEAP }, /* 0x5F */
     { 0xF0, 0x66, OP_AND, 0 }, /* 0x60 */
     { 0x8F, 0xEE, OP_XOR, 0 }, /* 0x61 */
     { 0xFA, 0x66, OP_AND, 0 }, /* 0x62 */
     { 0xCC, 0xAF, OP_XOR, 0 }, /* 0x63 */
     { 0xFC, 0x66, OP_AND, 0 }, /* 0x64 */
     { 0xCF, 0xAA, OP_XOR, 0 }, /* 0x65 */
-    { 0xCC, 0xAA, OP_XOR, 0 }, /* 0x66 */
+    { 0xCC, 0xAA, OP_XOR, F_CHEAP }, /* 0x66 */
     { 0xCD, 0xAA, OP_XOR, 0 }, /* 0x67 */
     { 0x78, 0xEE, OP_AND, 0 }, /* 0x68 */
     { 0x3C, 0xAA, OP_EQV, 0 }, /* 0x69 */
@@ -155,7 +161,7 @@ static const TernlogNode ternlog_nodes[256] = {
     { 0xFC, 0x88, OP_XOR, 0 }, /* 0x74 */
     { 0x30, 0xAA, OP_ORC, 0 }, /* 0x75 */
     { 0x30, 0x66, OP_OR, 0 }, /* 0x76 */
-    { 0xCC, 0xAA, OP_NAND, 0 }, /* 0x77 */
+    { 0xCC, 0xAA, OP_NAND, F_CHEAP }, /* 0x77 */
     { 0xF0, 0x88, OP_XOR, 0 }, /* 0x78 */
     { 0x78, 0xEE, OP_ORC, 0 }, /* 0x79 */
     { 0xF0, 0x8A, OP_XOR, 0 }, /* 0x7A */
@@ -172,7 +178,7 @@ static const TernlogNode ternlog_nodes[256] = {
     { 0xF0, 0x75, OP_XOR, 0 }, /* 0x85 */
     { 0xE0, 0x66, OP_XOR, 0 }, /* 0x86 */
     { 0xF0, 0x88, OP_EQV, 0 }, /* 0x87 */
-    { 0xCC, 0xAA, OP_AND, 0 }, /* 0x88 */
+    { 0xCC, 0xAA, OP_AND, F_CHEAP }, /* 0x88 */
     { 0xBA, 0xCC, OP_EQV, 0 }, /* 0x89 */
     { 0xCF, 0xAA, OP_AND, 0 }, /* 0x8A */
     { 0xF0, 0x7B, OP_XOR, 0 }, /* 0x8B */
@@ -189,29 +195,29 @@ static const TernlogNode ternlog_nodes[256] = {
     { 0xF0, 0x66, OP_XOR, 0 }, /* 0x96 */
     { 0xF0, 0x67, OP_XOR, 0 }, /* 0x97 */
     { 0xFA, 0x66, OP_ANDC, 0 }, /* 0x98 */
-    { 0xCC, 0xAA, OP_EQV, 0 }, /* 0x99 */
+    { 0xCC, 0xAA, OP_EQV, F_CHEAP }, /* 0x99 */
     { 0x30, 0xAA, OP_XOR, 0 }, /* 0x9A */
     { 0xA8, 0xCC, OP_EQV, 0 }, /* 0x9B */
     { 0x50, 0xCC, OP_XOR, 0 }, /* 0x9C */
     { 0xC8, 0xAA, OP_EQV, 0 }, /* 0x9D */
     { 0xF8, 0x66, OP_XOR, 0 }, /* 0x9E */
     { 0x66, 0xF0, OP_NAND, 0 }, /* 0x9F */
-    { 0xF0, 0xAA, OP_AND, 0 }, /* 0xA0 */
+    { 0xF0, 0xAA, OP_AND, F_CHEAP }, /* 0xA0 */
     { 0xF0, 0x51, OP_XOR, 0 }, /* 0xA1 */
     { 0xF3, 0xAA, OP_AND, 0 }, /* 0xA2 */
     { 0xF6, 0xAA, OP_EQV, 0 }, /* 0xA3 */
     { 0xF0, 0x54, OP_XOR, 0 }, /* 0xA4 */
-    { 0xF0, 0xAA, OP_EQV, 0 }, /* 0xA5 */
+    { 0xF0, 0xAA, OP_EQV, F_CHEAP }, /* 0xA5 */
     { 0x0C, 0xAA, OP_XOR, 0 }, /* 0xA6 */
     { 0xF0, 0xA8, OP_EQV, 0 }, /* 0xA7 */
     { 0xFC, 0xAA, OP_AND, 0 }, /* 0xA8 */
     { 0xFC, 0xAA, OP_EQV, 0 }, /* 0xA9 */
-    { 0, 0, OP_C, 0 }, /* 0xAA */
+    { 0, 0, OP_C, F_CHEAP }, /* 0xAA */
     { 0xAA, 0xFC, OP_ORC, 0 }, /* 0xAB */
     { 0x60, 0xCC, OP_XOR, 0 }, /* 0xAC */
     { 0xF8, 0xAA, OP_EQV, 0 }, /* 0xAD */
     { 0x0C, 0xAA, OP_OR, 0 }, /* 0xAE */
-    { 0xAA, 0xF0, OP_ORC, 0 }, /* 0xAF */
+    { 0xAA, 0xF0, OP_ORC, F_CHEAP }, /* 0xAF */
     { 0xF0, 0xBB, OP_AND, 0 }, /* 0xB0 */
     { 0xF0, 0xBE, OP_EQV, 0 }, /* 0xB1 */
     { 0xF0, 0x42, OP_XOR, 0 }, /* 0xB2 */
@@ -223,15 +229,15 @@ static const TernlogNode ternlog_nodes[256] = {
     { 0xF0, 0x48, OP_XOR, 0 }, /* 0xB8 */
     { 0xA0, 0x66, OP_ORC, 0 }, /* 0xB9 */
     { 0x30, 0xAA, OP_OR, 0 }, /* 0xBA */
-    { 0xAA, 0xCC, OP_ORC, 0 }, /* 0xBB */
+    { 0xAA, 0xCC, OP_ORC, F_CHEAP }, /* 0xBB */
     { 0x3C, 0xA0, OP_OR, 0 }, /* 0xBC */
     { 0x3C, 0x5A, OP_ORC, 0 }, /* 0xBD */
     { 0x3C, 0xAA, OP_OR, 0 }, /* 0xBE */
     { 0xAA, 0xC0, OP_ORC, 0 }, /* 0xBF */
-    { 0xF0, 0xCC, OP_AND, 0 }, /* 0xC0 */
+    { 0xF0, 0xCC, OP_AND, F_CHEAP }, /* 0xC0 */
     { 0xF0, 0x31, OP_XOR, 0 }, /* 0xC1 */
     { 0xF0, 0x32, OP_XOR, 0 }, /* 0xC2 */
-    { 0xF0, 0xCC, OP_EQV, 0 }, /* 0xC3 */
+    { 0xF0, 0xCC, OP_EQV, F_CHEAP }, /* 0xC3 */
     { 0xF5, 0xCC, OP_AND, 0 }, /* 0xC4 */
     { 0xF6, 0xCC, OP_EQV, 0 }, /* 0xC5 */
     { 0xCC, 0x0A, OP_XOR, 0 }, /* 0xC6 */
@@ -240,10 +246,10 @@ static const TernlogNode ternlog_nodes[256] = {
     { 0xFA, 0xCC, OP_EQV, 0 }, /* 0xC9 */
     { 0x60, 0xAA, OP_XOR, 0 }, /* 0xCA */
     { 0xF8, 0xCC, OP_EQV, 0 }, /* 0xCB */
-    { 0, 0, OP_B, 0 }, /* 0xCC */
+    { 0, 0, OP_B, F_CHEAP }, /* 0xCC */
     { 0xCC, 0xFA, OP_ORC, 0 }, /* 0xCD */
     { 0xCC, 0x0A, OP_OR, 0 }, /* 0xCE */
-    { 0xCC, 0xF0, OP_ORC, 0 }, /* 0xCF */
+    { 0xCC, 0xF0, OP_ORC, F_CHEAP }, /* 0xCF */
     { 0xF0, 0xDD, OP_AND, 0 }, /* 0xD0 */
     { 0xF0, 0xDE, OP_EQV, 0 }, /* 0xD1 */
     { 0xF0, 0x22, OP_XOR, 0 }, /* 0xD2 */
@@ -257,7 +263,7 @@ static const TernlogNode ternlog_nodes[256] = {
     { 0xC0, 0x5A, OP_OR, 0 }, /* 0xDA */
     { 0x5A, 0x3C, OP_ORC, 0 }, /* 0xDB */
     { 0x50, 0xCC, OP_OR, 0 }, /* 0xDC */
-    { 0xCC, 0xAA, OP_ORC, 0 }, /* 0xDD */
+    { 0xCC, 0xAA, OP_ORC, F_CHEAP }, /* 0xDD */
     { 0x5A, 0xCC, OP_OR, 0 }, /* 0xDE */
     { 0xCC, 0xA0, OP_ORC, 0 }, /* 0xDF */
     { 0xF0, 0xEE, OP_AND, 0 }, /* 0xE0 */
@@ -274,24 +280,24 @@ static const TernlogNode ternlog_nodes[256] = {
     { 0xAA, 0x3C, OP_ORC, 0 }, /* 0xEB */
     { 0xA0, 0xCC, OP_OR, 0 }, /* 0xEC */
     { 0xCC, 0x5A, OP_ORC, 0 }, /* 0xED */
-    { 0xCC, 0xAA, OP_OR, 0 }, /* 0xEE */
+    { 0xCC, 0xAA, OP_OR, F_CHEAP }, /* 0xEE */
     { 0xCF, 0xAA, OP_OR, 0 }, /* 0xEF */
-    { 0, 0, OP_A, 0 }, /* 0xF0 */
+    { 0, 0, OP_A, F_CHEAP }, /* 0xF0 */
     { 0xF0, 0xEE, OP_ORC, 0 }, /* 0xF1 */
     { 0xF0, 0x22, OP_OR, 0 }, /* 0xF2 */
-    { 0xF0, 0xCC, OP_ORC, 0 }, /* 0xF3 */
+    { 0xF0, 0xCC, OP_ORC, F_CHEAP }, /* 0xF3 */
     { 0xF0, 0x44, OP_OR, 0 }, /* 0xF4 */
-    { 0xF0, 0xAA, OP_ORC, 0 }, /* 0xF5 */
+    { 0xF0, 0xAA, OP_ORC, F_CHEAP }, /* 0xF5 */
     { 0xF0, 0x66, OP_OR, 0 }, /* 0xF6 */
     { 0xF0, 0x88, OP_ORC, 0 }, /* 0xF7 */
     { 0xF0, 0x88, OP_OR, 0 }, /* 0xF8 */
     { 0xF0, 0x66, OP_ORC, 0 }, /* 0xF9 */
-    { 0xF0, 0xAA, OP_OR, 0 }, /* 0xFA */
+    { 0xF0, 0xAA, OP_OR, F_CHEAP }, /* 0xFA */
     { 0xF3, 0xAA, OP_OR, 0 }, /* 0xFB */
-    { 0xF0, 0xCC, OP_OR, 0 }, /* 0xFC */
+    { 0xF0, 0xCC, OP_OR, F_CHEAP }, /* 0xFC */
     { 0xF0, 0xDD, OP_OR, 0 }, /* 0xFD */
     { 0xF0, 0xEE, OP_OR, 0 }, /* 0xFE */
-    { 0xF0, 0xF0, OP_EQV, 0 }, /* 0xFF */
+    { 0xF0, 0xF0, OP_EQV, F_CHEAP }, /* 0xFF */
 };
 
 typedef struct TernlogCtx_i64 {
@@ -484,6 +490,25 @@ void tcg_gen_ternlog_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b,
         return;
     }
 
+    /*
+     * F_CHEAP means a single operation suffices, which is never worse than a
+     * native ternlog instruction.
+     */
+    if (TCG_TARGET_HAS_ternlog_vec && !(ternlog_nodes[imm].flags & F_CHEAP)) {
+        TCGTemp *dt = tcgv_vec_temp(d);
+        TCGTemp *at = tcgv_vec_temp(a);
+        TCGTemp *bt = tcgv_vec_temp(b);
+        TCGTemp *ct = tcgv_vec_temp(c);
+        TCGType type = dt->base_type;
+
+        tcg_debug_assert(at->base_type >= type);
+        tcg_debug_assert(bt->base_type >= type);
+        tcg_debug_assert(ct->base_type >= type);
+        vec_gen_5(INDEX_op_ternlog_vec, type, MO_8, temp_arg(dt),
+                  temp_arg(at), temp_arg(bt), temp_arg(ct), imm);
+        return;
+    }
+
     r = ternlog_eval_vec(&ctx, imm, d, &n_temps);
     /* R is not D if the function is one of A, B, C.  */
     tcg_gen_mov_vec(d, r);
diff --git a/tcg/tcg.c b/tcg/tcg.c
index d19c3fb8573..f647e2e1778 100644
--- a/tcg/tcg.c
+++ b/tcg/tcg.c
@@ -2476,6 +2476,8 @@ bool tcg_op_supported(TCGOpcode op, TCGType type, unsigned flags)
         return has_type && TCG_TARGET_HAS_minmax_vec;
     case INDEX_op_bitsel_vec:
         return has_type && TCG_TARGET_HAS_bitsel_vec;
+    case INDEX_op_ternlog_vec:
+        return has_type && TCG_TARGET_HAS_ternlog_vec;
     case INDEX_op_cmpsel_vec:
         return has_type && TCG_TARGET_HAS_cmpsel_vec;
 
-- 
2.98.0



