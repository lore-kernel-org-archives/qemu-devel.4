Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4DE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WVmbI/HN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxj4-0007YL-5Z; Tue, 22 Dec 2026 06:08:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxib-0005eI-UP
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:47 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiY-00018V-8U
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:45 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-386bd881d39so1336081eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937661; x=1798542461; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vp6N7kbI6/SCLtIaieo9FIWyw07e5GGtiAoKxRLlzC0=;
 b=WVmbI/HNNDJCdyyVFJrxc4jLGoQHlZnMp27vlMPzLbm8jNXUwZbJpelxRlhbhYJ+UA
 Si1WBd91SOUJXxh8qbJf7LMHVtAiZYNwV+20iMKjQmwaTypxzyqZ/rmwbTtSgaXbWbcD
 Z8TwyGXWE9MXz4SZsXj45MbQzsMRRSlZBZnH1WugEtxg+ioHXVabZ4Tqb6tf/RtGqcez
 A/FlNQaei93SNFK94U6rs/DIzgbv4xsda1RwhqGWlI22FWumneNSKzu4muNkboDptvBN
 ningEKM5lHWNAbtOU3VCysqEuIYZWX9UlWU6kv5ke6Dd4tkoaeUN2JoZrNOFqP3SqyHC
 oQlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937661; x=1798542461;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vp6N7kbI6/SCLtIaieo9FIWyw07e5GGtiAoKxRLlzC0=;
 b=MexfEoV29TUZc5jA9bznWoL6mWaEGBmlVVX2YSNjHr9mRpFWRn7nL5xGU3sjAUfD0M
 gVow+fUktz7NnBsuWm3sfuyej61foBQm84csj+LZH9s+U+UdFaE7MHI9WJx/l0hn5RPA
 njdbpFPgAKAwlbHF9gtf6mpXITNBeDwhM28Pa/mEPSnZQ9nq2t2zQ8y9toL1BDm+WRZz
 BxIhMPzGzrSsMC1XfcxRkcWcpKEAJ+9xcUUGKz5hVFBOa3D8LBOieGIGP2CB+gYYReNm
 1HNNTfhxa68lZZLCYrXInODtPz/mrvBhDZXGIjuRL5M0EEY2Qg+pjXycXO5YvimKPdgG
 0MqA==
X-Gm-Message-State: AB4q+uEKLIEkZd3n/nMz+cVPe/gVQLq+JZSZNkZUEwplWXsfi+tjPgfp
 wLFZzTqiYuLq11uVBInUmuDj4tNljUULPYDv0S71g8/8qwdJBI1DEn57BaOzAl3oEJ7igHL5FqV
 qAZOHphE=
X-Gm-Gg: AZFdTZfVKgdA/hcF5HeIYljWxWTJrWyMup0ItnFGF4n0Ku4WoA76wvfuUOzgAAHbOoH
 liLpigcmOSpEDqYXV4ReHG/nEfrieN1owdhogN7r7W20HBAKioQmV1mkbkqzoe5JvTQwpyMMEQr
 05IGHxJ5wOgbbWR/siEQFPI+wo9VcXbUs+XxG7jbADlRkDhzw/9qbiOh6/wqJ71OF3KL1oF8cNg
 8a8uoMANmOtTMNQOeJkgdmYErye9HyiBjj7rQHS9yvIUkjZA79D4p2/+lUcQ5EI+Hq8bdqLJq/W
 JsMMZO0mVYMuDhjxQhHknDG4N1nB2MOGvywbBijLPf6Spe2c1Cu5xq9uDGJW7/EUSCYM/uPTwUe
 5N7I+iA4zNawWNeu54UcfSJTipZNX7kSKhn5gOd2gcl6z/jN9GXNPdwcjtfQKsIMeWZxrBhDrkN
 Y9r90jbzP4v0aknRpbeWk1xKi8yCc/I2Br5xHBb5oLHpQp9S2Ii+Z1rgJJAM4/6vj3ZouOA1duc
 3UdBxBZ8IxvrbiQH2WCCEnFMdLr2wGom70U8gmXyZJr7g8zx+fL+FeWZ/ETpj/NYzcOxjpcagpO
 Dxc1bgdFravj9ZXZvFDfowuv2SzPHeT7nqEPVIX1ye0BDhNNpPFJ/dFw4IILs2aWbt6AwWjEn06
 9
