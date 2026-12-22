Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE710606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZytGKp5C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxjC-0008Uq-Pp; Tue, 22 Dec 2026 06:08:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxj0-0007Cd-6k
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:08:10 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxix-0005fA-EJ
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:08:09 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so1332447eec.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937686; x=1798542486; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=z/eYgKdyHylEeekO53ikNgW5a9nauNLjMjNU4YPHqNI=;
 b=ZytGKp5C07IcXy9zvnKzZo2+6rZMgjxpz0NigC1y+540EFKCXxEV4ctgZT2M3N/f4A
 2FuyH4FZKexDfHuGnI3O826PAVclFBPq/vn5pEOKKcN6dWZstnmSeTzRouwqVRkN89pr
 7UZvIFYDDXu/j9AEvJOjTeNQ1j49L2AQxmiCwlr6QtRfOQm4UDy7pFpC0gb1FOn0dozP
 PGoMb+QeRaqXZ9+mk7Gik8C8MKVaYFdPRsU1nq8o26ia7pstSB1rUTep1Dm0ueUUrQuw
 L9bZbgKZP0/N4Tq5MnEBsnknZd5yB6COKBa3PioisNJq43vK9qs4yKxiQSU5Nf7OorMu
 jh4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937686; x=1798542486;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=z/eYgKdyHylEeekO53ikNgW5a9nauNLjMjNU4YPHqNI=;
 b=q7P9nCWoX7zJydAg+a6EexoDilcUPJEyUNTtWSPgprFE8Bj0+tgmNavTP/X+Q9XdV9
 XCNEsFcQcj81/CBqnVFqJCFpwDBWUsLG4IFVF7yqLrbeSSBgrHEMd79MQBuQ1CGb0DuZ
 jkVFRzg44qRc4lxjOm+b1SgsYckA0s9H6jraspkazLETB0NGNyklhP9ntlXxLbr6AXVr
 2+LopgGm2nhsIanrqCeE1DhPCCYzsndFA9z6uWfx56g+McJLryNFrvR+Xxzy2aTaHsYb
 WCYL6giSYhrTzj03+MOIvzP9rRt+Y/ik1AZSH7drbVnVjr84yMvhSvHaCvfLcUJKNCKa
 DDNw==
X-Gm-Message-State: AB4q+uFABJYeDf0MykNBtVd8H0AYsv/Ud/pMYTWRF9srU9H/zQLPvkPb
 1yNu1wT3r/ILxzagFel5zYld6dFYr/cQMJ/gxvqEGdqQlxlNf3KQo/RvKqdWnztN+huIc/aVtDx
 GRW6L6ok=
X-Gm-Gg: AZFdTZcqx9JbOQF+OhJypkgvVnL90GJjC54kVVBV0daAs7nH/QhTLRitKuV/PvX0j7s
 ChlexdnT1lllpPwn5mTLpxmlHAMpHQNvhQMg1QZML4a3FlznARCTWLKXCnpQjp2PO1jG8aL2h55
 y8mNXze4iQx5NPMalCnxFllhLfonFLOwMw7vgp3l8xov6kHue33le2u4dLndodxlx2UhSBUCfeC
 mCPxIPbXti4kPx2yYWkIGVY6gdWcuJ6hFf6NO3eayoM9hF9js4qulYxFfrUpW08eogJubPnJyOB
 6GTnZKFe5zjbT2udGeSkO61M4ubPrdTFXW7Iyjmdk1HnLWPTshhl07iW4IxVzy9ldn4LMvtnSjm
 7UmOwVeLtB966BRPWqMuA/agqU8MJztKxDwaeKXl9mYKr4QXQMrECld9bmIw/eFx0xSP2Y7KvNx
 5kM/H7zJw+2Yr6Gzp8Hhuv/L/gguOK2YzAGb9qZHoZUsGZKtoQJF4EJwcK1y61kYLfhNAqoEhUs
 NlpA/UFTf8kugGWgaNomx9gGOiUQRg+5A60+801lW39hWXE568unx732Bfe/CsjsMoBXcfJvgQS
 VFytL+Caeuki4d9qFUQFZHIqmJ5gsXehTT3DAtwwdghqRiZddwe2m5o=
