Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9262606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L0xf7x8E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYd-0006oR-Tr; Sat, 02 Jan 2027 04:37:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYU-0006Rx-KM
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:44 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYQ-00044A-3L
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:40 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so17295068eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882655; x=1799487455;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ip1K5qRuQdsYqDFah7FzXhNJ/g3iK3yHJRDNEegXABU=;
 b=L0xf7x8ErsIdDzxP+fIqtfIu7y+9q5HA+/vOMi5vO4zyToh0mFtztEZSIIH4x35lDJ
 sMNu9T7DJ948wuro1976fDCmP62uzVIftn0vMwm6p9t405FzzrlRPGtEBH40lPjU70lv
 x4DiCQh4zG8mEtjcRecxSsugRx/gqEbPeqK26yoXGd+jMoLBdwOJWrQt+WWbquiGVYFr
 gD+KHE0Kf31TN9Q7cxeLkwqezz5VRtvxq5SQvfxI7R1P3+z4lS/epHKE+i0I3skWLvAf
 bKh2Atga8T2QlowpU3mOZ9CWQyzyv2TZijhBRwSzSeHb8PTa8nKKqwragaTbYn6y2tSC
 i1Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882655; x=1799487455;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ip1K5qRuQdsYqDFah7FzXhNJ/g3iK3yHJRDNEegXABU=;
 b=OSeWD0X5ssMA+bxopqbPzf6+2XVSnMTpr6jjxMAp9zroBfcbtLxsMIWy+Ghmes9TQJ
 EQpXO2SZc+yxKE1yOH0Whn1ymNcLmbJzgKDV1DSUqJRnE7cEfexUifUvII2X9NIFthRk
 2hTb/ZMEsh4UZjjB2mljvjOGX8BGxdMBKwzPeJW0+cCkCcobx4v/Aa7jImXhGGWwgcD9
 JF93y49zTBxTgtwgyKoeUFJUzDac0Wf3QMckZZvTzq19C/YLp5C4zXeYEj2MgKUxdiq1
 P133xR9HdO5O/g1vUCWKi4IGZdAapr+YXFoFDvnuqlxhwGkk7H+GFRtaHfFYCDsaeMFs
 yyWA==
X-Gm-Message-State: AB4q+uHrlSJ8fzonoM0af1zCXRYvsWZplJFqIi2lLkwOyzlFd2ilERu6
 upymU3CzPxItj3h2BrkLwc9l7tu2VwHu7Z3LhKixMtYYNhHRvNRmvVNbe45llGvhJeZyngncIYd
 w6e3EMAc=
X-Gm-Gg: AZFdTZegLvjcnPOPlPTxjUUpEKPNy3AL48iY/HPvUX9iDJqZe7P12BakNvism7kJCyr
 9kBJX3UKej7NWoHAXAUn3+DIfEaoQw8MgVw4mFiwtMujUv1+0bt3QpeeYg4fdIvzDRy3o6zjTV8
 yWv5CdG1fH9M6+Za4r3iboFcEXaSL7rhoyOF/jEho9xU7+3emPweYnABJT3A9O+DZ5tA39p6ny0
 j7y7tfGHnlbp/4Beben3z34ZY7Q5K6GQvsGi/AO5o7JN3JBgZWiT4K52wbpcm2N2pwT6lNFSxkQ
 b8zV4ht35iUvVD2PRj/dH+PQcf9CoCR+y/69s6J9K+Kfz19wOjue9mOIQ/Fz0DZyEuadJT8Yc1R
 dzpCkom699eBR/8eKCnhXKVLUZb8s4n/ILC5N1x9hvrL0dhioo3Tl0JVJcE1J7sZ8l1Ik9WGJD8
 LYuzjU99L9xzxywX8FDdOQruQpFxKYpFJem9PyJDlpjqL/YBLoAiOfcEBFD53rq8KN4krPQEZb6
 Q5Tne1107SeB9puPDJj1wXV76bpwpuURS3/Cf1E+VqzQYWyx36alJTExTwFrjlGob/drXzNbsuA
 x58lonmZUgyBpMjlez3EiF1oL0A3J82HzxVrl4QU/KGOeCXDMHaRTDg=
