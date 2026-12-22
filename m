Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC55606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bYZ/d1H+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxe6-0003PG-7I; Tue, 22 Dec 2026 06:03:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdw-0002rx-3K
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:56 -0500
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdn-0000Ru-RO
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:02:55 -0500
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-1b5cd9b3131so246003c88.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:02:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937366; x=1798542166; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DDKUYfXIQSzFF5MO8Ou5sNrjuGdU+lbgOVEFCSZLnzo=;
 b=bYZ/d1H+5eyE/y72rhx2VuAP4DAj3/C6CXPmScCd/g0HOA1tAx7eXW1hH+RKtXT8Ko
 zFHmMc1lHbCi+uTKxSs1LX85136QUp6rn05TtVgZBh1GwdTvwFpzMByoW9WOAkNR4YYW
 pgpr/s4yo5pN3JuFiLz0zXqqXQhL/e1OBkkmKrsq+tnQ6d4LAxljKvkLl1aaB97XztIU
 KHMkgIuY80pXiOkmb1iMNx4FwZIaK2Pm9TPvW9Vv5ju5WxxvSzoSTaIX5WHULxbM8H9o
 g0JaSn9i0VeX6WJbWv9YnZKBiaFQBLBTeHaFSTewT06M1joEdsmAjgZTSNyfZzsfY847
 IESw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937366; x=1798542166;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=DDKUYfXIQSzFF5MO8Ou5sNrjuGdU+lbgOVEFCSZLnzo=;
 b=tGa+EIk+r+r4hlmiIuKkw1zMwGRwDUs4HyBF18/gabMs3dl6P7ypdNxP3kf++Sj69u
 kQoFroVcHAUeRpxVh+LA03DGA8W4apsV/Tmogu2eA21Nk/NPa1zEpu5lWz2mS2cprz7f
 ZXKKHPqGP2eG6/rsNd47OVHrFAbAJp2E9CBX7s56SWDqOB9fwSJALk9CpgX9xq2FlAWz
 ITOyrk272Kk2lyT09sjA6fiQ/BMolsUYxxgJiJmYOwKtm8yV1k5e9Bw2SHW37g3EmL+t
 arQPBPaIpvoetRuHVG3rpBwissc1h2OSFjXWuJcY8/2zpC/vZlT0cL+SA2Ln3xY1Op+n
 lXCQ==
X-Gm-Message-State: AB4q+uF7gMW2oDUHhez7MzqoR6sOWViwPGEGzs5EYK8MaC9sHdu6jQVc
 J5v8D363s2z90D2OrwbmgoRf7A3NbAGaH/IjVGD4K9sw98xSjuHaKgFSyzPjmAXc9hwBOrKbmHp
 r3yKU26E=
X-Gm-Gg: AZFdTZdyJzWLIj1L7p2zErqAf3q6ixHrTIbZbgSN9/1/vhaOQhqxYW+vcl0dc+1tIvC
 ChExo2b3y+VJZlHKx46yqTSmtXfnj5i1Ap3dofOlfdAXgfwypJUFh3OndLXi55qlFCikXCBiHXx
 OaMFfo2R/l+4ZtMCg8S3W1ck7eJ1MYIXkHUojXQOz634fdeSn5VITKt7iECN+kqDWSc+oPPyHX8
 7KAOySPqtTrBh/YdBytd86qLXv6K5YKSKjtV/JTv8Gc3L5Abbe0njRKlIcxWdXoXab/Q5KL790B
 oLbx93DTDyXZDCQmER7YtXVtSNH+A+Ow0WnjGJGXLuS1kZQAtpox0QiY9HvfcEv1vP5QyAT1jP7
 q7ZwCd21U4pyL8aInR3IZHmamTYweeUAvvtc5aFcdp0FEmd0ewPawT7TqKvbHuvNKvpPkuuHugt
 AzNg/54VZXRTOmqhZUFf93zquyhTx514L14MO+y1S8t7kFQ6ZIxZsPvFQ8QtrDirr8oommKieZw
 a4VFEYnz9nmdVIiIpRdUysLQyiExabMPHK05W9/1oTZSfVbYTweBeqj0uHfQdj8lCaod4Yyt0IV
 pJLfNnASh7qnkfW2goaqYh/HXhiQQVeLf8zMPDI4K7lk9RrPayCPZ/XVuT1lemlioMRnbMd282P
 5