X-Received: by 2002:a05:7300:b58a:b0:38a:24a7:4340 with SMTP id
 5a478bee46e88-38b2794c2e7mr2252740eec.28.1797937685744; 
 Tue, 22 Dec 2026 03:08:05 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.08.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:08:05 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 52/52] accel/tcg: Change cpu_watchpoint_insert to use
 start/last
Date: Tue, 22 Dec 2026 22:01:35 +1100
Message-ID: <20261222110135.3769238-53-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1335.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Plugs a hole in the API by which one cannot watch the entire
address space with one range.  Eliminates a workaround in
s390x where we used 2 watchpoints for exactly that.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/breakpoint.h           |  2 +-
 accel/tcg/tcg-accel-ops.c           |  7 +++++--
 accel/tcg/user-exec-stub.c          |  2 +-
 system/watchpoint.c                 | 10 ++++------
 target/arm/tcg/debug.c              | 10 +++++-----
 target/i386/tcg/system/bpt_helper.c |  4 ++--
 target/ppc/cpu.c                    |  2 +-
 target/riscv/tcg/debug.c            |  4 ++--
 target/s390x/tcg/debug.c            | 16 ++++------------
 target/xtensa/dbg_helper.c          |  2 +-
 10 files changed, 26 insertions(+), 33 deletions(-)

diff --git a/include/exec/breakpoint.h b/include/exec/breakpoint.h
index e9b77081e7..79a1453a45 100644
--- a/include/exec/breakpoint.h
+++ b/include/exec/breakpoint.h
@@ -44,7 +44,7 @@ void cpu_breakpoint_remove_by_ref(CPUState *cpu, CPUBreakpoint *breakpoint);
 void cpu_breakpoint_remove_all(CPUState *cpu, BreakpointFlags mask);
 bool cpu_breakpoint_test(CPUState *cpu, vaddr pc, BreakpointFlags mask);
 
-CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
+CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr first, vaddr last,
                                      BreakpointFlags flags, unsigned id);
 int cpu_watchpoint_remove(CPUState *cpu, vaddr addr,
                           vaddr len, BreakpointFlags flags);