X-Received: by 2002:a05:7300:c8a:b0:38a:b1c1:9bb2 with SMTP id
 5a478bee46e88-38b278f580cmr54962649eec.25.1798882654834; 
 Sat, 02 Jan 2027 01:37:34 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:34 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 40/88] accel/tcg: Move watchpoint/notdirty handling to
 probe_access_internal
Date: Sat,  2 Jan 2027 20:32:11 +1100
Message-ID: <20270102093259.2313570-41-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1329.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Richard Henderson <richard.henderson@linaro.org>

Pass a mask of flags to clean up.  Abuse TLB_FORCE_SLOW
to replace the check_mem_cbs parameter.

This consolidates some code in preparation for an api change.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 103 +++++++++++++++++----------------------------
 1 file changed, 39 insertions(+), 64 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index d15e9598d8..12c6722e68 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1203,7 +1203,7 @@ static int probe_access_internal(CPUState *cpu, vaddr addr,
                                  int fault_size, MMUAccessType access_type,
                                  int mmu_idx, bool nonfault,
                                  void **phost, CPUTLBEntryFull **pfull,
-                                 uintptr_t retaddr, bool check_mem_cbs)
+                                 uintptr_t retaddr, int cleanup_flags)
 {
     TLBLookupInput i = {
         .addr = addr,
@@ -1225,7 +1225,24 @@ static int probe_access_internal(CPUState *cpu, vaddr addr,
 
     *pfull = o.full;
     flags = o.flags;
-    if (check_mem_cbs && cpu_plugin_mem_cbs_enabled(cpu)) {
+
+    /* Handle watchpoints.  */
+    if (unlikely(flags & cleanup_flags & TLB_WATCHPOINT)) {
+        int wp_access = (access_type == MMU_DATA_STORE
+                         ? BP_MEM_WRITE : BP_MEM_READ);
+        cpu_check_watchpoint(cpu, addr, fault_size, o.full->attrs,
+                             wp_access, retaddr);
+        flags &= ~TLB_WATCHPOINT;
+    }
+
+    /* Handle clean RAM pages.  */
+    if (unlikely(flags & cleanup_flags & TLB_NOTDIRTY)) {
+        int dirtysize = fault_size == 0 ? 1 : fault_size;
+        notdirty_write(cpu, addr, dirtysize, o.full, retaddr);
+        flags &= ~TLB_NOTDIRTY;
+    }
+
+    if ((cleanup_flags & TLB_FORCE_SLOW) && cpu_plugin_mem_cbs_enabled(cpu)) {
         flags |= TLB_FORCE_SLOW;
     }
 
@@ -1239,18 +1256,9 @@ int probe_access_full(CPUArchState *env, vaddr addr, int size,
                       bool nonfault, void **phost, CPUTLBEntryFull **pfull,
                       uintptr_t retaddr)
 {
-    int flags = probe_access_internal(env_cpu(env), addr, size, access_type,
-                                      mmu_idx, nonfault, phost, pfull, retaddr,
-                                      true);
-
-    /* Handle clean RAM pages.  */
-    if (unlikely(flags & TLB_NOTDIRTY)) {
-        int dirtysize = size == 0 ? 1 : size;
-        notdirty_write(env_cpu(env), addr, dirtysize, *pfull, retaddr);
-        flags &= ~TLB_NOTDIRTY;
-    }
-
-    return flags;
+    return probe_access_internal(env_cpu(env), addr, size, access_type,
+                                 mmu_idx, nonfault, phost, pfull, retaddr,
+                                 TLB_NOTDIRTY | TLB_FORCE_SLOW);
 }
 
 int probe_access_full_mmu(CPUArchState *env, vaddr addr, int size,
@@ -1264,76 +1272,43 @@ int probe_access_full_mmu(CPUArchState *env, vaddr addr, int size,
     phost = phost ? phost : &discard_phost;
     pfull = pfull ? pfull : &discard_tlb;
 
-    int flags = probe_access_internal(env_cpu(env), addr, size, access_type,
-                                      mmu_idx, true, phost, pfull, 0, false);
-
-    /* Handle clean RAM pages.  */
-    if (unlikely(flags & TLB_NOTDIRTY)) {
-        int dirtysize = size == 0 ? 1 : size;
-        notdirty_write(env_cpu(env), addr, dirtysize, *pfull, 0);
-        flags &= ~TLB_NOTDIRTY;
-    }
-
-    return flags;
+    return probe_access_internal(env_cpu(env), addr, size, access_type,
+                                 mmu_idx, true, phost, pfull, 0, TLB_NOTDIRTY);
 }
 
 int probe_access_flags(CPUArchState *env, vaddr addr, int size,
                        MMUAccessType access_type, int mmu_idx,
                        bool nonfault, void **phost, uintptr_t retaddr)
 {
-    CPUTLBEntryFull *full;
-    int flags;
+    CPUTLBEntryFull *discard_full;
 
     g_assert(-(addr | TARGET_PAGE_MASK) >= size);
 
-    flags = probe_access_internal(env_cpu(env), addr, size, access_type,
-                                  mmu_idx, nonfault, phost, &full, retaddr,
-                                  true);
-
-    /* Handle clean RAM pages. */
-    if (unlikely(flags & TLB_NOTDIRTY)) {
-        int dirtysize = size == 0 ? 1 : size;
-        notdirty_write(env_cpu(env), addr, dirtysize, full, retaddr);
-        flags &= ~TLB_NOTDIRTY;
-    }
-
-    return flags;
+    return probe_access_internal(env_cpu(env), addr, size, access_type,
+                                 mmu_idx, nonfault, phost, &discard_full,
+                                 retaddr, TLB_NOTDIRTY | TLB_FORCE_SLOW);
 }
 
 void *probe_access(CPUArchState *env, vaddr addr, int size,
                    MMUAccessType access_type, int mmu_idx, uintptr_t retaddr)
 {
-    CPUTLBEntryFull *full;
+    CPUTLBEntryFull *discard_full;
+    int clean_flags;
     void *host;
-    int flags;
 
     g_assert(-(addr | TARGET_PAGE_MASK) >= size);
 
-    flags = probe_access_internal(env_cpu(env), addr, size, access_type,
-                                  mmu_idx, false, &host, &full, retaddr,
-                                  true);
-
     /* Per the interface, size == 0 merely faults the access. */
-    if (size == 0) {
-        return NULL;
+    clean_flags = TLB_FORCE_SLOW;
+    if (size) {
+        clean_flags |= TLB_WATCHPOINT | TLB_NOTDIRTY;
     }
 
-    if (unlikely(flags & (TLB_NOTDIRTY | TLB_WATCHPOINT))) {
-        /* Handle watchpoints.  */
-        if (flags & TLB_WATCHPOINT) {
-            int wp_access = (access_type == MMU_DATA_STORE
-                             ? BP_MEM_WRITE : BP_MEM_READ);
-            cpu_check_watchpoint(env_cpu(env), addr, size,
-                                 full->attrs, wp_access, retaddr);
-        }
+    (void)probe_access_internal(env_cpu(env), addr, size, access_type,
+                                mmu_idx, false, &host, &discard_full,
+                                retaddr, clean_flags);
 
-        /* Handle clean RAM pages.  */
-        if (flags & TLB_NOTDIRTY) {
-            notdirty_write(env_cpu(env), addr, size, full, retaddr);
-        }
-    }
-
-    return host;
+    return size ? host : NULL;
 }
 
 void *tlb_vaddr_to_host(CPUArchState *env, vaddr addr,
@@ -1344,7 +1319,7 @@ void *tlb_vaddr_to_host(CPUArchState *env, vaddr addr,
     int flags;
 
     flags = probe_access_internal(env_cpu(env), addr, 0, access_type,
-                                  mmu_idx, true, &host, &full, 0, false);
+                                  mmu_idx, true, &host, &full, 0, 0);
 
     /* No combination of flags are expected by the caller. */
     return flags ? NULL : host;
@@ -1368,7 +1343,7 @@ tb_page_addr_t get_page_addr_code_hostp(CPUArchState *env, vaddr addr,
 
     (void)probe_access_internal(env_cpu(env), addr, 1, MMU_INST_FETCH,
                                 cpu_mmu_index(env_cpu(env), true), false,
-                                hostp, &full, 0, false);
+                                hostp, &full, 0, 0);
 
     p = *hostp;
     if (p == NULL) {
-- 
2.53.0


