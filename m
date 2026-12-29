Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530C2606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=TCS4Ovv5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=Rpgl96yV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=d9i1knOQg7Wa5dfuor9Dc0h8ryg/uh8mlTOwTfBHOrs=; b=TCS4Ovv56lyK5JErhKsLse
	wtREJ2bf/kiAZht7mPNyYrO1Bpx2bLT78fY890SOmjq6Kex9/8AyKBK9y4tKsE0gtXNK5GJYj7w8Z
	7cWqxg6d5nMVeI4lcmDlN8psPH0ZLs1bXcCVubP+kpQO0RChuDdku05dQHTe3/5A642pqJQEmx+go
	0W1mKTN4/HcKUCDIPx/IiRl6ERD1RdPS1SCKwbu7Xqh+JTs03GKAtExlETKNKTWwdgqdcNUaQIkJP
	BQuFz9D4HqgXe+u3Pd8U0+pGArjF1n3z8mWu448bjmBulVJWsjMo3OMXR8uzfY2Z5lkEVXOHUBljj
	mKo4K1vJzVIw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibuf-0004OT-7p; Tue, 29 Dec 2026 13:27:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibud-0004NL-6T
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:07 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibuZ-0005Cp-Pc
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:27:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=d9i1knOQg7Wa5dfuor9Dc0h8ryg/uh8mlTOwTfBHOrs=; b=Rpgl96yVpRnNasO
 X0KVdd2rvHQpXTFTIB70yVstve1FekNespj/qSI1HbgPsa/pkcVRH4rekX0J7/N1p6qUf2aKoiz13
 rhFX9NXilGCkk3B9PuTfYYVQGYVK8lAMq5Ry0rI2UP/bw4a14p+YNVwTK53dZ7K/c5r8ceiV9XG4p
 mw=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 02/56] tcg: Introduce tcg-global-mappings
Date: Tue, 29 Dec 2026 19:32:17 +0100
Message-ID: <20261229183312.27880-3-anjo@rev.ng>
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

Adds a cpu_mapping struct to describe, in a declarative fashion, the
mapping between fields in a struct, and a corresponding TCG global.  As
such, tcg_global_mem_new() can be automatically called given an array of
cpu_mappings.

This change is not limited to helper-to-tcg, but will be required in
future commits to map between offsets into CPUArchState and TCGv
globals in a target-agnostic way.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 include/tcg/tcg-global-mappings.h | 119 ++++++++++++++++++++++++++++++
 tcg/tcg.c                         |  31 ++++++++
 2 files changed, 150 insertions(+)
 create mode 100644 include/tcg/tcg-global-mappings.h

