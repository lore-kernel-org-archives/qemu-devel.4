Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F25606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FdZMSYYK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxix-0006rq-Kn; Tue, 22 Dec 2026 06:08:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiX-0005Xw-BD
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:43 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiU-0000X0-Qk
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:41 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-386bd881d39so1335976eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937657; x=1798542457; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YiB/B/hRB6QUPBlCGb/CpYICr5McgNREXvMdVZGi3O4=;
 b=FdZMSYYKLZ090wm6D/DkJldL5yHM7YtP4ElHtXMxNT8XTHU1+433NYi1+75TUi2MDe
 Rb5yEsHCjqgolBUFnZbKY5VQk5+kfpR0tEpE1ZVUNMgpgJ7aTGDKcaFyHKq1tunh/iVQ
 3rgkwydFeOjhfWrRB4nHemgHyg0FZhAxcZN/WtbO+PnF6UshqsXCFwaFi/3S5wyc/xpC
 qkFDThkBr8iWbAl78vVqlNunhm+sXXcK1OpI+12ezSgLST8ZHkaVP11WvYZJ1IsE5sen
 OxRISglqdAfz3ZbO7kVR1RD61jTXjLGYNyO9717yznasL8Gbvq1YsIqoNvL66A2KUIGh
 ipUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937657; x=1798542457;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YiB/B/hRB6QUPBlCGb/CpYICr5McgNREXvMdVZGi3O4=;
 b=2raKG27iFo8Md94cBIy4/aNcx8g0DrRnyf2Nj36dwKBjPqx5b3zlZmSG/IHHuCJwIf
 IAI48PlOeAU1SfgN97B0ZCgiduhkZUHTaPp6ySRdB2ohA4DuJyGdjeAOALYfzoO9GQWg
 xunazC56suOgfENJDBtUD3Ex79jurSS/zZnkKVGfZklBe2wujZP05QWZhwBMF98ydoPW
 Nc1F7+sGKO/ZINDVbulVOVlW+Avdn6WDB8D4EtytjIgSx0K07Dhcd5GmbHO0y9+Xs+sW
 SrJrBB8a+vak84jCuuz/ybM37/XhSo6PWpz+SqMRivwwxRxwlT5prI5em+KEw4XwXcsO
 4T0Q==
X-Gm-Message-State: AB4q+uEbd2i+KI3HpB0VFtZTRlU6n29UMzIf3xcM/POCQPPXJORisqVh
 iEtpmRFsgoJ5i11l55KjVQoqD6orMEpYMGRKJAFc8drB/Jp+14nQR9lDyH/Od8zEOEIctwtVnq3
 ozAhuNBs=
X-Gm-Gg: AZFdTZdWpus4PXfD2idu3Vwpxq5nFqNoqoVHCgt4G+gZ/ys7DnxWXD4iRB7/280yCz3
 oDChyIqVvgNLhSJ8AvXVESHfHcUII1QdZhGh77Q//8FHvV6Qjwyn/VJ4SodpKPNSOVm0n+zu8sk
 h8cXWWRwEbST/nqGXwUdHOvQcDhTEp5oPfxxLVySeDl11z+6NJqQhbt8QsT9C/6PJZOy0THImsL
 vkU+WCMPw3zHfoRgkFNtdsosSWbIfCUE5QtUW122Yzcm+Os4d9AH0LT5qfayo+LC0HZrxIWZriO
 Bmsrp/suks1aHvkM/FWDnWVPbK6vTR5cgL/fBmP3Rew95xTJJpKKfkZ1HNRwnul0EkEABrjTbF9
 aJkQx+CbNENLAcOY0WVW/aagAHgsNIh4BNI5P7tDMdtDY7S5RzArojD23Mfvk/RE7+7fAHGmBqZ
 Bt5iXImjHy1a0ocbMvhjpETTeVhwcqPxeZr6coTbTATeJ60V4yTh2sCdWiFg5Nf30rlvapIZ36X
 cYR2aWvAu9eJeVSeL3zPRg/tBjHKboF38giMgu/9nYZGUcZdy4HSQsXrqyFD9iMHhhQ5kKhs/bB
 je1ChK/suOLCi7b26eqqk5JW0CbcO87sF0L/qx6m3p8NQ0+APT0i/80=
X-Received: by 2002:a05:693c:41dc:10b0:38c:6400:f717 with SMTP id
 5a478bee46e88-38c6400f907mr1079236eec.6.1797937657181; 
 Tue, 22 Dec 2026 03:07:37 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:36 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 44/52] accel/tcg: Merge CPUState.{break,watch}point_hit
Date: Tue, 22 Dec 2026 22:01:27 +1100
Message-ID: <20261222110135.3769238-45-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1336.google.com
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