diff --git a/accel/tcg/tcg-accel-ops.c b/accel/tcg/tcg-accel-ops.c
index 0eff2948a6..885e56b54b 100644
--- a/accel/tcg/tcg-accel-ops.c
+++ b/accel/tcg/tcg-accel-ops.c
@@ -132,6 +132,7 @@ static int tcg_insert_gdbstub_breakpoint(CPUState *cs, GdbBreakpointType type,
                                          vaddr addr, vaddr len)
 {
     CPUState *cpu;
+    vaddr last;
 
     switch (type) {
     case GDB_BREAKPOINT_SW:
@@ -143,11 +144,13 @@ static int tcg_insert_gdbstub_breakpoint(CPUState *cs, GdbBreakpointType type,
     case GDB_WATCHPOINT_WRITE:
     case GDB_WATCHPOINT_READ:
     case GDB_WATCHPOINT_ACCESS:
-        if (len == 0 || addr + (len - 1) < addr) {
+        last = addr + (len - 1);
+        if (len == 0 || last < addr) {
             return -EINVAL;
         }
         CPU_FOREACH(cpu) {
-            cpu_watchpoint_insert(cpu, addr, len, xlat_gdb_type(cpu, type), 0);
+            cpu_watchpoint_insert(cpu, addr, last,
+                                  xlat_gdb_type(cpu, type), 0);
         }
         return 0;
     default:
diff --git a/accel/tcg/user-exec-stub.c b/accel/tcg/user-exec-stub.c
index c45e31e2fa..b3ea2977d9 100644
--- a/accel/tcg/user-exec-stub.c
+++ b/accel/tcg/user-exec-stub.c
@@ -21,7 +21,7 @@ void cpu_exec_reset_hold(CPUState *cpu)
 {
 }
 
-CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
+CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr start, vaddr last,
                                      BreakpointFlags flags, unsigned id)
 {
     g_assert_not_reached();
diff --git a/system/watchpoint.c b/system/watchpoint.c
index c7f5d127ce..e47ee250ad 100644
--- a/system/watchpoint.c
+++ b/system/watchpoint.c
@@ -24,28 +24,26 @@
 #include "hw/core/cpu.h"
 
 /* Add a watchpoint.  */
-CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
+CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr start, vaddr last,
                                      BreakpointFlags flags, unsigned id)
 {
     CPUBreakpoint *wp;
-    vaddr last = addr + len - 1;
 
-    assert(len != 0);
-    assert(last >= addr);
+    assert(start <= last);
     assert(flags & BP_MEM_ACCESS);
     assert(ctpop32(flags & BP_ANY) == 1);
     assert(!(flags & ~(BP_ANY | BP_MEM_ACCESS | BP_STOP_BEFORE_ACCESS)));
 
     wp = g_new0(CPUBreakpoint, 1);
 
-    wp->itree.start = addr;
+    wp->itree.start = start;
     wp->itree.last = last;
     wp->flags = flags;
     wp->id = id;
 
     interval_tree_insert(&wp->itree, &cpu->watchpoints);
 
-    tlb_flush_range_by_mmuidx(cpu, addr, last, ALL_MMUIDX_BITS,
+    tlb_flush_range_by_mmuidx(cpu, start, last, ALL_MMUIDX_BITS,
                               target_long_bits());
     return wp;
 }
diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index 1dec39c0bf..b3e7df7876 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -524,7 +524,7 @@ static void hw_watchpoint_update_v6(ARMCPU *cpu, int n, BreakpointFlags flags)
      * of the BAS bits until breakpoint hit.
      */
     CPUARMState *env = &cpu->env;
-    uint32_t wvr = env->cp15.dbgwvr[n] & ~3;
+    uint32_t wvr = env->cp15.dbgwvr[n];
     uint32_t wcr = env->cp15.dbgwcr[n];
     uint32_t bas = FIELD_EX64(wcr, DBGWCR, BAS) & 0xf;
 
@@ -533,8 +533,8 @@ static void hw_watchpoint_update_v6(ARMCPU *cpu, int n, BreakpointFlags flags)
         return;
     }
 
-    env->cpu_watchpoint[n] = cpu_watchpoint_insert(CPU(cpu), wvr, 4,
-                                                   flags, n);
+    env->cpu_watchpoint[n] =
+        cpu_watchpoint_insert(CPU(cpu), wvr & ~3, wvr | 3, flags, n);
 }
 
 static void hw_watchpoint_update_v7(ARMCPU *cpu, int n, BreakpointFlags flags)
@@ -595,8 +595,8 @@ static void hw_watchpoint_update_v7(ARMCPU *cpu, int n, BreakpointFlags flags)
         wvr += basstart;
     }
 
-    env->cpu_watchpoint[n] = cpu_watchpoint_insert(CPU(cpu), wvr, len,
-                                                   flags, n);
+    env->cpu_watchpoint[n] =
+        cpu_watchpoint_insert(CPU(cpu), wvr, wvr + len - 1, flags, n);
 }
 
 void hw_watchpoint_update(ARMCPU *cpu, int n)
diff --git a/target/i386/tcg/system/bpt_helper.c b/target/i386/tcg/system/bpt_helper.c
index 68e3734d31..5748ed2a64 100644
--- a/target/i386/tcg/system/bpt_helper.c
+++ b/target/i386/tcg/system/bpt_helper.c
@@ -74,7 +74,7 @@ static int hw_breakpoint_insert(CPUX86State *env, int index)
         if (hw_breakpoint_enabled(dr7, index)) {
             env->cpu_watchpoint[index] =
                 cpu_watchpoint_insert(cs, drN,
-                                      hw_breakpoint_len(dr7, index),
+                                      drN + hw_breakpoint_len(dr7, index) - 1,
                                       BP_CPU | BP_MEM_WRITE, index);
         }
         break;
@@ -83,7 +83,7 @@ static int hw_breakpoint_insert(CPUX86State *env, int index)
         if (hw_breakpoint_enabled(dr7, index)) {
             env->cpu_watchpoint[index] =
                 cpu_watchpoint_insert(cs, drN,
-                                      hw_breakpoint_len(dr7, index),
+                                      drN + hw_breakpoint_len(dr7, index) - 1,
                                       BP_CPU | BP_MEM_ACCESS, index);
         }
         break;