X-Received: by 2002:a05:693c:2397:10b0:38a:bc08:b9fd with SMTP id
 5a478bee46e88-38ad4ac6d65mr2824297eec.10.1797937365838; 
 Tue, 22 Dec 2026 03:02:45 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:45 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 16/52] cpu: Use interval-tree for CPUBreakpoint
Date: Tue, 22 Dec 2026 22:00:59 +1100
Message-ID: <20261222110135.3769238-17-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1229;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x1229.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Use a balanced binary tree rather than a simple list for breakpoints.
Using an interval tree makes it easy to probe for all breakpoints on
a virtual page.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/breakpoint.h   |  4 +--
 include/hw/core/cpu.h       |  3 +-
 accel/tcg/cpu-exec.c        | 58 +++++++++++++++++++++----------------
 accel/whpx/whpx-common.c    |  9 +++---
 cpu-common.c                | 46 +++++++++++++++--------------
 hw/core/cpu-common.c        |  1 -
 linux-user/main.c           | 14 ++++++---
 target/i386/whpx/whpx-all.c | 15 +++++-----
 8 files changed, 84 insertions(+), 66 deletions(-)

diff --git a/include/exec/breakpoint.h b/include/exec/breakpoint.h
index 6da8a007df..bb7cbc626d 100644
--- a/include/exec/breakpoint.h
+++ b/include/exec/breakpoint.h
@@ -8,6 +8,7 @@
 #ifndef EXEC_BREAKPOINT_H
 #define EXEC_BREAKPOINT_H
 
+#include "qemu/interval-tree.h"
 #include "qemu/queue.h"
 #include "exec/vaddr.h"
 #include "exec/memattrs.h"