Merge and name bp_wp_hit.  Now that all targets have been converted to
use debug_excp_handler hit argument, we only need one pointer to an
outstanding debug event, and we can clear that event before calling
debug_excp_handler.  More, we don't need to keep BP_WATCHPOINT_HIT
clear for all other watchpoints.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h               |  3 +-
 accel/tcg/cpu-exec.c                | 25 +++------------
 accel/tcg/watchpoint.c              |  4 +--
 gdbstub/system.c                    | 47 +++++++++++++++--------------
 target/arm/hvf/hvf.c                |  5 ++-
 target/arm/kvm.c                    |  2 +-
 target/arm/tcg/debug.c              |  2 --
 target/i386/kvm/kvm.c               |  4 +--
 target/i386/tcg/system/bpt_helper.c | 19 +++++-------
 target/ppc/kvm.c                    |  2 +-
 target/ppc/tcg-excp_helper.c        |  1 -
 target/riscv/tcg/debug.c            |  1 -
 target/s390x/kvm/kvm.c              |  2 +-
 target/s390x/tcg/debug.c            |  2 --
 target/xtensa/helper.c              |  1 -
 15 files changed, 46 insertions(+), 74 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 01af20843f..7763bab6aa 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -538,8 +538,7 @@ struct CPUState {
 
     /* gdbstub and target (both system only) watchpoints */
     IntervalTreeRoot watchpoints;
-    CPUBreakpoint *watchpoint_hit;
-    CPUBreakpoint *breakpoint_hit; /* system only */
+    CPUBreakpoint *bp_wp_hit;
 
     void *opaque;
 
diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index f12a352562..f258e33c3b 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -367,7 +367,7 @@ static bool check_for_breakpoints_slow(CPUState *cpu, vaddr pc,
     bp->hitlast = pc;
     bp->hitattrs = MEMTXATTRS_UNSPECIFIED;
 #ifndef CONFIG_USER_ONLY
-    cpu->breakpoint_hit = bp;
+    cpu->bp_wp_hit = bp;
 #endif
     cpu->exception_index = EXCP_DEBUG;
     return true;
@@ -693,27 +693,10 @@ static bool cpu_poll_while_halted(CPUState *cpu)
 
 static void cpu_handle_debug_exception(CPUState *cpu)
 {
-    CPUBreakpoint *hit = cpu->watchpoint_hit;
+    CPUBreakpoint *hit = cpu->bp_wp_hit;
 
-    if (hit) {
-        IntervalTreeNode *n;
-
-        for (n = interval_tree_iter_first(&cpu->watchpoints, 0, -1); n;
-             n = interval_tree_iter_next(n, 0, -1)) {
-            CPUBreakpoint *wp = container_of(n, CPUBreakpoint, itree);
-            if (wp != hit) {
-                wp->flags &= ~BP_WATCHPOINT_HIT;
-            }
-        }
-    } else {
-        hit = cpu->breakpoint_hit;
-        if (!hit) {
-            return;
-        }
-        cpu->breakpoint_hit = NULL;
-    }
-
-    if (hit->flags & BP_CPU) {
+    if (hit && hit->flags & BP_CPU) {
+        cpu->bp_wp_hit = NULL;
         cpu->cc->tcg_ops->debug_excp_handler(cpu, hit);
     }
 }
diff --git a/accel/tcg/watchpoint.c b/accel/tcg/watchpoint.c
index bf4c46c393..f96ffc018d 100644
--- a/accel/tcg/watchpoint.c
+++ b/accel/tcg/watchpoint.c
@@ -56,7 +56,7 @@ void cpu_check_watchpoint(CPUState *cpu, vaddr addr, vaddr len,
     bool have_cpu_wp = false;
 
     assert(tcg_enabled());
-    if (cpu->watchpoint_hit) {
+    if (cpu->bp_wp_hit) {
         /*
          * We re-entered the check after replacing the TB.
          * Now raise the debug interrupt so that it will
@@ -146,7 +146,7 @@ void cpu_check_watchpoint(CPUState *cpu, vaddr addr, vaddr len,
         return;
     }
 
-    cpu->watchpoint_hit = found_wp;
+    cpu->bp_wp_hit = found_wp;
 
     /* This call also restores vCPU state */
     tb_check_watchpoint(cpu, ra);
diff --git a/gdbstub/system.c b/gdbstub/system.c
index d122fc4450..a92ed1140c 100644
--- a/gdbstub/system.c
+++ b/gdbstub/system.c
@@ -150,32 +150,35 @@ static void gdb_vm_state_change(void *opaque, bool running, RunState state)
 
     switch (state) {
     case RUN_STATE_DEBUG:
-        if (cpu->watchpoint_hit) {
-            const char *type;
+        {
+            CPUBreakpoint *hit = cpu->bp_wp_hit;
 
-            switch (cpu->watchpoint_hit->flags & BP_MEM_ACCESS) {
-            case BP_MEM_READ:
-                type = "r";
-                break;
-            case BP_MEM_ACCESS:
-                type = "a";
-                break;
-            default:
-                type = "";
-                break;
+            if (hit) {
+                unsigned watch = hit->flags & BP_MEM_ACCESS;
+
+                cpu->bp_wp_hit = NULL;
+
+                if (watch) {
+                    static const char hit_type[4][2] = {
+                        [BP_MEM_READ] = "r",
+                        [BP_MEM_WRITE] = "",
+                        [BP_MEM_ACCESS] = "a",
+                    };
+                    const char *type = hit_type[watch];
+
+                    trace_gdbstub_hit_watchpoint(type, gdb_get_cpu_index(cpu),
+                                                 hit->hitaddr);
+                    g_string_printf(buf, "T%02xthread:%s;%swatch:%"
+                                    VADDR_PRIx ";",
+                                    GDB_SIGNAL_TRAP, tid->str, type,
+                                    hit->hitaddr);
+                    goto send_packet;
+                }
+                /* else breakpoint */
             }
-            trace_gdbstub_hit_watchpoint(type,
-                                         gdb_get_cpu_index(cpu),
-                                         cpu->watchpoint_hit->hitaddr);
-            g_string_printf(buf, "T%02xthread:%s;%swatch:%" VADDR_PRIx ";",
-                            GDB_SIGNAL_TRAP, tid->str, type,
-                            cpu->watchpoint_hit->hitaddr);
-            cpu->watchpoint_hit = NULL;
-            goto send_packet;
-        } else {
             trace_gdbstub_hit_break();
+            ret = GDB_SIGNAL_TRAP;
         }
-        ret = GDB_SIGNAL_TRAP;
         break;
     case RUN_STATE_PAUSED:
         trace_gdbstub_hit_paused();
diff --git a/target/arm/hvf/hvf.c b/target/arm/hvf/hvf.c
index 54534a0eec..a746762eb2 100644
--- a/target/arm/hvf/hvf.c
+++ b/target/arm/hvf/hvf.c
@@ -2392,13 +2392,12 @@ static int hvf_handle_exception(CPUState *cpu, hv_vcpu_exit_exception_t *excp)
 
         cpu_synchronize_state(cpu);
 
-        CPUBreakpoint *wp =
-            find_hw_watchpoint(cpu, excp->virtual_address);
+        CPUBreakpoint *wp = find_hw_watchpoint(cpu, excp->virtual_address);
         if (!wp) {
             error_report("EXCP_DEBUG but unknown hw watchpoint");
         }
         wp->hitaddr = excp->virtual_address;
-        cpu->watchpoint_hit = wp;
+        cpu->bp_wp_hit = wp;
         break;
     }
     case EC_DATAABORT: {
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 827b631d28..5e647d6fdb 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -1588,7 +1588,7 @@ static bool kvm_arm_handle_debug(ARMCPU *cpu,
         CPUBreakpoint *wp = find_hw_watchpoint(cs, debug_exit->far);
         if (wp) {
             wp->hitaddr = debug_exit->far;
-            cs->watchpoint_hit = wp;
+            cs->bp_wp_hit = wp;
             return true;
         }
         break;
diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index ca9380e395..d705f7aef2 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -429,8 +429,6 @@ void arm_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
         syndrome = syn_watchpoint(0, 0, wnr);
         excp = EXCP_DATA_ABORT;
 
-        cs->watchpoint_hit = NULL;
-
         env->exception.vaddress = hit->hitaddr;
     } else {
         syndrome = syn_breakpoint(0);
diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index db2bcf3d0d..8463477ef3 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -6287,13 +6287,13 @@ static int kvm_handle_debug(X86CPU *cpu,
                         break;
                     case 0x1:
                         ret = EXCP_DEBUG;
-                        cs->watchpoint_hit = &hw_watchpoint;
+                        cs->bp_wp_hit = &hw_watchpoint;
                         hw_watchpoint.hitaddr = hw_breakpoint[n].addr;
                         hw_watchpoint.flags = BP_MEM_WRITE;
                         break;
                     case 0x3:
                         ret = EXCP_DEBUG;
-                        cs->watchpoint_hit = &hw_watchpoint;
+                        cs->bp_wp_hit = &hw_watchpoint;
                         hw_watchpoint.hitaddr = hw_breakpoint[n].addr;
                         hw_watchpoint.flags = BP_MEM_ACCESS;
                         break;
diff --git a/target/i386/tcg/system/bpt_helper.c b/target/i386/tcg/system/bpt_helper.c
index aa1c4a1031..68e3734d31 100644
--- a/target/i386/tcg/system/bpt_helper.c
+++ b/target/i386/tcg/system/bpt_helper.c
@@ -199,18 +199,13 @@ void breakpoint_handler(CPUState *cs, CPUBreakpoint *hit)
     X86CPU *cpu = X86_CPU(cs);
     CPUX86State *env = &cpu->env;
 
-    if (hit->flags & BP_MEM_ACCESS) {
-        /* watchpoint */
-        cs->watchpoint_hit = NULL;
-
-        /*
-         * FIXME: #DB should be delayed by one instruction if
-         * INHIBIT_IRQ is set (STI cannot trigger a watchpoint).
-         * The delayed #DB should also fuse with one generated
-         * by ICEBP (aka INT1).
-         */
-    }
-    /* else breakpoint */
+    /*
+     * For watchpoints:
+     * FIXME: #DB should be delayed by one instruction if
+     * INHIBIT_IRQ is set (STI cannot trigger a watchpoint).
+     * The delayed #DB should also fuse with one generated
+     * by ICEBP (aka INT1).
+     */
 
     env->dr[6] = check_hw_breakpoints(env, hit);
     raise_exception(env, EXCP01_DB);
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index 93db0576cb..831ae443f0 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -1596,7 +1596,7 @@ static int kvm_handle_hw_breakpoint(CPUState *cs,
             n = find_hw_watchpoint(arch_info->address, &flag);
             if (n >= 0) {
                 handle = DEBUG_RETURN_GDB;
-                cs->watchpoint_hit = &hw_watchpoint;
+                cs->bp_wp_hit = &hw_watchpoint;
                 hw_watchpoint.hitaddr = arch_info->address;
                 hw_watchpoint.flags = flag;
             }
diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
index a2288bb625..c8f3337243 100644
--- a/target/ppc/tcg-excp_helper.c
+++ b/target/ppc/tcg-excp_helper.c
@@ -318,7 +318,6 @@ void ppc_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
         /* watchpoint */
         env->spr[SPR_DAR] = hit->hitaddr;
         env->spr[SPR_DSISR] = PPC_BIT(41);
-        cs->watchpoint_hit = NULL;
         raise_exception(env, POWERPC_EXCP_DSI);
     } else {
         /* breakpoint */
diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index 1886fa2d97..3009f5e693 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1019,7 +1019,6 @@ void riscv_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
     CPURISCVState *env = &cpu->env;
 
     env->badaddr = hit->hitaddr;
-    cs->watchpoint_hit = NULL;
     do_trigger_action(env, DBG_ACTION_BP);
 }
 
diff --git a/target/s390x/kvm/kvm.c b/target/s390x/kvm/kvm.c
index 622c72ce03..86dda7229c 100644
--- a/target/s390x/kvm/kvm.c
+++ b/target/s390x/kvm/kvm.c
@@ -1889,7 +1889,7 @@ static int kvm_arch_handle_debug_exit(S390CPU *cpu)
     switch (arch_info->type) {
     case KVM_HW_WP_WRITE:
         if (find_hw_breakpoint(arch_info->addr, -1, arch_info->type)) {
-            cs->watchpoint_hit = &hw_watchpoint;
+            cs->bp_wp_hit = &hw_watchpoint;
             hw_watchpoint.hitaddr = arch_info->addr;
             hw_watchpoint.flags = BP_MEM_WRITE;
             ret = EXCP_DEBUG;
diff --git a/target/s390x/tcg/debug.c b/target/s390x/tcg/debug.c
index f89d4566a1..2dd1aa66d7 100644
--- a/target/s390x/tcg/debug.c
+++ b/target/s390x/tcg/debug.c
@@ -62,8 +62,6 @@ void s390x_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
          * bit set.  We have no way to detect that with the current
          * watchpoint code.
          */
-        cs->watchpoint_hit = NULL;
-
         env->per_address = env->psw.addr;
         env->per_perc_atmid |= PER_CODE_EVENT_STORE | get_per_atmid(env);
         /*
diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index c3b271e657..f66d0bff04 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -214,7 +214,6 @@ void xtensa_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
 
     if (hit->flags & BP_MEM_ACCESS) {
         /* watchpoint */
-        cs->watchpoint_hit = NULL;
         cause = DEBUGCAUSE_DB | (hit->id << DEBUGCAUSE_DBNUM_SHIFT);
     } else {
         /* breakpoint */
-- 
2.53.0