diff --git a/target/ppc/cpu.c b/target/ppc/cpu.c
index fbd199c08d..f153d2fece 100644
--- a/target/ppc/cpu.c
+++ b/target/ppc/cpu.c
@@ -172,7 +172,7 @@ void ppc_update_daw(CPUPPCState *env, int rid)
     }
 
     env->dawr_watchpoint[rid] =
-        cpu_watchpoint_insert(cs, deaw, len, flags, rid);
+        cpu_watchpoint_insert(cs, deaw, deaw + len - 1, flags, rid);
 }
 
 void ppc_store_dawr0(CPUPPCState *env, target_ulong val)
diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 3009f5e693..81dff84b76 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -547,7 +547,7 @@ static void type2_breakpoint_insert(CPURISCVState *env, target_ulong index)
             size = riscv_cpu_mxl(env) == MXL_RV64 ? 8 : 4;
         }
         env->cpu_watchpoint[index] =
-            cpu_watchpoint_insert(cs, addr, size, flags, index);
+            cpu_watchpoint_insert(cs, addr, addr + size - 1, flags, index);
     }
 }
 
@@ -686,7 +686,7 @@ static void type6_breakpoint_insert(CPURISCVState *env, target_ulong index)
         uint32_t size = extract32(ctrl, 16, 4) ? : 8;
 
         env->cpu_watchpoint[index] =
-            cpu_watchpoint_insert(cs, addr, size, flags, index);
+            cpu_watchpoint_insert(cs, addr, addr + size - 1, flags, index);
     }
 }
 
diff --git a/target/s390x/tcg/debug.c b/target/s390x/tcg/debug.c
index 2dd1aa66d7..749dd82145 100644
--- a/target/s390x/tcg/debug.c
+++ b/target/s390x/tcg/debug.c
@@ -31,21 +31,13 @@ void s390_cpu_recompute_watchpoints(CPUState *cs)
         return;
     }
 
-    if (env->cregs[10] == 0 && env->cregs[11] == -1LL) {
-        /* We can't create a watchoint spanning the whole memory range, so
-           split it in two parts.   */
-        cpu_watchpoint_insert(cs, 0, 1ULL << 63, wp_flags, 0);
-        cpu_watchpoint_insert(cs, 1ULL << 63, 1ULL << 63, wp_flags, 0);
-    } else if (env->cregs[10] > env->cregs[11]) {
+    if (env->cregs[10] > env->cregs[11]) {
         /* The address range loops, create two watchpoints.  */
-        cpu_watchpoint_insert(cs, env->cregs[10], -env->cregs[10],
-                              wp_flags, 0);
-        cpu_watchpoint_insert(cs, 0, env->cregs[11] + 1, wp_flags, 0);
+        cpu_watchpoint_insert(cs, env->cregs[10], -1, wp_flags, 0);
+        cpu_watchpoint_insert(cs, 0, env->cregs[11], wp_flags, 0);
     } else {
         /* Default case, create a single watchpoint.  */
-        cpu_watchpoint_insert(cs, env->cregs[10],
-                              env->cregs[11] - env->cregs[10] + 1,
-                              wp_flags, 0);
+        cpu_watchpoint_insert(cs, env->cregs[10], env->cregs[11], wp_flags, 0);
     }
 }
 
diff --git a/target/xtensa/dbg_helper.c b/target/xtensa/dbg_helper.c
index fdeacd0549..d7ce4f3cef 100644
--- a/target/xtensa/dbg_helper.c
+++ b/target/xtensa/dbg_helper.c
@@ -112,7 +112,7 @@ static void set_dbreak(CPUXtensaState *env, unsigned i, uint32_t dbreaka,
     }
 
     env->cpu_watchpoint[i] =
-        cpu_watchpoint_insert(cs, dbreaka & mask, ~mask + 1, flags, i);
+        cpu_watchpoint_insert(cs, dbreaka & mask, dbreaka | ~mask, flags, i);
 }
 
 void HELPER(wsr_dbreaka)(CPUXtensaState *env, uint32_t i, uint32_t v)
-- 
2.53.0