X-Received: by 2002:a05:7301:1e48:b0:389:9cff:a14 with SMTP id
 5a478bee46e88-38b145b4d1bmr2582451eec.0.1797937660575; 
 Tue, 22 Dec 2026 03:07:40 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:40 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 45/52] target/arm: Simplify v6 watchpoints
Date: Tue, 22 Dec 2026 22:01:28 +1100
Message-ID: <20261222110135.3769238-46-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132f.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rather than use arm_adjust_watchpoint_address, delay the
interpretation of BAS until the check_watchpoint hook so
that we use the current value of SCTLR.B.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/internals.h    |   5 --
 target/arm/cpu.c          |   1 -
 target/arm/debug_helper.c |  12 +++
 target/arm/tcg/cpu-v7m.c  |   1 -
 target/arm/tcg/debug.c    | 159 ++++++++++++++++++++++++--------------
 5 files changed, 114 insertions(+), 64 deletions(-)

diff --git a/target/arm/internals.h b/target/arm/internals.h
index c364947aea..ac12b0c472 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -697,11 +697,6 @@ bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp);
 /* Callback function for checking if a watchpoint should trigger. */
 bool arm_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp);
 
-/* Adjust addresses (in BE32 mode) before testing against watchpoint
- * addresses.
- */
-vaddr arm_adjust_watchpoint_address(CPUState *cs, vaddr addr, int len);
-
 /* Callback function for when a watchpoint or breakpoint triggers. */
 void arm_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit);
 
diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index dde03ffdd6..8326262dfc 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -2636,7 +2636,6 @@ static const TCGCPUOps arm_tcg_ops = {
     .do_interrupt = arm_cpu_do_interrupt,
     .do_transaction_failed = arm_cpu_do_transaction_failed,
     .do_unaligned_access = arm_cpu_do_unaligned_access,
-    .adjust_watchpoint_address = arm_adjust_watchpoint_address,
     .debug_check_watchpoint = arm_debug_check_watchpoint,
     .debug_check_breakpoint = arm_debug_check_breakpoint,
 #endif /* !CONFIG_USER_ONLY */
diff --git a/target/arm/debug_helper.c b/target/arm/debug_helper.c
index 2c3a56c7d5..086043cf5e 100644
--- a/target/arm/debug_helper.c
+++ b/target/arm/debug_helper.c
@@ -362,6 +362,18 @@ static void dbgwcr_write(CPUARMState *env, const ARMCPRegInfo *ri,
     ARMCPU *cpu = env_archcpu(env);
     int i = ri->crm;
 
+    /*
+     * Bits [7:4] of BAS are RAZ/WI if an 8-bit field is not supported.
+     * This is always true of v6 debug.
+     * As an IMPLEMENTATION DEFINED choice, we always implement the 8-bit
+     * field with ARMv7 cpus.
+     * This is never true of v8 debug.
+     * The Linux kernel will probe for 4 or 8-bit by writing all 1's.
+     */
+    if (!arm_feature(env, ARM_FEATURE_V7)) {
+        value &= ~FIELD_DP64(0, DBGWCR, BAS, 0xf0);
+    }
+
     raw_write(env, ri, value);
     if (tcg_enabled()) {
         hw_watchpoint_update(cpu, i);
diff --git a/target/arm/tcg/cpu-v7m.c b/target/arm/tcg/cpu-v7m.c
index 3da2a2a5f7..580cc384ba 100644
--- a/target/arm/tcg/cpu-v7m.c
+++ b/target/arm/tcg/cpu-v7m.c
@@ -306,7 +306,6 @@ static const TCGCPUOps arm_v7m_tcg_ops = {
     .do_interrupt = arm_v7m_cpu_do_interrupt,
     .do_transaction_failed = arm_cpu_do_transaction_failed,
     .do_unaligned_access = arm_cpu_do_unaligned_access,
-    .adjust_watchpoint_address = arm_adjust_watchpoint_address,
     .debug_check_watchpoint = arm_debug_check_watchpoint,
     .debug_check_breakpoint = arm_debug_check_breakpoint,
 #endif /* !CONFIG_USER_ONLY */
diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index d705f7aef2..1dec39c0bf 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -365,6 +365,31 @@ bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
     return bp_wp_matches(cpu, env->cp15.dbgbcr[bp->id], arm_current_el(env));
 }
 
+static bool arm_debug_check_watchpoint_v6(CPUARMState *env, CPUBreakpoint *wp)
+{
+    uint32_t wcr = env->cp15.dbgwcr[wp->id];
+    uint32_t bas = FIELD_EX64(wcr, DBGWCR, BAS) & 0xf;
+
+    /* Create a mask of the bytes touched by the access. */
+    uint32_t hitlen = wp->hitlast - wp->hitaddr + 1;
+    uint32_t hitmask = MAKE_64BIT_MASK(wp->hitaddr & 3, hitlen);
+
+    /* With BE-32, the interpretation of BAS is inverted.  */
+    if (arm_sctlr_b(env)) {
+        bas = revbit8(bas) >> 4;
+    }
+
+    hitmask &= bas;
+    if (!hitmask) {
+        return false;
+    }
+
+    /* Update hit to the first byte matched. */
+    wp->hitaddr = wp->itree.start + ctz32(hitmask);
+    wp->hitlast = wp->hitaddr;
+    return true;
+}
+
 bool arm_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp)
 {
     /*
@@ -380,7 +405,13 @@ bool arm_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp)
      */
     int access_el = wp->hitattrs.user ? 0 : arm_current_el(env);
 
-    return bp_wp_matches(cpu, env->cp15.dbgwcr[wp->id], access_el);
+    /*
+     * For ARM v6, we need to validate the address match.
+     * After that, everyone needs to validate linked watchpoints.
+     */
+    return ((arm_feature(env, ARM_FEATURE_V7) ||
+             arm_debug_check_watchpoint_v6(env, wp)) &&
+            bp_wp_matches(cpu, env->cp15.dbgwcr[wp->id], access_el));
 }
 
 /*
@@ -481,46 +512,44 @@ void HELPER(exception_swstep)(CPUARMState *env, uint32_t syndrome)
     raise_exception_debug(env, EXCP_UDEF, syndrome);
 }
 
-void hw_watchpoint_update(ARMCPU *cpu, int n)
+static void hw_watchpoint_update_v6(ARMCPU *cpu, int n, BreakpointFlags flags)
+{
+    /*
+     * With v6:
+     * - MASK does not exist,
+     * - BAS is 4 bits,
+     * - non-consecutive BAS bits are not yet deprecated,
+     * - BE-32 is supported, affecting interpretation of BAS.
+     * Install a 4 byte aligned watchpoint now and defer checking
+     * of the BAS bits until breakpoint hit.
+     */
+    CPUARMState *env = &cpu->env;
+    uint32_t wvr = env->cp15.dbgwvr[n] & ~3;
+    uint32_t wcr = env->cp15.dbgwcr[n];
+    uint32_t bas = FIELD_EX64(wcr, DBGWCR, BAS) & 0xf;
+
+    if (bas == 0) {
+        /* This must act as if the watchpoint is disabled */
+        return;
+    }
+
+    env->cpu_watchpoint[n] = cpu_watchpoint_insert(CPU(cpu), wvr, 4,
+                                                   flags, n);
+}
+
+static void hw_watchpoint_update_v7(ARMCPU *cpu, int n, BreakpointFlags flags)
 {
     CPUARMState *env = &cpu->env;
     vaddr len = 0;
     vaddr wvr = env->cp15.dbgwvr[n];
     uint64_t wcr = env->cp15.dbgwcr[n];
-    int mask;
-    BreakpointFlags flags = BP_CPU | BP_STOP_BEFORE_ACCESS;
-
-    if (env->cpu_watchpoint[n]) {
-        cpu_watchpoint_remove_by_ref(CPU(cpu), env->cpu_watchpoint[n]);
-        env->cpu_watchpoint[n] = NULL;
-    }
-
-    if (!FIELD_EX64(wcr, DBGWCR, E)) {
-        /* E bit clear : watchpoint disabled */
-        return;
-    }
-
-    switch (FIELD_EX64(wcr, DBGWCR, LSC)) {
-    case 0:
-        /* LSC 00 is reserved and must behave as if the wp is disabled */
-        return;
-    case 1:
-        flags |= BP_MEM_READ;
-        break;
-    case 2:
-        flags |= BP_MEM_WRITE;
-        break;
-    case 3:
-        flags |= BP_MEM_ACCESS;
-        break;
-    }
+    int mask = FIELD_EX64(wcr, DBGWCR, MASK);
 
     /*
      * Attempts to use both MASK and BAS fields simultaneously are
      * CONSTRAINED UNPREDICTABLE; we opt to ignore BAS in this case,
      * thus generating a watchpoint for every byte in the masked region.
      */
-    mask = FIELD_EX64(wcr, DBGWCR, MASK);
     if (mask == 1 || mask == 2) {
         /*
          * Reserved values of MASK; we must act as if the mask value was
@@ -570,6 +599,49 @@ void hw_watchpoint_update(ARMCPU *cpu, int n)
                                                    flags, n);
 }
 
+void hw_watchpoint_update(ARMCPU *cpu, int n)
+{
+    CPUARMState *env = &cpu->env;
+    uint64_t wcr = env->cp15.dbgwcr[n];
+    int flags = BP_CPU | BP_STOP_BEFORE_ACCESS;
+
+    if (env->cpu_watchpoint[n]) {
+        cpu_watchpoint_remove_by_ref(CPU(cpu), env->cpu_watchpoint[n]);
+        env->cpu_watchpoint[n] = NULL;
+    }
+
+    if (!FIELD_EX64(wcr, DBGWCR, E)) {
+        /* E bit clear : watchpoint disabled */
+        return;
+    }
+
+    switch (FIELD_EX64(wcr, DBGWCR, LSC)) {
+    case 0:
+        /* LSC 00 is reserved and must behave as if the wp is disabled */
+        return;
+    case 1:
+        flags |= BP_MEM_READ;
+        break;
+    case 2:
+        flags |= BP_MEM_WRITE;
+        break;
+    case 3:
+        flags |= BP_MEM_ACCESS;
+        break;
+    }
+
+    /*
+     * ARM v6 debug.  The AArch32 DBGDIDR register is deprecated
+     * under certain v8 conditions, and ID_DFR0 doesn't exist pre-v7.
+     * Cut the proverbial knot by checking cpu features.
+     */
+    if (arm_feature(env, ARM_FEATURE_V7)) {
+        hw_watchpoint_update_v7(cpu, n, flags);
+    } else {
+        hw_watchpoint_update_v6(cpu, n, flags);
+    }
+}
+
 void hw_watchpoint_update_all(ARMCPU *cpu)
 {
     int i;
@@ -689,30 +761,3 @@ void hw_breakpoint_update_all(ARMCPU *cpu)
         hw_breakpoint_update(cpu, i);
     }
 }
-
-#if !defined(CONFIG_USER_ONLY)
-
-vaddr arm_adjust_watchpoint_address(CPUState *cs, vaddr addr, int len)
-{
-    ARMCPU *cpu = ARM_CPU(cs);
-    CPUARMState *env = &cpu->env;
-
-    /*
-     * In BE32 system mode, target memory is stored byteswapped (on a
-     * little-endian host system), and by the time we reach here (via an
-     * opcode helper) the addresses of subword accesses have been adjusted
-     * to account for that, which means that watchpoints will not match.
-     * Undo the adjustment here.
-     */
-    if (arm_sctlr_b(env)) {
-        if (len == 1) {
-            addr ^= 3;
-        } else if (len == 2) {
-            addr ^= 2;
-        }
-    }
-
-    return addr;
-}
-
-#endif /* !CONFIG_USER_ONLY */
-- 
2.53.0