diff --git a/include/tcg/tcg-global-mappings.h b/include/tcg/tcg-global-mappings.h
new file mode 100644
index 0000000000..16c175b2c7
--- /dev/null
+++ b/include/tcg/tcg-global-mappings.h
@@ -0,0 +1,119 @@
+/*
+ * Declarative TCG Global Mapping
+ *
+ * Copyright(c) 2026 rev.ng Labs Srl. All Rights Reserved.
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#ifndef TCG_GLOBAL_MAP_H
+#define TCG_GLOBAL_MAP_H
+
+/**
+ * cpu_tcg_mapping: Declarative mapping of offsets into a struct to global
+ *                  TCGvs.  Parseable by LLVM-based tools.
+ * @tcg_var_name: String name of the TCGv to use as destination of the mapping.
+ * @tcg_var_base_address: Address of the above TCGv.
+ * @cpu_type_name: String name of the base type being mapped, e.g.
+ *                 "CPUArchState".
+ * @cpu_var_names: Array of printable names of TCGvs, used when calling
+ *                 tcg_global_mem_new from tcg_init_cpu_mappings.  Contains
+ *                 @number_of_elements strings.
+ * @cpu_var_base_offset: Base offset of field in the source struct.
+ * @cpu_var_stride: Stride between array elements in the source struct.  This
+ *                  can be greater than the element size when mapping a field
+ *                  in an array of structs.
+ * @number_of_elements: Number of elements of array in the source struct.
+ * @type: the base TCG type of the element being mapped.
+ */
+typedef struct cpu_tcg_mapping {
+    const char *tcg_var_name;
+    void *tcg_var_base_address;
+    const char *cpu_type_name;
+    const char *const *cpu_var_names;
+    size_t cpu_var_base_offset;
+    size_t cpu_var_stride;
+    size_t number_of_elements;
+    uint8_t type;
+} cpu_tcg_mapping;
+
+#define STRUCT_SIZEOF_FIELD(S, member) sizeof(((S *)0)->member)
+
+#define STRUCT_TYPEOF_FIELD(S, member)                                         \
+   _Generic(((S *)0)->member,                                                  \
+            uint64_t: TCG_TYPE_I64,                                            \
+            int64_t: TCG_TYPE_I64,                                             \
+            uint32_t: TCG_TYPE_I32,                                            \
+            int32_t: TCG_TYPE_I32)
+
+#define STRUCT_ARRAY_SIZE(S, array)                                            \
+    (STRUCT_SIZEOF_FIELD(S, array) / STRUCT_SIZEOF_FIELD(S, array[0]))
+
+/*
+ * Return the size of the TCG-side array `tcg[]`, and check at compile time that
+ * it's at least as big as the struct-side array `S::reg[].  This is useful for
+ * mapping subsets of fields.
+ */
+#define CHECKED_ARRAY_SIZE(S, tcg, reg)                                        \
+    ARRAY_SIZE(tcg) +                                                          \
+    QEMU_BUILD_BUG_ON_ZERO(ARRAY_SIZE(tcg) > STRUCT_ARRAY_SIZE(S, reg))
+
+/*
+ * Following are a few macros that aid in constructing
+ * `cpu_tcg_mapping`s for a few common cases.
+ */
+
+/*
+ * Map between single CPU register `S::reg` in struct `S` and a global TCG
+ * variable `tcg`.
+ */
+#define CPU_TCG_MAP(S, tcg, reg)                                               \
+    (cpu_tcg_mapping)                                                          \
+    {                                                                          \
+        .tcg_var_name = stringify(tcg),                                        \
+        .tcg_var_base_address = &tcg,                                          \
+        .cpu_type_name = stringify(S),                                         \
+        .cpu_var_names = (const char *[]){stringify(reg)},                     \
+        .cpu_var_base_offset = offsetof(S, reg),                               \
+        .cpu_var_stride = 0,                                                   \
+        .number_of_elements = 1,                                               \
+        .type = STRUCT_TYPEOF_FIELD(S, reg)                                    \
+    }
+
+/*
+ * Map between an array of CPU registers `S::reg[]` in struct `S`, and a global
+ * TCG array `tcg[]`.
+ */
+#define CPU_TCG_MAP_ARRAY(S, tcg, reg, names)                                  \
+    (cpu_tcg_mapping)                                                          \
+    {                                                                          \
+        .tcg_var_name = stringify(tcg),                                        \
+        .tcg_var_base_address = tcg,                                           \
+        .cpu_type_name = stringify(S),                                         \
+        .cpu_var_names = names,                                                \
+        .cpu_var_base_offset = offsetof(S, reg),                               \
+        .cpu_var_stride = STRUCT_SIZEOF_FIELD(S, reg[0]),                      \
+        .number_of_elements = CHECKED_ARRAY_SIZE(S, tcg, reg),                 \
+        .type = STRUCT_TYPEOF_FIELD(S, reg[0])                                 \
+    }
+
+/*
+ * Map between a field `reg` in an array of structs `S::array[]::reg` and a
+ * global TCG array `tcg[]`.
+ */
+#define CPU_TCG_MAP_ARRAY_OF_STRUCTS(S, tcg, array, reg, names)                \
+    (cpu_tcg_mapping)                                                          \
+    {                                                                          \
+        .tcg_var_name = stringify(tcg),                                        \
+        .tcg_var_base_address = tcg,                                           \
+        .cpu_type_name = stringify(S),                                         \
+        .cpu_var_names = names,                                                \
+        .cpu_var_base_offset = offsetof(S, array[0].reg),                      \
+        .cpu_var_stride = STRUCT_SIZEOF_FIELD(S, array[0]),                    \
+        .number_of_elements = CHECKED_ARRAY_SIZE(S, tcg, array),               \
+        .type = STRUCT_TYPEOF_FIELD(S, array[0].reg)                           \
+    }
+
+void tcg_init_cpu_mappings(const cpu_tcg_mapping *mappings, size_t size);
+
+#endif /* TCG_GLOBAL_MAP_H */
diff --git a/tcg/tcg.c b/tcg/tcg.c
index d19c3fb857..6b38a6a44d 100644
--- a/tcg/tcg.c
+++ b/tcg/tcg.c
@@ -55,6 +55,7 @@
 #include "exec/log.h"
 #include "tcg/tcg-ldst.h"
 #include "tcg/tcg-temp-internal.h"
+#include "tcg/tcg-global-mappings.h"
 #include "tcg-internal.h"
 #include "tcg/perf.h"
 #include "tcg-has.h"
@@ -2335,6 +2336,36 @@ TCGTemp *tcgv_i32_temp(TCGv_i32 v)
 }
 #endif /* CONFIG_DEBUG_TCG */
 
+/*
+ * Paranoid assertion, this should always hold since
+ * they're typedef'd to pointers. But you never know!
+ */
+QEMU_BUILD_BUG_ON(sizeof(TCGv_i32) != sizeof(TCGv_i64));
+
+void tcg_init_cpu_mappings(const cpu_tcg_mapping *mappings, size_t size)
+{
+    uintptr_t tcg_addr;
+    size_t cpu_offset;
+    const char *name;
+    cpu_tcg_mapping m;
+
+    /* Loop over entries in `mappings` and create the "mapped to" TCGv's. */
+    for (size_t i = 0; i < size; ++i) {
+        m = mappings[i];
+
+        for (int j = 0; j < m.number_of_elements; ++j) {
+            tcg_addr = (uintptr_t)m.tcg_var_base_address + j * sizeof(TCGv_i32);
+            cpu_offset = m.cpu_var_base_offset + j * m.cpu_var_stride;
+            name = m.cpu_var_names[j];
+
+            /* Using that TCGv_i32 == TCGv_i64 */
+            *(TCGv_i32 *)tcg_addr
+                = temp_tcgv_i32(tcg_global_mem_new_internal(tcg_env, cpu_offset,
+                                                            name, m.type));
+        }
+    }
+}
+
 /*
  * Return true if OP may appear in the opcode stream with TYPE.
  * Test the runtime variable that controls each opcode.
-- 
2.52.0