@@ -29,10 +30,9 @@ typedef uint32_t BreakpointFlags;
 #define BP_WATCHPOINT_HIT       (BP_MEM_ACCESS << BP_HIT_SHIFT)
 
 struct CPUBreakpoint {
-    vaddr pc;
+    IntervalTreeNode itree;     /* start == last == pc */
     BreakpointFlags flags;
     unsigned id;
-    QTAILQ_ENTRY(CPUBreakpoint) entry;
 };
 
 struct CPUWatchpoint {
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index a3c00de9f4..085d5536cc 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -30,6 +30,7 @@
 #include "qapi/qapi-types-machine.h"
 #include "qapi/qapi-types-run-state.h"
 #include "qemu/bitmap.h"
+#include "qemu/interval-tree.h"
 #include "qemu/rcu_queue.h"
 #include "qemu/queue.h"
 #include "qemu/lockcnt.h"
@@ -533,7 +534,7 @@ struct CPUState {
     QTAILQ_ENTRY(CPUState) node;
 
     /* gdbstub (user & system) and target (system) breakpoints */
-    QTAILQ_HEAD(, CPUBreakpoint) breakpoints;
+    IntervalTreeRoot breakpoints;
 
     /* gdbstub and target (both system only) watchpoints */
     QTAILQ_HEAD(, CPUWatchpoint) watchpoints;
diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 7c947628e3..07fe08e37d 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -296,8 +296,8 @@ static void log_cpu_exec(vaddr pc, CPUState *cpu,
 static bool check_for_breakpoints_slow(CPUState *cpu, vaddr pc,
                                        uint32_t *cflags)
 {
+    IntervalTreeNode *n;
     CPUBreakpoint *bp;
-    bool match_page = false;
 
     /*
      * Singlestep overrides breakpoints.
@@ -312,33 +312,34 @@ static bool check_for_breakpoints_slow(CPUState *cpu, vaddr pc,
         return false;
     }
 
-    QTAILQ_FOREACH(bp, &cpu->breakpoints, entry) {
-        /*
-         * If we have an exact pc match, trigger the breakpoint.
-         * Otherwise, note matches within the page.
-         */
-        if (pc == bp->pc) {
-            bool match_bp = false;
-
-            if (bp->flags & BP_GDB) {
-                match_bp = true;
-            } else if (bp->flags & BP_CPU) {
+    n = interval_tree_iter_first(&cpu->breakpoints, pc, pc);
+    if (n) {
 #ifdef CONFIG_USER_ONLY
-                g_assert_not_reached();
+        bp = container_of(n, CPUBreakpoint, itree);
+        assert(bp->flags & BP_GDB);
+        goto found;
 #else
-                const TCGCPUOps *tcg_ops = cpu->cc->tcg_ops;
-                assert(tcg_ops->debug_check_breakpoint);
-                match_bp = tcg_ops->debug_check_breakpoint(cpu, bp);
-#endif
+        /* Prefer GDB breakpoint over architectural breakpoint. */
+        do {
+            bp = container_of(n, CPUBreakpoint, itree);
+            if (bp->flags & BP_GDB) {
+                goto found;
             }
+            n = interval_tree_iter_next(n, pc, pc);
+        } while (n);
 
-            if (match_bp) {
-                cpu->exception_index = EXCP_DEBUG;
-                return true;
+        const TCGCPUOps *tcg_ops = cpu->cc->tcg_ops;
+        assert(tcg_ops->debug_check_breakpoint);
+
+        for (n = interval_tree_iter_first(&cpu->breakpoints, pc, pc); n;
+             n = interval_tree_iter_next(n, pc, pc)) {
+            bp = container_of(n, CPUBreakpoint, itree);
+            if ((bp->flags & BP_CPU) &&
+                tcg_ops->debug_check_breakpoint(cpu, bp)) {
+                goto found;
             }
-        } else if (((pc ^ bp->pc) & TARGET_PAGE_MASK) == 0) {
-            match_page = true;
         }
+#endif
     }
 
     /*
@@ -353,17 +354,24 @@ static bool check_for_breakpoints_slow(CPUState *cpu, vaddr pc,
      * invalidated, nor would any TB need to be invalidated as
      * breakpoints are removed.
      */
-    if (match_page) {
+    n = interval_tree_iter_first(&cpu->breakpoints,
+                                 pc & TARGET_PAGE_MASK,
+                                 pc | ~TARGET_PAGE_MASK);
+    if (n) {
         *cflags = (*cflags & ~CF_COUNT_MASK) | CF_NO_GOTO_TB | CF_BP_PAGE | 1;
     }
     return false;
+
+ found:
+    cpu->exception_index = EXCP_DEBUG;
+    return true;
 }
 
 static inline bool check_for_breakpoints(CPUState *cpu, vaddr pc,
                                          uint32_t *cflags)
 {
-    return unlikely(!QTAILQ_EMPTY(&cpu->breakpoints)) &&
-        check_for_breakpoints_slow(cpu, pc, cflags);
+    return unlikely(!interval_tree_is_empty(&cpu->breakpoints)) &&
+           check_for_breakpoints_slow(cpu, pc, cflags);
 }
 
 /**
diff --git a/accel/whpx/whpx-common.c b/accel/whpx/whpx-common.c
index 20c684638b..a3bbb5421e 100644
--- a/accel/whpx/whpx-common.c
+++ b/accel/whpx/whpx-common.c
@@ -114,16 +114,17 @@ int whpx_first_vcpu_starting(CPUState *cpu)
 
     g_assert(bql_locked());
 
-    if (!QTAILQ_EMPTY(&cpu->breakpoints) ||
+    if (!interval_tree_is_empty(&cpu->breakpoints) ||
             (whpx->breakpoints.breakpoints &&
              whpx->breakpoints.breakpoints->used)) {
-        CPUBreakpoint *bp;
+        IntervalTreeNode *n;
         int i = 0;
         bool update_pending = false;
 
-        QTAILQ_FOREACH(bp, &cpu->breakpoints, entry) {
+        for (n = interval_tree_iter_first(&cpu->breakpoints, 0, -1); n;
+             n = interval_tree_iter_next(n, 0, -1)) {
             if (i >= whpx->breakpoints.original_address_count ||
-                bp->pc != whpx->breakpoints.original_addresses[i]) {
+                n->start != whpx->breakpoints.original_addresses[i]) {
                 update_pending = true;
             }
 
diff --git a/cpu-common.c b/cpu-common.c
index 9476bb612a..0287022de4 100644
--- a/cpu-common.c
+++ b/cpu-common.c
@@ -392,13 +392,13 @@ void process_queued_cpu_work(CPUState *cpu)
 /* Return true if PC matches an installed breakpoint.  */
 bool cpu_breakpoint_test(CPUState *cpu, vaddr pc, BreakpointFlags mask)
 {
-    CPUBreakpoint *bp;
+    IntervalTreeNode *n;
 
-    if (unlikely(!QTAILQ_EMPTY(&cpu->breakpoints))) {
-        QTAILQ_FOREACH(bp, &cpu->breakpoints, entry) {
-            if (bp->pc == pc && (bp->flags & mask)) {
-                return true;
-            }
+    for (n = interval_tree_iter_first(&cpu->breakpoints, pc, pc); n;
+         n = interval_tree_iter_next(n, pc, pc)) {
+        CPUBreakpoint *bp = container_of(n, CPUBreakpoint, itree);
+        if (bp->flags & mask) {
+            return true;
         }
     }
     return false;
@@ -414,18 +414,14 @@ int cpu_breakpoint_insert(CPUState *cpu, vaddr pc, BreakpointFlags flags,
         pc = cpu->cc->gdb_adjust_breakpoint(cpu, pc);
     }
 
-    bp = g_malloc(sizeof(*bp));
+    bp = g_new0(CPUBreakpoint, 1);
 
-    bp->pc = pc;
+    bp->itree.start = pc;
+    bp->itree.last = pc;
     bp->flags = flags;
     bp->id = id;
 
-    /* keep all GDB-injected breakpoints in front */
-    if (flags & BP_GDB) {
-        QTAILQ_INSERT_HEAD(&cpu->breakpoints, bp, entry);
-    } else {
-        QTAILQ_INSERT_TAIL(&cpu->breakpoints, bp, entry);
-    }
+    interval_tree_insert(&bp->itree, &cpu->breakpoints);
 
     if (breakpoint) {
         *breakpoint = bp;
@@ -438,36 +434,42 @@ int cpu_breakpoint_insert(CPUState *cpu, vaddr pc, BreakpointFlags flags,
 /* Remove a specific breakpoint.  */
 int cpu_breakpoint_remove(CPUState *cpu, vaddr pc, BreakpointFlags flags)
 {
-    CPUBreakpoint *bp;
+    IntervalTreeNode *n;
 
     if (cpu->cc->gdb_adjust_breakpoint) {
         pc = cpu->cc->gdb_adjust_breakpoint(cpu, pc);
     }
 
-    QTAILQ_FOREACH(bp, &cpu->breakpoints, entry) {
-        if (bp->pc == pc && bp->flags == flags) {
+    for (n = interval_tree_iter_first(&cpu->breakpoints, pc, pc); n;
+         n = interval_tree_iter_next(n, pc, pc)) {
+        CPUBreakpoint *bp = container_of(n, CPUBreakpoint, itree);
+        if (bp->flags == flags) {
             cpu_breakpoint_remove_by_ref(cpu, bp);
             return 0;
         }
     }
+
     return -ENOENT;
 }
 
 /* Remove a specific breakpoint by reference.  */
 void cpu_breakpoint_remove_by_ref(CPUState *cpu, CPUBreakpoint *bp)
 {
-    QTAILQ_REMOVE(&cpu->breakpoints, bp, entry);
-
-    trace_breakpoint_remove(cpu->cpu_index, bp->pc, bp->flags);
+    interval_tree_remove(&bp->itree, &cpu->breakpoints);
+    trace_breakpoint_remove(cpu->cpu_index, bp->itree.start, bp->flags);
     g_free(bp);
 }
 
 /* Remove all matching breakpoints. */
 void cpu_breakpoint_remove_all(CPUState *cpu, BreakpointFlags mask)
 {
-    CPUBreakpoint *bp, *next;
+    IntervalTreeNode *n;
 
-    QTAILQ_FOREACH_SAFE(bp, &cpu->breakpoints, entry, next) {
+    n = interval_tree_iter_first(&cpu->breakpoints, 0, -1);
+    while (n) {
+        CPUBreakpoint *bp = container_of(n, CPUBreakpoint, itree);
+
+        n = interval_tree_iter_next(n, 0, -1);
         if (bp->flags & mask) {
             cpu_breakpoint_remove_by_ref(cpu, bp);
         }
diff --git a/hw/core/cpu-common.c b/hw/core/cpu-common.c
index 4f4c87f33a..e129a8476c 100644
--- a/hw/core/cpu-common.c
+++ b/hw/core/cpu-common.c
@@ -304,7 +304,6 @@ static void cpu_common_initfn(Object *obj)
     qemu_mutex_init(&cpu->work_mutex);
     qemu_lockcnt_init(&cpu->in_ioctl_lock);
     QSIMPLEQ_INIT(&cpu->work_list);
-    QTAILQ_INIT(&cpu->breakpoints);
     QTAILQ_INIT(&cpu->watchpoints);
 
     cpu_exec_init(cpu);
diff --git a/linux-user/main.c b/linux-user/main.c
index 33884e925b..07c4930c29 100644
--- a/linux-user/main.c
+++ b/linux-user/main.c
@@ -237,7 +237,6 @@ CPUArchState *cpu_copy(CPUArchState *env)
     CPUState *cpu = env_cpu(env);
     CPUState *new_cpu = cpu_create(cpu_type);
     CPUArchState *new_env = cpu_env(new_cpu);
-    CPUBreakpoint *bp;
 
     /* Reset non arch specific state */
     cpu_reset(new_cpu);
@@ -256,9 +255,16 @@ CPUArchState *cpu_copy(CPUArchState *env)
     /* Clone all break/watchpoints.
        Note: Once we support ptrace with hw-debug register access, make sure
        BP_CPU break/watchpoints are handled correctly on clone. */
-    QTAILQ_INIT(&new_cpu->breakpoints);
-    QTAILQ_FOREACH(bp, &cpu->breakpoints, entry) {
-        cpu_breakpoint_insert(new_cpu, bp->pc, bp->flags, 0, NULL);
+    if (!interval_tree_is_empty(&cpu->breakpoints)) {
+        IntervalTreeNode *n;
+
+        memset(&new_cpu->breakpoints, 0, sizeof(new_cpu->breakpoints));
+        for (n = interval_tree_iter_first(&cpu->breakpoints, 0, -1); n;
+             n = interval_tree_iter_next(n, 0, -1)) {
+            CPUBreakpoint *bp = container_of(n, CPUBreakpoint, itree);
+            cpu_breakpoint_insert(new_cpu, bp->itree.start,
+                                  bp->flags, bp->id, NULL);
+        }
     }
 
     return new_env;
diff --git a/target/i386/whpx/whpx-all.c b/target/i386/whpx/whpx-all.c
index 1c868a010e..28a7d603ac 100644
--- a/target/i386/whpx/whpx-all.c
+++ b/target/i386/whpx/whpx-all.c
@@ -1799,8 +1799,8 @@ void whpx_translate_cpu_breakpoints(
     CPUState *cpu,
     int cpu_breakpoint_count)
 {
-    CPUBreakpoint *bp;
     int cpu_bp_index = 0;
+    IntervalTreeNode *n;
 
     breakpoints->original_addresses =
         g_renew(vaddr, breakpoints->original_addresses, cpu_breakpoint_count);
@@ -1832,14 +1832,15 @@ void whpx_translate_cpu_breakpoints(
     }
 
     /* 2. Map all CPU breakpoints to WHPX breakpoints */
-    QTAILQ_FOREACH(bp, &cpu->breakpoints, entry) {
-        int i;
+    for (n = interval_tree_iter_first(&cpu->breakpoints, 0, -1); n;
+         n = interval_tree_iter_next(n, 0, -1)) {
+        vaddr pc = n->start;
         bool found = false;
 
         /* This will be used to detect changed CPU breakpoints later. */
-        breakpoints->original_addresses[cpu_bp_index++] = bp->pc;
+        breakpoints->original_addresses[cpu_bp_index++] = pc;
 
-        for (i = 0; i < new_breakpoints->used; i++) {
+        for (int i = 0; i < new_breakpoints->used; i++) {
             /*
              * WARNING: This loop has O(N^2) complexity, where N is the
              * number of breakpoints. It should not be a bottleneck in
@@ -1849,7 +1850,7 @@ void whpx_translate_cpu_breakpoints(
              * high-level breakpoint objects in a tree or hash map.
              */
 
-            if (new_breakpoints->data[i].address == bp->pc) {
+            if (new_breakpoints->data[i].address == pc) {
                 /* There was already a breakpoint at this address. */
                 if (new_breakpoints->data[i].state == WHPX_BP_CLEAR_PENDING) {
                     new_breakpoints->data[i].state = WHPX_BP_SET;
@@ -1864,7 +1865,7 @@ void whpx_translate_cpu_breakpoints(
 
         if (!found && new_breakpoints->used < new_breakpoints->allocated) {
             /* No WHPX breakpoint at this address. Create one. */
-            new_breakpoints->data[new_breakpoints->used].address = bp->pc;
+            new_breakpoints->data[new_breakpoints->used].address = pc;
             new_breakpoints->data[new_breakpoints->used].state =
                 WHPX_BP_SET_PENDING;
             new_breakpoints->used++;
-- 
2.53.0


