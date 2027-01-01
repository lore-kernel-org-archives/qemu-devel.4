Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66F9606A696
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 16:14:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AU3AL4MZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjfFt-0000mS-OY; Fri, 01 Jan 2027 11:13:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFf-0000kD-GE
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:12 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pbonzini@redhat.com>)
 id 1xjfFb-0005xR-Eg
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 11:13:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798819986;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ZrItJS21AWHw5RdiDksSe0PjXmbT3LrNtZ5pNwIr+hQ=;
 b=AU3AL4MZTtcrC1wOQoTr1miRM0AqfeHQTkwiJDl+D5ktpeFthYeRr2s9nmLkhXiXdq8IYm
 FQrJ7eBk84Kg95YrIrGkiqUNtsfbKrYygIm56uRQt1TcJkZrLSLtGdUo21BhzA+S0jlSVi
 UIQy8tjJQFmDliKLiap/pW+Ps1+e+x8=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-441-llqTcEXtNJ67ZxbNbcaa5w-1; Fri,
 1 Jan 2027 16:13:02 +0000
X-MC-Unique: llqTcEXtNJ67ZxbNbcaa5w-1
X-Mimecast-MFC-AGG-ID: llqTcEXtNJ67ZxbNbcaa5w_1798819981
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 6A33B19560BC; Fri,  1 Jan 2027 16:13:01 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 7D67D300517F; Fri,  1 Jan 2027 16:13:00 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: qemu-devel@nongnu.org
Cc: richard.henderson@linaro.org
Subject: [PATCH 2/5] tcg: add lowering of arbitrary ternary boolean functions
Date: Fri,  1 Jan 2027 17:12:51 +0100
Message-ID: <20270101161254.2300884-3-pbonzini@redhat.com>
In-Reply-To: <20270101161254.2300884-1-pbonzini@redhat.com>
References: <20270101161254.2300884-1-pbonzini@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
Received-SPF: pass client-ip=170.10.129.124; envelope-from=pbonzini@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -5
X-Spam_score: -0.6
X-Spam_bar: /
X-Spam_report: (-0.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

The PowerPC VSX and x86 AVX512 contain two similar instructions,
respectively XXEVAL and VPTERNLOGQ, that compute any of the
256 Boolean functions of three inputs.

Since there is no efficient way to know the underlying function other
than brute force, include a table that provides 256 DAGs for all the
functions; the same DAG visit can be used to produce TCG opcodes for
both scalar and vector cases.  The only special cases are for constant
"operations" (0x00 and 0xFF) and for the vector case bitsel.

The table was built with dynamic programming, by considering all possible
formulas breadth first until all 256 values are covered.  The search
starts from the three immediates 0xF0 (A), 0xCC (B) and 0xAA (C) [*],
and sorts all formulas according to the length of its RPN expression.
It can be verified with code like the following:

   static void verify_ternlog_nodes(void)
   {
       bool valid[256] = { [0xAA] = 1, [0xCC] = 1, [0xF0] = 1 };
       bool changed;
       int i, found = 0;

       do {
           changed = false;
           for (i = 0; i < 256; i++) {
               const TernlogNode *n = &ternlog_nodes[i];
               uint8_t l = n->left;
               uint8_t r = n->right;

               if (!valid[i] && valid[l] && valid[r]) {
                   switch (n->op) {
                       case OP_AND:  assert(i == (uint8_t)(l & r));  break;
                       case OP_OR:   assert(i == (uint8_t)(l | r));  break;
                       case OP_XOR:  assert(i == (uint8_t)(l ^ r));  break;
                       case OP_ANDC: assert(i == (uint8_t)(l & ~r)); break;
                       case OP_ORC:  assert(i == (uint8_t)(l | ~r)); break;
                       case OP_NAND: assert(i == (uint8_t)~(l & r)); break;
                       case OP_NOR:  assert(i == (uint8_t)~(l | r)); break;
                       case OP_EQV:  assert(i == (uint8_t)~(l ^ r)); break;
                       default:      continue;
                   }
                   changed = valid[i] = true;
                   found++;
               }
           }
       } while (changed);
       assert(found == 256);
   }

Since RPN expressions with binary operators only have odd length, the
step for length 2L+1 creates new DAG nodes by applying each operator
(AND/OR/ANDC/ORC/XOR/EQV) to all pairs of functions whose lengths sum to
2L.  The immediate for the new nodes is computed by applying the same
operator to the two children's immediates (e.g., A|B = 0xF0|0xCC).

For example, length 3 combines the three operands with the six operators,
yielding the following 23 functions (one of which would produce the
constant 0 and 1):

   A AND B / A AND C / B AND C
   A OR B / A OR C / B OR C
   A XOR A / A XOR B / A XOR C / B XOR C
   A ORC A / A ORC B / A ORC C / B ORC C
   B ORC A / C ORC A / C ORC B
   A ANDC B / A ANDC C / B ANDC C
   B ANDC A / C ANDC A / C ANDC B

After each length is visited, the logical negations of all newly-found
functions are added by changing a trailing AND/OR/XOR into NAND/NOR/EQV;
this adds the negated variables and the remaining nine two-operand functions:

   A NAND A / B NAND B / C NAND C
   A NAND B / A NAND C / B NAND C
   A NOR B / A NOR C / B NOR C
   A EQV B / A EQV C / B EQV C

L=5 formulas are then found by combining L=3 formulas with leaves,
and so on until L=9 (e.g. 0xE8: ((A XOR B) AND (A XOR C)) XOR A).
Note that it's always possible to place the NAND/NOR/EQV last, so the
recursion only looks at those that end with ANDC/ORC/AND/OR/XOR, and
solutions with ANDC/ORC/EQV are penalized if a same-length solution
exists with AND/OR/XOR only.

Reusing temporaries is not necessary in order to produce optimal code,
so subexpressions die right after the instruction that use them.  This
makes it possible to limit the number of TCGv that are allocated.

Expanding on the AI-used-for tag below, the idea for the algorithm was
mine and so is the code for visiting the DAG (other than inspiration
from the existing implementation of XXEVAL), while the table was emitted
by a Python program produced by an LLM.

AI-used-for: code (computing the table, bitsel optimization)
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 include/tcg/tcg-op-common.h      |  11 +
 include/tcg/tcg-op-gvec-common.h |   8 +
 tcg/tcg-ternlog.c                | 521 +++++++++++++++++++++++++++++++
 tcg/meson.build                  |   1 +
 4 files changed, 541 insertions(+)
 create mode 100644 tcg/tcg-ternlog.c

diff --git a/include/tcg/tcg-op-common.h b/include/tcg/tcg-op-common.h
index f80a895685d..64564ba7b7d 100644
--- a/include/tcg/tcg-op-common.h
+++ b/include/tcg/tcg-op-common.h
@@ -162,6 +162,14 @@ void tcg_gen_revbit32_i32(TCGv_i32 ret, TCGv_i32 arg);
 
 /* 64 bit ops */
 
+/*
+ * Compute an arbitrary three-input bitwise function.  Bit (A << 2 | B << 1 | C)
+ * of @imm is the result for the inputs @a, @b, @c.  This is the same encoding
+ * as the immediate of the x86 VPTERNLOG instructions.
+ */
+QEMU_ARG_NONNULL
+void tcg_gen_ternlog_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b, TCGv_i64 c,
+                         uint8_t imm);
 QEMU_ARG_NONNULL
 void tcg_gen_addN_i64(int n, TCGv_i64 *r, TCGv_i64 *a, TCGv_i64 *b);
 QEMU_ARG_NONNULL
