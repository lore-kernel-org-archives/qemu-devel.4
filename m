Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BC6606A682
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=PEEb1jGE;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=rev.ng header.i=@rev.ng header.a=rsa-sha256 header.s=dkim header.b=V+okjimn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=Bx/zVfeF+YxlZswRSOaxH4HDLBKlmKeX9cJlBNdIHPE=; b=PEEb1jGE5Koenek0irsqeK
	NGeSothxWDT2IyOMxjCB3AptsaRjMCxQTwdUJII+ZueDl+ee0anWhcPgfZ/bCeru2IBAzBHakL80A
	gfOLTQWmxRLKBzbi4W9lm8Vs93LdtTOiDeaaofzwAyRHHrI5H2JXAxwO1DflXt5KwAYrXfxgP5egX
	Tv0TkgfX60TJ8k0SvUKoCj/O+Z++WUiLa3pCgyZpfAZgL9zXSr4s31uG8jAcwSgt1OQPVjzwH19ck
	pU+oqxxfjCZvTw6Vsl2LoUTxBToERzKcjMY0LoUiHqwSuI0Bos9Ff5d9qsNWxv+02Z9cxwmFXGxCo
	iOlDtTV9HBBg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibzK-0004GJ-Ql; Tue, 29 Dec 2026 13:32:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvt-00055q-AT
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:25 -0500
Received: from rev.ng ([94.130.142.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <anjo@rev.ng>) id 1xibvn-0004w8-QK
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 13:28:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rev.ng;
 s=dkim; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
 Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
 List-Post:List-Owner:List-Archive:List-Unsubscribe:List-Unsubscribe-Post:
 List-Help; bh=Bx/zVfeF+YxlZswRSOaxH4HDLBKlmKeX9cJlBNdIHPE=; b=V+okjimn2aw2aNs
 ivS0ei9bfXJNA1NzfqkBJ9pKBXT9fgYTbXY+OOdR4iiio0/iIR8SFyJbEf4x3sXty4X7hweCGt/UY
 bhKF+AY1DcJQGuxT8cH8vx/ALTGC8hFOgzV6xs39foaEih4MJM4k1znQbwZABL3dHc43HkzaJ0bCV
 p8=;
To: qemu-devel@nongnu.org
Cc: ale@rev.ng, dev@anjo.sh, brian.cain@oss.qualcomm.com,
 philmd@oss.qualcomm.com, pierrick.bouvier@oss.qualcomm.com,
 richard.henderson@linaro.org, Anton Johansson <anjo@rev.ng>
Subject: [PATCH v3 48/56] target/hexagon: Provide env to tcg global mapping
Date: Tue, 29 Dec 2026 19:33:03 +0100
Message-ID: <20261229183312.27880-49-anjo@rev.ng>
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

Replaces previous calls to tcg_global_mem_new*() with a declarative
global array of cpu_mapping structs.  This array can be used to
initialize all TCG globals with one function call from the target, and
may additionally be used from LLVM based tools to map between offsets
into a struct and a mapped TCGv global.

Signed-off-by: Anton Johansson <anjo@rev.ng>
---
 target/hexagon/translate.c | 181 +++++++++++++++++--------------------
 target/hexagon/translate.h |   2 +-
 2 files changed, 84 insertions(+), 99 deletions(-)

diff --git a/target/hexagon/translate.c b/target/hexagon/translate.c
index 37ce0172e9..1e58973803 100644
--- a/target/hexagon/translate.c
+++ b/target/hexagon/translate.c
@@ -36,6 +36,7 @@
 #include "exec/target_page.h"
 #include "hlx/hlx.h"
 #include "trace.h"
+#include "tcg/tcg-global-mappings.h"
 
 #define HELPER_H "helper.h"
 #include "exec/helper-info.c.inc"
@@ -80,7 +81,8 @@ TCGv_ptr hex_hvx_ptr;
 
 #ifndef CONFIG_USER_ONLY
 TCGv_i32 hex_greg[NUM_GREGS];
-TCGv_i32 hex_t_sreg[NUM_SREGS];
+/* Only map the first i < HEX_SREG_GLB_START registers */
+TCGv_i32 hex_t_sreg[HEX_SREG_GLB_START];
 /*
  * Per-vCPU PMU tallies, mapped onto the tally[] array of CPUHexagonState's
  * embedded PMUTallies (see cpu.h).  Packet commit only accumulates
@@ -1854,14 +1856,34 @@ void hexagon_translate_code(CPUState *cs, TranslationBlock *tb,
                     TCG_TYPE_VA);
 }
 
-#define NAME_LEN               64
-static char store_addr_names[STORES_MAX][NAME_LEN];
-static char store_width_names[STORES_MAX][NAME_LEN];
-static char store_val32_names[STORES_MAX][NAME_LEN];
-static char store_val64_names[STORES_MAX][NAME_LEN];
-static char vstore_addr_names[VSTORES_MAX][NAME_LEN];
-static char vstore_size_names[VSTORES_MAX][NAME_LEN];
-static char vstore_pending_names[VSTORES_MAX][NAME_LEN];
+static const char *const store_addr_names[STORES_MAX] = {
+    "store_addr_0",
+    "store_addr_1",
+};
+static const char *const store_width_names[STORES_MAX] = {
+    "store_width_0",
+    "store_width_1",
+};
+static const char *const store_val32_names[STORES_MAX] = {
+    "store_val32_0",
+    "store_val32_1",
+};
+static const char *const store_val64_names[STORES_MAX] = {
+    "store_val64_0",
+    "store_val64_1",
+};
+static const char *const vstore_addr_names[VSTORES_MAX] = {
+    "vstore_addr_0",
+    "vstore_addr_1",
+};
+static const char *const vstore_size_names[VSTORES_MAX] = {
+    "vstore_size_0",
+    "vstore_size_1",
+};
+static const char *const vstore_pending_names[VSTORES_MAX] = {
+    "vstore_pending_0",
+    "vstore_pending_1",
+};
 
 #ifndef CONFIG_USER_ONLY
 #define PMU_TALLY_NAME(f) "pmu_" #f,
@@ -1871,102 +1893,65 @@ static const char * const pmu_tally_names[NUM_PMU_TALLIES] = {
 #undef PMU_TALLY_NAME
 #endif
 
+static cpu_tcg_mapping mappings[] = {
+    /* General purpose and predicate registers */
+    CPU_TCG_MAP_ARRAY(CPUHexagonState, hex_gpr,  gpr,  hexagon_regnames),
+    CPU_TCG_MAP_ARRAY(CPUHexagonState, hex_pred, pred, hexagon_prednames),
+
+    /* Misc */
+    CPU_TCG_MAP(CPUHexagonState, hex_new_value_usr,  new_value_usr),
+    CPU_TCG_MAP(CPUHexagonState, hex_slot_cancelled, slot_cancelled),
+    CPU_TCG_MAP(CPUHexagonState, hex_llsc_addr,      llsc_addr),
+    CPU_TCG_MAP(CPUHexagonState, hex_llsc_val,       llsc_val),
+    CPU_TCG_MAP(CPUHexagonState, hex_llsc_val_i64,   llsc_val_i64),
+    CPU_TCG_MAP(CPUHexagonState, hex_cause_code,     cause_code),
+
+    /* Control flow integrity */
+    CPU_TCG_MAP(CPUHexagonState, hex_cfi_active,     cfi_active),
+    CPU_TCG_MAP(CPUHexagonState, hex_cfi_active_log, cfi_active_log),
+    CPU_TCG_MAP(CPUHexagonState, hex_cfi_updated,    cfi_updated),
+
+#ifndef CONFIG_USER_ONLY
+    CPU_TCG_MAP(CPUHexagonState, hex_imprecise_exception, imprecise_exception),
+    CPU_TCG_MAP_ARRAY(CPUHexagonState, hex_greg, greg, hexagon_gregnames),
+    /*
+     * Maps the first HEX_SREG_GLB_START (size of hex_t_sreg) elements of
+     * t_sreg.  FIXME: this means HEX_SREG_IMASK is mapped as well, which it
+     * wasn't previously. hex_t_sreg[HEX_SREG_IMASK] is unused and shouldn't
+     * be accessed from the TCG-side (only from helpers holding BQL).
+     */
+    CPU_TCG_MAP_ARRAY(CPUHexagonState, hex_t_sreg, t_sreg, hexagon_sregnames),
+    CPU_TCG_MAP_ARRAY(CPUHexagonState, hex_pmu_tally, pmu_tally.tally,
+                      pmu_tally_names),
+#endif
+
+    /* Logging stores */
+    CPU_TCG_MAP_ARRAY_OF_STRUCTS(CPUHexagonState, hex_store_addr,
+                                 mem_log_stores, va,     store_addr_names),
+    CPU_TCG_MAP_ARRAY_OF_STRUCTS(CPUHexagonState, hex_store_width,
+                                 mem_log_stores, width,  store_width_names),
+    CPU_TCG_MAP_ARRAY_OF_STRUCTS(CPUHexagonState, hex_store_val32,
+                                 mem_log_stores, data32, store_val32_names),
+    CPU_TCG_MAP_ARRAY_OF_STRUCTS(CPUHexagonState, hex_store_val64,
+                                 mem_log_stores, data64, store_val64_names),
+
+    /* HVX */
+    CPU_TCG_MAP_ARRAY_OF_STRUCTS(CPUHexagonState, hex_vstore_addr, vstore, va,
+                                 vstore_addr_names),
+    CPU_TCG_MAP_ARRAY_OF_STRUCTS(CPUHexagonState, hex_vstore_size, vstore, size,
+                                 vstore_size_names),
+    CPU_TCG_MAP_ARRAY(CPUHexagonState, hex_vstore_pending, vstore_pending,
+                      vstore_pending_names),
+};
+
 void hexagon_translate_init(void)
 {
-    int i;
-
     opcode_init();
 
 #ifndef CONFIG_USER_ONLY
     hex_hvx_ptr = tcg_global_mem_new_ptr(tcg_env,
         offsetof(CPUHexagonState, hvx), "hvx");
-    for (i = 0; i < NUM_GREGS; i++) {
-            hex_greg[i] = tcg_global_mem_new_i32(tcg_env,
-                offsetof(CPUHexagonState, greg[i]),
-                hexagon_gregnames[i]);
-    }
-    for (i = 0; i < NUM_SREGS; i++) {
-        if (i < HEX_SREG_GLB_START && i != HEX_SREG_IMASK) {
-            hex_t_sreg[i] = tcg_global_mem_new_i32(tcg_env,
-                offsetof(CPUHexagonState, t_sreg[i]),
-                hexagon_sregnames[i]);
-        }
-    }
-    for (i = 0; i < NUM_PMU_TALLIES; i++) {
-        hex_pmu_tally[i] = tcg_global_mem_new_i32(tcg_env,
-            offsetof(CPUHexagonState, pmu_tally.tally[i]),
-            pmu_tally_names[i]);
-    }
 #endif
-    for (i = 0; i < TOTAL_PER_THREAD_REGS; i++) {
-        hex_gpr[i] = tcg_global_mem_new(tcg_env,
-            offsetof(CPUHexagonState, gpr[i]),
-            hexagon_regnames[i]);
-    }
-    hex_new_value_usr = tcg_global_mem_new(tcg_env,
-        offsetof(CPUHexagonState, new_value_usr), "new_value_usr");
-    hex_cfi_active = tcg_global_mem_new_i32(tcg_env,
-        offsetof(CPUHexagonState, cfi_active), "cfi_active");
-    hex_cfi_active_log = tcg_global_mem_new_i32(tcg_env,
-        offsetof(CPUHexagonState, cfi_active_log), "cfi_active_log");
-    hex_cfi_updated = tcg_global_mem_new_i32(tcg_env,
-        offsetof(CPUHexagonState, cfi_updated), "cfi_updated");
 
-    for (i = 0; i < NUM_PREGS; i++) {
-        hex_pred[i] = tcg_global_mem_new(tcg_env,
-            offsetof(CPUHexagonState, pred[i]),
-            hexagon_prednames[i]);
-    }
-    hex_slot_cancelled = tcg_global_mem_new(tcg_env,
-        offsetof(CPUHexagonState, slot_cancelled), "slot_cancelled");
-    hex_llsc_addr = tcg_global_mem_new(tcg_env,
-        offsetof(CPUHexagonState, llsc_addr), "llsc_addr");
-    hex_llsc_val = tcg_global_mem_new(tcg_env,
-        offsetof(CPUHexagonState, llsc_val), "llsc_val");
-    hex_llsc_val_i64 = tcg_global_mem_new_i64(tcg_env,
-        offsetof(CPUHexagonState, llsc_val_i64), "llsc_val_i64");
-    hex_cause_code = tcg_global_mem_new_i32(tcg_env,
-        offsetof(CPUHexagonState, cause_code), "cause_code");
-#ifndef CONFIG_USER_ONLY
-    hex_imprecise_exception = tcg_global_mem_new(tcg_env,
-        offsetof(CPUHexagonState, imprecise_exception), "imprecise_exception");
-#endif
-
-    for (i = 0; i < STORES_MAX; i++) {
-        snprintf(store_addr_names[i], NAME_LEN, "store_addr_%d", i);
-        hex_store_addr[i] = tcg_global_mem_new(tcg_env,
-            offsetof(CPUHexagonState, mem_log_stores[i].va),
-            store_addr_names[i]);
-
-        snprintf(store_width_names[i], NAME_LEN, "store_width_%d", i);
-        hex_store_width[i] = tcg_global_mem_new_i32(tcg_env,
-            offsetof(CPUHexagonState, mem_log_stores[i].width),
-            store_width_names[i]);
-
-        snprintf(store_val32_names[i], NAME_LEN, "store_val32_%d", i);
-        hex_store_val32[i] = tcg_global_mem_new(tcg_env,
-            offsetof(CPUHexagonState, mem_log_stores[i].data32),
-            store_val32_names[i]);
-
-        snprintf(store_val64_names[i], NAME_LEN, "store_val64_%d", i);
-        hex_store_val64[i] = tcg_global_mem_new_i64(tcg_env,
-            offsetof(CPUHexagonState, mem_log_stores[i].data64),
-            store_val64_names[i]);
-    }
-    for (i = 0; i < VSTORES_MAX; i++) {
-        snprintf(vstore_addr_names[i], NAME_LEN, "vstore_addr_%d", i);
-        hex_vstore_addr[i] = tcg_global_mem_new(tcg_env,
-            offsetof(CPUHexagonState, vstore[i].va),
-            vstore_addr_names[i]);
-
-        snprintf(vstore_size_names[i], NAME_LEN, "vstore_size_%d", i);
-        hex_vstore_size[i] = tcg_global_mem_new(tcg_env,
-            offsetof(CPUHexagonState, vstore[i].size),
-            vstore_size_names[i]);
-
-        snprintf(vstore_pending_names[i], NAME_LEN, "vstore_pending_%d", i);
-        hex_vstore_pending[i] = tcg_global_mem_new(tcg_env,
-            offsetof(CPUHexagonState, vstore_pending[i]),
-            vstore_pending_names[i]);
-    }
+    tcg_init_cpu_mappings(mappings, ARRAY_SIZE(mappings));
 }
diff --git a/target/hexagon/translate.h b/target/hexagon/translate.h
index f9404f46dd..8167715720 100644
--- a/target/hexagon/translate.h
+++ b/target/hexagon/translate.h
@@ -437,7 +437,7 @@ extern TCGv_ptr hex_hvx_ptr;
 #endif
 #ifndef CONFIG_USER_ONLY
 extern TCGv_i32 hex_greg[NUM_GREGS];
-extern TCGv_i32 hex_t_sreg[NUM_SREGS];
+extern TCGv_i32 hex_t_sreg[HEX_SREG_GLB_START];
 #endif
 
 
-- 
2.52.0