@@ -341,6 +349,9 @@ QEMU_ARG_NONNULL
 void tcg_gen_bitsel_vec(unsigned vece, TCGv_vec r, TCGv_vec a,
                         TCGv_vec b, TCGv_vec c);
 QEMU_ARG_NONNULL
+void tcg_gen_ternlog_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b,
+                         TCGv_vec c, uint8_t imm);
+QEMU_ARG_NONNULL
 void tcg_gen_cmpsel_vec(TCGCond cond, unsigned vece, TCGv_vec r,
                         TCGv_vec a, TCGv_vec b, TCGv_vec c, TCGv_vec d);
 
diff --git a/include/tcg/tcg-op-gvec-common.h b/include/tcg/tcg-op-gvec-common.h
index 6d3c2bae57a..a84a4cecd73 100644
--- a/include/tcg/tcg-op-gvec-common.h
+++ b/include/tcg/tcg-op-gvec-common.h
@@ -540,6 +540,14 @@ void tcg_gen_gvec_bitsel(unsigned vece, uint32_t dofs, uint32_t aofs,
                          uint32_t bofs, uint32_t cofs,
                          uint32_t oprsz, uint32_t maxsz);
 
+/*
+ * Perform an arbitrary three-input bitwise function, with the same encoding
+ * of @imm as tcg_gen_ternlog_i64.  @oprsz must be a multiple of 8.
+ */
+void tcg_gen_gvec_ternlog(uint32_t dofs, uint32_t aofs, uint32_t bofs,
+                          uint32_t cofs, uint32_t oprsz, uint32_t maxsz,
+                          uint8_t imm);
+
 /*
  * 64-bit vector operations.  Use these when the register has been allocated
  * with tcg_global_mem_new_i64, and so we cannot also address it via pointer.
diff --git a/tcg/tcg-ternlog.c b/tcg/tcg-ternlog.c
new file mode 100644
index 00000000000..75ed8fad6c6
--- /dev/null
+++ b/tcg/tcg-ternlog.c
@@ -0,0 +1,521 @@
+/*
+ * Ternary Boolean function expansion
+ *
+ * Copyright (c) 2027 Red Hat
+ *
+ * Author: Paolo Bonzini <pbonzini@redhat.com>
+ *
+ * SPDX-License-Identifier: LGPL-2.1-or-later
+ */
+
+#include "qemu/osdep.h"
+#include "tcg/tcg.h"
+#include "tcg/tcg-temp-internal.h"
+#include "tcg/tcg-op-common.h"
+#include "tcg/tcg-op-gvec-common.h"
+
+/*
+ * Every function of three inputs is represented as an operation on two
+ * other functions, down to the leaves which are the operands A/B/C.
+ * Each node is identified by the immediate that encodes its result, so
+ * an array of 256 elements packs all the DAGs for all functions.
+ */
+typedef struct TernlogNode {
+    uint8_t left, right;  /* operands, unused for OP_A, OP_B and OP_C */
+    uint8_t op;
+    uint8_t flags;
+} TernlogNode;
+
+enum {
+    /* intermediate nodes */
+    OP_AND, OP_OR, OP_XOR, OP_ANDC, OP_ORC,
+    OP_NAND, OP_NOR, OP_EQV,
+
+    /* leaves, possibly negated */
+    OP_A, OP_B, OP_C,
+};
+
+static const TernlogNode ternlog_nodes[256] = {
+    { 0xF0, 0xF0, OP_XOR, 0 }, /* 0x00 */
+    { 0xF0, 0xEE, OP_NOR, 0 }, /* 0x01 */
+    { 0xAA, 0xFC, OP_ANDC, 0 }, /* 0x02 */
+    { 0xF0, 0xCC, OP_NOR, 0 }, /* 0x03 */
+    { 0xCC, 0xFA, OP_ANDC, 0 }, /* 0x04 */
+    { 0xF0, 0xAA, OP_NOR, 0 }, /* 0x05 */
+    { 0x66, 0xF0, OP_ANDC, 0 }, /* 0x06 */
+    { 0xF0, 0x88, OP_NOR, 0 }, /* 0x07 */
+    { 0x0C, 0xAA, OP_AND, 0 }, /* 0x08 */
+    { 0x66, 0xF0, OP_NOR, 0 }, /* 0x09 */
+    { 0xAA, 0xF0, OP_ANDC, 0 }, /* 0x0A */
+    { 0xBB, 0xF0, OP_ANDC, 0 }, /* 0x0B */
+    { 0xCC, 0xF0, OP_ANDC, 0 }, /* 0x0C */
+    { 0xDD, 0xF0, OP_ANDC, 0 }, /* 0x0D */
+    { 0xEE, 0xF0, OP_ANDC, 0 }, /* 0x0E */
+    { 0xF0, 0xF0, OP_NAND, 0 }, /* 0x0F */
+    { 0xF0, 0xEE, OP_ANDC, 0 }, /* 0x10 */
+    { 0xCC, 0xAA, OP_NOR, 0 }, /* 0x11 */
+    { 0x5A, 0xCC, OP_ANDC, 0 }, /* 0x12 */
+    { 0xA0, 0xCC, OP_NOR, 0 }, /* 0x13 */
+    { 0x3C, 0xAA, OP_ANDC, 0 }, /* 0x14 */
+    { 0xC0, 0xAA, OP_NOR, 0 }, /* 0x15 */
+    { 0xF0, 0xE6, OP_XOR, 0 }, /* 0x16 */
+    { 0xF0, 0xE7, OP_XOR, 0 }, /* 0x17 */
+    { 0x3C, 0x5A, OP_AND, 0 }, /* 0x18 */
+    { 0xD5, 0xCC, OP_XOR, 0 }, /* 0x19 */
+    { 0xF0, 0xEA, OP_XOR, 0 }, /* 0x1A */
+    { 0xF0, 0xEB, OP_XOR, 0 }, /* 0x1B */
+    { 0xF0, 0xEC, OP_XOR, 0 }, /* 0x1C */
+    { 0xF0, 0xED, OP_XOR, 0 }, /* 0x1D */
+    { 0xF0, 0xEE, OP_XOR, 0 }, /* 0x1E */
+    { 0xF0, 0xEE, OP_NAND, 0 }, /* 0x1F */
+    { 0x30, 0xAA, OP_AND, 0 }, /* 0x20 */
+    { 0x5A, 0xCC, OP_NOR, 0 }, /* 0x21 */
+    { 0xAA, 0xCC, OP_ANDC, 0 }, /* 0x22 */
+    { 0xAF, 0xCC, OP_ANDC, 0 }, /* 0x23 */
+    { 0x3C, 0x66, OP_AND, 0 }, /* 0x24 */
+    { 0xF0, 0xD5, OP_XOR, 0 }, /* 0x25 */
+    { 0xEA, 0xCC, OP_XOR, 0 }, /* 0x26 */
+    { 0xF0, 0x28, OP_EQV, 0 }, /* 0x27 */
+    { 0x3C, 0xAA, OP_AND, 0 }, /* 0x28 */
+    { 0xF0, 0xD9, OP_XOR, 0 }, /* 0x29 */
+    { 0xAA, 0xC0, OP_ANDC, 0 }, /* 0x2A */
+    { 0xF0, 0xDB, OP_XOR, 0 }, /* 0x2B */
+    { 0xE0, 0xCC, OP_XOR, 0 }, /* 0x2C */
+    { 0xF0, 0xDD, OP_XOR, 0 }, /* 0x2D */
+    { 0xF0, 0xDE, OP_XOR, 0 }, /* 0x2E */
+    { 0x22, 0xF0, OP_ORC, 0 }, /* 0x2F */
+    { 0xF0, 0xCC, OP_ANDC, 0 }, /* 0x30 */
+    { 0xF5, 0xCC, OP_ANDC, 0 }, /* 0x31 */
+    { 0xFA, 0xCC, OP_ANDC, 0 }, /* 0x32 */
+    { 0xCC, 0xCC, OP_NAND, 0 }, /* 0x33 */
+    { 0xF8, 0xCC, OP_XOR, 0 }, /* 0x34 */
+    { 0xF9, 0xCC, OP_XOR, 0 }, /* 0x35 */
+    { 0xFA, 0xCC, OP_XOR, 0 }, /* 0x36 */
+    { 0xFA, 0xCC, OP_NAND, 0 }, /* 0x37 */
+    { 0xF0, 0xC8, OP_XOR, 0 }, /* 0x38 */
+    { 0xF5, 0xCC, OP_XOR, 0 }, /* 0x39 */
+    { 0xF6, 0xCC, OP_XOR, 0 }, /* 0x3A */
+    { 0x0A, 0xCC, OP_ORC, 0 }, /* 0x3B */
+    { 0xF0, 0xCC, OP_XOR, 0 }, /* 0x3C */
+    { 0xF0, 0xCD, OP_XOR, 0 }, /* 0x3D */
+    { 0xF0, 0xCE, OP_XOR, 0 }, /* 0x3E */
+    { 0xF0, 0xCC, OP_NAND, 0 }, /* 0x3F */
+    { 0xF0, 0x44, OP_AND, 0 }, /* 0x40 */
+    { 0x3C, 0xAA, OP_NOR, 0 }, /* 0x41 */
+    { 0x5A, 0x66, OP_AND, 0 }, /* 0x42 */
+    { 0xF0, 0xB3, OP_XOR, 0 }, /* 0x43 */
+    { 0xCC, 0xAA, OP_ANDC, 0 }, /* 0x44 */
+    { 0xCF, 0xAA, OP_ANDC, 0 }, /* 0x45 */
+    { 0xEC, 0xAA, OP_XOR, 0 }, /* 0x46 */
+    { 0xF0, 0x48, OP_EQV, 0 }, /* 0x47 */
+    { 0x5A, 0xCC, OP_AND, 0 }, /* 0x48 */
+    { 0xF0, 0xB9, OP_XOR, 0 }, /* 0x49 */
+    { 0xE0, 0xAA, OP_XOR, 0 }, /* 0x4A */
+    { 0xF0, 0xBB, OP_XOR, 0 }, /* 0x4B */
+    { 0xCC, 0xA0, OP_ANDC, 0 }, /* 0x4C */
+    { 0xF0, 0xBD, OP_XOR, 0 }, /* 0x4D */
+    { 0xF0, 0xBE, OP_XOR, 0 }, /* 0x4E */
+    { 0x44, 0xF0, OP_ORC, 0 }, /* 0x4F */
+    { 0xF0, 0xAA, OP_ANDC, 0 }, /* 0x50 */
+    { 0xF3, 0xAA, OP_ANDC, 0 }, /* 0x51 */
+    { 0xF8, 0xAA, OP_XOR, 0 }, /* 0x52 */
+    { 0xF9, 0xAA, OP_XOR, 0 }, /* 0x53 */
+    { 0xFC, 0xAA, OP_ANDC, 0 }, /* 0x54 */
+    { 0xAA, 0xAA, OP_NAND, 0 }, /* 0x55 */
+    { 0xFC, 0xAA, OP_XOR, 0 }, /* 0x56 */
+    { 0xFC, 0xAA, OP_NAND, 0 }, /* 0x57 */
+    { 0xF0, 0xA8, OP_XOR, 0 }, /* 0x58 */
+    { 0xF3, 0xAA, OP_XOR, 0 }, /* 0x59 */
+    { 0xF0, 0xAA, OP_XOR, 0 }, /* 0x5A */
+    { 0xF1, 0xAA, OP_XOR, 0 }, /* 0x5B */
+    { 0xF6, 0xAA, OP_XOR, 0 }, /* 0x5C */
+    { 0x0C, 0xAA, OP_ORC, 0 }, /* 0x5D */
+    { 0xF0, 0xAE, OP_XOR, 0 }, /* 0x5E */
+    { 0xF0, 0xAA, OP_NAND, 0 }, /* 0x5F */
+    { 0xF0, 0x66, OP_AND, 0 }, /* 0x60 */
+    { 0x8F, 0xEE, OP_XOR, 0 }, /* 0x61 */
+    { 0xFA, 0x66, OP_AND, 0 }, /* 0x62 */
+    { 0xCC, 0xAF, OP_XOR, 0 }, /* 0x63 */
+    { 0xFC, 0x66, OP_AND, 0 }, /* 0x64 */
+    { 0xCF, 0xAA, OP_XOR, 0 }, /* 0x65 */
+    { 0xCC, 0xAA, OP_XOR, 0 }, /* 0x66 */
+    { 0xCD, 0xAA, OP_XOR, 0 }, /* 0x67 */
+    { 0x78, 0xEE, OP_AND, 0 }, /* 0x68 */
+    { 0x3C, 0xAA, OP_EQV, 0 }, /* 0x69 */
+    { 0xC0, 0xAA, OP_XOR, 0 }, /* 0x6A */
+    { 0xF0, 0x64, OP_EQV, 0 }, /* 0x6B */
+    { 0xA0, 0xCC, OP_XOR, 0 }, /* 0x6C */
+    { 0xF0, 0x62, OP_EQV, 0 }, /* 0x6D */
+    { 0xA2, 0xCC, OP_XOR, 0 }, /* 0x6E */
+    { 0x66, 0xF0, OP_ORC, 0 }, /* 0x6F */
+    { 0xF0, 0x88, OP_ANDC, 0 }, /* 0x70 */
+    { 0xF0, 0x7E, OP_EQV, 0 }, /* 0x71 */
+    { 0xBE, 0xCC, OP_XOR, 0 }, /* 0x72 */
+    { 0x50, 0xCC, OP_ORC, 0 }, /* 0x73 */
+    { 0xFC, 0x88, OP_XOR, 0 }, /* 0x74 */
+    { 0x30, 0xAA, OP_ORC, 0 }, /* 0x75 */
+    { 0x30, 0x66, OP_OR, 0 }, /* 0x76 */
+    { 0xCC, 0xAA, OP_NAND, 0 }, /* 0x77 */
+    { 0xF0, 0x88, OP_XOR, 0 }, /* 0x78 */
+    { 0x78, 0xEE, OP_ORC, 0 }, /* 0x79 */
+    { 0xF0, 0x8A, OP_XOR, 0 }, /* 0x7A */
+    { 0x5A, 0xCC, OP_ORC, 0 }, /* 0x7B */
+    { 0xF0, 0x8C, OP_XOR, 0 }, /* 0x7C */
+    { 0x3C, 0xAA, OP_ORC, 0 }, /* 0x7D */
+    { 0x3C, 0x5A, OP_OR, 0 }, /* 0x7E */
+    { 0xF0, 0x88, OP_NAND, 0 }, /* 0x7F */
+    { 0xF0, 0x88, OP_AND, 0 }, /* 0x80 */
+    { 0x3C, 0x5A, OP_NOR, 0 }, /* 0x81 */
+    { 0xAA, 0x3C, OP_ANDC, 0 }, /* 0x82 */
+    { 0xF0, 0x73, OP_XOR, 0 }, /* 0x83 */
+    { 0xCC, 0x5A, OP_ANDC, 0 }, /* 0x84 */
+    { 0xF0, 0x75, OP_XOR, 0 }, /* 0x85 */
+    { 0xE0, 0x66, OP_XOR, 0 }, /* 0x86 */
+    { 0xF0, 0x88, OP_EQV, 0 }, /* 0x87 */
+    { 0xCC, 0xAA, OP_AND, 0 }, /* 0x88 */
+    { 0xBA, 0xCC, OP_EQV, 0 }, /* 0x89 */
+    { 0xCF, 0xAA, OP_AND, 0 }, /* 0x8A */
+    { 0xF0, 0x7B, OP_XOR, 0 }, /* 0x8B */
+    { 0xCC, 0xAF, OP_AND, 0 }, /* 0x8C */
+    { 0xF0, 0x7D, OP_XOR, 0 }, /* 0x8D */
+    { 0xF0, 0x7E, OP_XOR, 0 }, /* 0x8E */
+    { 0x88, 0xF0, OP_ORC, 0 }, /* 0x8F */
+    { 0xF0, 0x66, OP_ANDC, 0 }, /* 0x90 */
+    { 0xF3, 0x66, OP_ANDC, 0 }, /* 0x91 */
+    { 0xF0, 0x62, OP_XOR, 0 }, /* 0x92 */
+    { 0xA0, 0xCC, OP_EQV, 0 }, /* 0x93 */
+    { 0xF0, 0x64, OP_XOR, 0 }, /* 0x94 */
+    { 0xC0, 0xAA, OP_EQV, 0 }, /* 0x95 */
+    { 0xF0, 0x66, OP_XOR, 0 }, /* 0x96 */
+    { 0xF0, 0x67, OP_XOR, 0 }, /* 0x97 */
+    { 0xFA, 0x66, OP_ANDC, 0 }, /* 0x98 */
+    { 0xCC, 0xAA, OP_EQV, 0 }, /* 0x99 */
+    { 0x30, 0xAA, OP_XOR, 0 }, /* 0x9A */
+    { 0xA8, 0xCC, OP_EQV, 0 }, /* 0x9B */
+    { 0x50, 0xCC, OP_XOR, 0 }, /* 0x9C */
+    { 0xC8, 0xAA, OP_EQV, 0 }, /* 0x9D */
+    { 0xF8, 0x66, OP_XOR, 0 }, /* 0x9E */
+    { 0x66, 0xF0, OP_NAND, 0 }, /* 0x9F */
+    { 0xF0, 0xAA, OP_AND, 0 }, /* 0xA0 */
+    { 0xF0, 0x51, OP_XOR, 0 }, /* 0xA1 */
+    { 0xF3, 0xAA, OP_AND, 0 }, /* 0xA2 */
+    { 0xF6, 0xAA, OP_EQV, 0 }, /* 0xA3 */
+    { 0xF0, 0x54, OP_XOR, 0 }, /* 0xA4 */
+    { 0xF0, 0xAA, OP_EQV, 0 }, /* 0xA5 */
+    { 0x0C, 0xAA, OP_XOR, 0 }, /* 0xA6 */
+    { 0xF0, 0xA8, OP_EQV, 0 }, /* 0xA7 */
+    { 0xFC, 0xAA, OP_AND, 0 }, /* 0xA8 */
+    { 0xFC, 0xAA, OP_EQV, 0 }, /* 0xA9 */
+    { 0, 0, OP_C, 0 }, /* 0xAA */
+    { 0xAA, 0xFC, OP_ORC, 0 }, /* 0xAB */
+    { 0x60, 0xCC, OP_XOR, 0 }, /* 0xAC */
+    { 0xF8, 0xAA, OP_EQV, 0 }, /* 0xAD */
+    { 0x0C, 0xAA, OP_OR, 0 }, /* 0xAE */
+    { 0xAA, 0xF0, OP_ORC, 0 }, /* 0xAF */
+    { 0xF0, 0xBB, OP_AND, 0 }, /* 0xB0 */
+    { 0xF0, 0xBE, OP_EQV, 0 }, /* 0xB1 */
+    { 0xF0, 0x42, OP_XOR, 0 }, /* 0xB2 */
+    { 0xA0, 0xCC, OP_ORC, 0 }, /* 0xB3 */
+    { 0xF0, 0x44, OP_XOR, 0 }, /* 0xB4 */
+    { 0xE0, 0xAA, OP_EQV, 0 }, /* 0xB5 */
+    { 0xF0, 0x46, OP_XOR, 0 }, /* 0xB6 */
+    { 0x5A, 0xCC, OP_NAND, 0 }, /* 0xB7 */
+    { 0xF0, 0x48, OP_XOR, 0 }, /* 0xB8 */
+    { 0xA0, 0x66, OP_ORC, 0 }, /* 0xB9 */
+    { 0x30, 0xAA, OP_OR, 0 }, /* 0xBA */
+    { 0xAA, 0xCC, OP_ORC, 0 }, /* 0xBB */
+    { 0x3C, 0xA0, OP_OR, 0 }, /* 0xBC */
+    { 0x3C, 0x5A, OP_ORC, 0 }, /* 0xBD */
+    { 0x3C, 0xAA, OP_OR, 0 }, /* 0xBE */
+    { 0xAA, 0xC0, OP_ORC, 0 }, /* 0xBF */
+    { 0xF0, 0xCC, OP_AND, 0 }, /* 0xC0 */
+    { 0xF0, 0x31, OP_XOR, 0 }, /* 0xC1 */
+    { 0xF0, 0x32, OP_XOR, 0 }, /* 0xC2 */
+    { 0xF0, 0xCC, OP_EQV, 0 }, /* 0xC3 */
+    { 0xF5, 0xCC, OP_AND, 0 }, /* 0xC4 */
+    { 0xF6, 0xCC, OP_EQV, 0 }, /* 0xC5 */
+    { 0xCC, 0x0A, OP_XOR, 0 }, /* 0xC6 */
+    { 0xF0, 0xC8, OP_EQV, 0 }, /* 0xC7 */
+    { 0xFA, 0xCC, OP_AND, 0 }, /* 0xC8 */
+    { 0xFA, 0xCC, OP_EQV, 0 }, /* 0xC9 */
+    { 0x60, 0xAA, OP_XOR, 0 }, /* 0xCA */
+    { 0xF8, 0xCC, OP_EQV, 0 }, /* 0xCB */
+    { 0, 0, OP_B, 0 }, /* 0xCC */
+    { 0xCC, 0xFA, OP_ORC, 0 }, /* 0xCD */
+    { 0xCC, 0x0A, OP_OR, 0 }, /* 0xCE */
+    { 0xCC, 0xF0, OP_ORC, 0 }, /* 0xCF */
+    { 0xF0, 0xDD, OP_AND, 0 }, /* 0xD0 */
+    { 0xF0, 0xDE, OP_EQV, 0 }, /* 0xD1 */
+    { 0xF0, 0x22, OP_XOR, 0 }, /* 0xD2 */
+    { 0xE0, 0xCC, OP_EQV, 0 }, /* 0xD3 */
+    { 0xF0, 0x24, OP_XOR, 0 }, /* 0xD4 */
+    { 0xC0, 0xAA, OP_ORC, 0 }, /* 0xD5 */
+    { 0xF0, 0x26, OP_XOR, 0 }, /* 0xD6 */
+    { 0x3C, 0xAA, OP_NAND, 0 }, /* 0xD7 */
+    { 0xF0, 0x28, OP_XOR, 0 }, /* 0xD8 */
+    { 0xC0, 0x66, OP_ORC, 0 }, /* 0xD9 */
+    { 0xC0, 0x5A, OP_OR, 0 }, /* 0xDA */
+    { 0x5A, 0x3C, OP_ORC, 0 }, /* 0xDB */
+    { 0x50, 0xCC, OP_OR, 0 }, /* 0xDC */
+    { 0xCC, 0xAA, OP_ORC, 0 }, /* 0xDD */
+    { 0x5A, 0xCC, OP_OR, 0 }, /* 0xDE */
+    { 0xCC, 0xA0, OP_ORC, 0 }, /* 0xDF */
+    { 0xF0, 0xEE, OP_AND, 0 }, /* 0xE0 */
+    { 0xF0, 0xEE, OP_EQV, 0 }, /* 0xE1 */
+    { 0x48, 0xAA, OP_XOR, 0 }, /* 0xE2 */
+    { 0xF0, 0xEC, OP_EQV, 0 }, /* 0xE3 */
+    { 0x28, 0xCC, OP_XOR, 0 }, /* 0xE4 */
+    { 0xF0, 0xEA, OP_EQV, 0 }, /* 0xE5 */
+    { 0xC0, 0x66, OP_OR, 0 }, /* 0xE6 */
+    { 0x66, 0x3C, OP_ORC, 0 }, /* 0xE7 */
+    { 0xF0, 0x18, OP_XOR, 0 }, /* 0xE8 */
+    { 0xF0, 0xE6, OP_EQV, 0 }, /* 0xE9 */
+    { 0xC0, 0xAA, OP_OR, 0 }, /* 0xEA */
+    { 0xAA, 0x3C, OP_ORC, 0 }, /* 0xEB */
+    { 0xA0, 0xCC, OP_OR, 0 }, /* 0xEC */
+    { 0xCC, 0x5A, OP_ORC, 0 }, /* 0xED */
+    { 0xCC, 0xAA, OP_OR, 0 }, /* 0xEE */
+    { 0xCF, 0xAA, OP_OR, 0 }, /* 0xEF */
+    { 0, 0, OP_A, 0 }, /* 0xF0 */
+    { 0xF0, 0xEE, OP_ORC, 0 }, /* 0xF1 */
+    { 0xF0, 0x22, OP_OR, 0 }, /* 0xF2 */
+    { 0xF0, 0xCC, OP_ORC, 0 }, /* 0xF3 */
+    { 0xF0, 0x44, OP_OR, 0 }, /* 0xF4 */
+    { 0xF0, 0xAA, OP_ORC, 0 }, /* 0xF5 */
+    { 0xF0, 0x66, OP_OR, 0 }, /* 0xF6 */
+    { 0xF0, 0x88, OP_ORC, 0 }, /* 0xF7 */
+    { 0xF0, 0x88, OP_OR, 0 }, /* 0xF8 */
+    { 0xF0, 0x66, OP_ORC, 0 }, /* 0xF9 */
+    { 0xF0, 0xAA, OP_OR, 0 }, /* 0xFA */
+    { 0xF3, 0xAA, OP_OR, 0 }, /* 0xFB */
+    { 0xF0, 0xCC, OP_OR, 0 }, /* 0xFC */
+    { 0xF0, 0xDD, OP_OR, 0 }, /* 0xFD */
+    { 0xF0, 0xEE, OP_OR, 0 }, /* 0xFE */
+    { 0xF0, 0xF0, OP_EQV, 0 }, /* 0xFF */
+};
+
+typedef struct TernlogCtx_i64 {
+    TCGv_i64 in[3];
+    TCGv_i64 tmp[2];
+} TernlogCtx_i64;
+
+typedef void (*TernlogOpFn_i64)(TCGv_i64, TCGv_i64, TCGv_i64);
+
+static const TernlogOpFn_i64 ternlog_ops_i64[] = {
+    [OP_AND] = tcg_gen_and_i64,
+    [OP_OR] = tcg_gen_or_i64,
+    [OP_XOR] = tcg_gen_xor_i64,
+    [OP_ANDC] = tcg_gen_andc_i64,
+    [OP_ORC] = tcg_gen_orc_i64,
+    [OP_NAND] = tcg_gen_nand_i64,
+    [OP_NOR] = tcg_gen_nor_i64,
+    [OP_EQV] = tcg_gen_eqv_i64,
+};
+
+static TCGv_i64 ternlog_alloc_temp_i64(TernlogCtx_i64 *c, int *n_temps)
+{
+    int slot = (*n_temps)++;
+
+    g_assert(slot < ARRAY_SIZE(c->tmp));
+    if (!c->tmp[slot]) {
+        c->tmp[slot] = tcg_temp_new_i64();
+    }
+    return c->tmp[slot];
+}
+
+/*
+ * Return a value that holds the function IMM, trying to use DEST for
+ * temporaries if possible.  Use temporaries starting at *N_TEMPS and, on
+ * return, leave *N_TEMPS incremented if the result is in a temporary.
+ */
+static TCGv_i64 ternlog_eval_i64(TernlogCtx_i64 *c, uint8_t imm,
+                                 TCGv_i64 dest, int *n_temps)
+{
+    const TernlogNode *n = &ternlog_nodes[imm];
+    int n_temps_start = *n_temps;
+    TCGv_i64 x, y;
+
+    if (n->op >= OP_A) {
+        return c->in[n->op - OP_A];
+    }
+
+    /*
+     * After emitting our op the operands are dead, so the result register
+     * can be used as a temporary.  Use DEST for the right operand unless
+     * it is already the left operand and would be overwritten.
+     */
+    x = ternlog_eval_i64(c, n->left, NULL, n_temps);
+    y = ternlog_eval_i64(c, n->right, x == dest ? NULL : dest, n_temps);
+    *n_temps = n_temps_start;
+
+    if (!dest) {
+        dest = ternlog_alloc_temp_i64(c, n_temps);
+    }
+    if (x == y && n->op == OP_NAND) {
+        /* Negated variable */
+        tcg_gen_not_i64(dest, x);
+    } else {
+        ternlog_ops_i64[n->op](dest, x, y);
+    }
+    return dest;
+}
+
+void tcg_gen_ternlog_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b, TCGv_i64 c,
+                         uint8_t imm)
+{
+    TernlogCtx_i64 ctx = { .in = { a, b, c } };
+    int n_temps = 0;
+    TCGv_i64 r;
+
+    if (imm == 0x00 || imm == 0xff) {
+        tcg_gen_movi_i64(d, imm ? -1 : 0);
+        return;
+    }
+
+    r = ternlog_eval_i64(&ctx, imm, d, &n_temps);
+    /* R is not D if the function is one of A, B, C.  */
+    tcg_gen_mov_i64(d, r);
+
+    for (int i = 0; i < ARRAY_SIZE(ctx.tmp); i++) {
+        if (ctx.tmp[i]) {
+            tcg_temp_free_i64(ctx.tmp[i]);
+        }
+    }
+}
+
+typedef struct TernlogCtx_vec {
+    TCGv_vec d;
+    TCGv_vec in[3];
+    TCGv_vec tmp[2];
+    unsigned vece;
+} TernlogCtx_vec;
+
+typedef void (*TernlogOpFn_vec)(unsigned, TCGv_vec, TCGv_vec, TCGv_vec);
+
+static const TernlogOpFn_vec ternlog_ops_vec[] = {
+    [OP_AND] = tcg_gen_and_vec,
+    [OP_OR] = tcg_gen_or_vec,
+    [OP_XOR] = tcg_gen_xor_vec,
+    [OP_ANDC] = tcg_gen_andc_vec,
+    [OP_ORC] = tcg_gen_orc_vec,
+    [OP_NAND] = tcg_gen_nand_vec,
+    [OP_NOR] = tcg_gen_nor_vec,
+    [OP_EQV] = tcg_gen_eqv_vec,
+};
+
+static TCGv_vec ternlog_alloc_temp_vec(TernlogCtx_vec *c, int *n_temps)
+{
+    int slot = (*n_temps)++;
+
+    g_assert(slot < ARRAY_SIZE(c->tmp));
+    if (!c->tmp[slot]) {
+        c->tmp[slot] = tcg_temp_new_vec_matching(c->d);
+    }
+    return c->tmp[slot];
+}
+
+/*
+ * Return a value that holds the function IMM, trying to use DEST for
+ * temporaries if possible.  Use temporaries starting at *N_TEMPS and, on
+ * return, leave *N_TEMPS incremented if the result is in a temporary.
+ */
+static TCGv_vec ternlog_eval_vec(TernlogCtx_vec *c, uint8_t imm,
+                                 TCGv_vec dest, int *n_temps)
+{
+    const TernlogNode *n = &ternlog_nodes[imm];
+    int n_temps_start = *n_temps;
+    TCGv_vec x, y;
+
+    if (n->op >= OP_A) {
+        return c->in[n->op - OP_A];
+    }
+
+    /*
+     * After emitting our op the operands are dead, so the result register
+     * can be used as a temporary.  Use DEST for the right operand unless
+     * it is already the left operand and would be overwritten.
+     */
+    x = ternlog_eval_vec(c, n->left, NULL, n_temps);
+    y = ternlog_eval_vec(c, n->right, x == dest ? NULL : dest, n_temps);
+    *n_temps = n_temps_start;
+
+    if (!dest) {
+        dest = ternlog_alloc_temp_vec(c, n_temps);
+    }
+    if (x == y && n->op == OP_NAND) {
+        /* Negated variable */
+        tcg_gen_not_vec(c->vece, dest, x);
+    } else {
+        ternlog_ops_vec[n->op](c->vece, dest, x, y);
+    }
+    return dest;
+}
+
+void tcg_gen_ternlog_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b,
+                         TCGv_vec c, uint8_t imm)
+{
+    TernlogCtx_vec ctx = { .vece = vece, .d = d, .in = { a, b, c } };
+    int n_temps = 0;
+    TCGv_vec r;
+
+    /* Cases that are better implemented without logical operations.  */
+    switch (imm) {
+    case 0x00:
+    case 0xff:
+        tcg_gen_dupi_vec(vece, d, imm ? -1 : 0);
+        return;
+    case 0xca: /* A ? B : C */
+        tcg_gen_bitsel_vec(vece, d, a, b, c);
+        return;
+    case 0xac: /* A ? C : B */
+        tcg_gen_bitsel_vec(vece, d, a, c, b);
+        return;
+    case 0xe2: /* B ? A : C */
+        tcg_gen_bitsel_vec(vece, d, b, a, c);
+        return;
+    case 0xb8: /* B ? C : A */
+        tcg_gen_bitsel_vec(vece, d, b, c, a);
+        return;
+    case 0xe4: /* C ? A : B */
+        tcg_gen_bitsel_vec(vece, d, c, a, b);
+        return;
+    case 0xd8: /* C ? B : A */
+        tcg_gen_bitsel_vec(vece, d, c, b, a);
+        return;
+    }
+
+    r = ternlog_eval_vec(&ctx, imm, d, &n_temps);
+    /* R is not D if the function is one of A, B, C.  */
+    tcg_gen_mov_vec(d, r);
+
+    for (int i = 0; i < ARRAY_SIZE(ctx.tmp); i++) {
+        if (ctx.tmp[i]) {
+            tcg_temp_free_vec(ctx.tmp[i]);
+        }
+    }
+}
+
+static void gen_ternlog_i64(TCGv_i64 d, TCGv_i64 a, TCGv_i64 b, TCGv_i64 c,
+                            int64_t imm)
+{
+    tcg_gen_ternlog_i64(d, a, b, c, imm);
+}
+
+static void gen_ternlog_vec(unsigned vece, TCGv_vec d, TCGv_vec a, TCGv_vec b,
+                            TCGv_vec c, int64_t imm)
+{
+    tcg_gen_ternlog_vec(vece, d, a, b, c, imm);
+}
+
+void tcg_gen_gvec_ternlog(uint32_t dofs, uint32_t aofs, uint32_t bofs,
+                          uint32_t cofs, uint32_t oprsz, uint32_t maxsz,
+                          uint8_t imm)
+{
+    static const GVecGen4i g = {
+        .fni8 = gen_ternlog_i64,
+        .fniv = gen_ternlog_vec,
+        .vece = MO_64
+    };
+
+    tcg_gen_gvec_4i(dofs, aofs, bofs, cofs, oprsz, maxsz, imm, &g);
+}
diff --git a/tcg/meson.build b/tcg/meson.build
index 706a6eb260e..b60a6b4891a 100644
--- a/tcg/meson.build
+++ b/tcg/meson.build
@@ -13,6 +13,7 @@ tcg_ss.add(files(
   'tcg-op-ldst.c',
   'tcg-op-gvec.c',
   'tcg-op-vec.c',
+  'tcg-ternlog.c',
 ))
 
 if get_option('tcg_interpreter')
-- 
2.98.0



