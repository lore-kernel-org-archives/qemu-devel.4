Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C73606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=SGwLcLqU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZm-0000iR-9h; Sat, 02 Jan 2027 04:39:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZI-0008PP-Hw
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:35 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZD-0003D2-Qt
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:30 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-387486ad5abso17668557eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882706; x=1799487506;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Y9KPejcJc2u3hHI2Dx1AynLWEYVe8IiLfCrbmEjEqGY=;
 b=SGwLcLqUHRBH8/6fsIxSTcna6moGTJI+NcXlW+Ttx04feTZd+/y1MJDOguxQGj6NoK
 Imq1cpQVKRNzq1+1t7xmqTTkjYzNiStDfQU9Wf3ezoUzMFW/ZIE37ZRZ1UFA1Oco+vPU
 kLVjvPm/TH/713qsLgBFJtQO3MJVBQg+0xN45SJ18Akxi4xGLQhs5BeBCur7lEP/h/Ml
 hG5MjwsnIGJd/aqM94Fe2+WT0WwT0ZYpBbrB+mAYC6RVmKL+PHVXrVaHmPsTpcpw32pE
 VN5DRV3aMclSbGJ89+Qo+sgOl5eO7oezYi84Uao5ESSfykhbnPlBd2mBsUORnYmYNSdn
 8Dzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882706; x=1799487506;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Y9KPejcJc2u3hHI2Dx1AynLWEYVe8IiLfCrbmEjEqGY=;
 b=mkU9zWNpH+dX4c6qsrx4McJlmQNwVQfq3lnWLnshk8HzqiOHO7HQAOfZN92oTKgsZl
 exhWHM1ipHpBwXtSAepfFlMQYxYqq2Hbkq07281dMiEzom6BSRqEOzZF0xq5QVdFSI3s
 pMMJU+WbDVZpALDyNC7RJKflTcoqzWERbZRHIamIG3PcUBt5S7cwaK/lgr8+6XMXRzMI
 8rR2zFxLTXglDgPAMXgL+3IR0c40876geiCft3CSXsxLHuuIKCQSW+wAjI0bTueThwxo
 GJY34D9Z7G/N2Wbagt2iQpI46iWRua0GQgLVUY1yTubLzA+mvscO/bGkd/GdfSVwM2+F
 Op1A==
X-Gm-Message-State: AB4q+uHuQaoCCqHkHIajRPBoRO3tfL/OoBOWxYjSIHdqdDSNfLFB91d9
 VrlNoKZxWmVt6V1mof905t1D89LRqJ2oHIs8l09rg42eBSePZ1KJOmSgG0oflABomtz2CHPJv41
 jol3WBGU=
X-Gm-Gg: AZFdTZfc8oqdVHYps/EvlOvI1wkUiRzTkAWZEzgAFEzlyvcqeAIaJcaGzv8LTWsc32n
 u1A2aWa+Jl1J+7d2p+myQ59jhUo+3PGPIf5vV0pCXqBdoUfC7qDmI35cDbg3n8/Kr/cHBLqK5ga
 F585XqdTa2wH89/kkxijmyh3IWJciZ6ttXNb1FAfxJwo4EpYJK5Olg7q7UNeGiGg7ErhI7p4t0g
 LMG2PiXShthzYwU5LcLuEP8xwHpsm14tKr+W0bYKstUTtZ7qmXwUNfJYzah41IgtPMh4zXMhEQd
 QNopgeTEWAYkHASBCHgcVPpPOBx4E6AM+omPSca6Ov1sQN7teCnO1SHrhAkNhPI5UeQs8mGw/yd
 AdGMabibA7EUQz8OPxlJzZ6dvnBsbVsQvqdHjwgbhVvCZGWv25QnCBjhYXDYOUlO2gdxTdmSdVM
 S6LbBetdbv99i+kPmFMLdaw7jBYV76xmlsNqg6F72tcUmAvnj5U39DlMlVLpL2pkzJ4MyHTAS+8
 scDpyp0FVwMXwtGZ78hzzubOhF3ny8o3RN+riLwztnsF180J1V2ZNqHz/RmWtNkNCxvQC1hjNOv
 Oc2TlCGwSs8WjNxj3GD9mKyRhxDvNCdVwBH+inrf56ohmfnvURLCzVbY2gFIH36I4IsydJr7URh
 z
X-Received: by 2002:a05:693c:8806:10b0:38d:6618:3a with SMTP id
 5a478bee46e88-38d661800a0mr14378033eec.13.1798882706198; 
 Sat, 02 Jan 2027 01:38:26 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:25 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 64/88] target/sparc: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:35 +1100
Message-ID: <20270102093259.2313570-65-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132e.google.com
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/sparc/cpu.h        |  7 +++--
 target/sparc/cpu.c        |  2 +-
 target/sparc/mmu_helper.c | 58 ++++++++++++++++++++++++---------------
 3 files changed, 41 insertions(+), 26 deletions(-)

diff --git a/target/sparc/cpu.h b/target/sparc/cpu.h
index 4ac6e95307..f18ca40d06 100644
--- a/target/sparc/cpu.h
+++ b/target/sparc/cpu.h
@@ -597,9 +597,10 @@ G_NORETURN void cpu_raise_exception_ra(CPUSPARCState *, int, uintptr_t);
 /* cpu_init.c */
 void cpu_sparc_set_id(CPUSPARCState *env, unsigned int cpu);
 /* mmu_helper.c */
-bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr);
+bool sparc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr addr, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr);
 target_ulong mmu_probe(CPUSPARCState *env, target_ulong address, int mmulev);
 void dump_mmu(CPUSPARCState *env);
 
diff --git a/target/sparc/cpu.c b/target/sparc/cpu.c
index 36c3dd6942..a42fbac2b8 100644
--- a/target/sparc/cpu.c
+++ b/target/sparc/cpu.c
@@ -1076,7 +1076,7 @@ static const TCGCPUOps sparc_tcg_ops = {
     .mmu_index = sparc_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = sparc_cpu_tlb_fill,
+    .tlb_fill_align = sparc_cpu_tlb_fill_align,
     .pointer_wrap = sparc_pointer_wrap,
     .cpu_exec_interrupt = sparc_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/sparc/mmu_helper.c b/target/sparc/mmu_helper.c
index 7f15a28584..78a7821155 100644
--- a/target/sparc/mmu_helper.c
+++ b/target/sparc/mmu_helper.c
@@ -211,12 +211,12 @@ static int get_physical_address(CPUSPARCState *env, CPUTLBEntryFull *full,
 }
 
 /* Perform address translation */
-bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr)
+bool sparc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr address, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr)
 {
     CPUSPARCState *env = cpu_env(cs);
-    CPUTLBEntryFull full = {};
     target_ulong vaddr;
     int error_code = 0, access_index;
 
@@ -228,19 +228,25 @@ bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
      */
     assert(!probe);
 
-    address &= TARGET_PAGE_MASK;
-    full.itree.start = address;
-    full.itree.last = address;
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        sparc_cpu_do_unaligned_access(cs, address, access_type,
+                                      mmu_idx, retaddr);
+    }
 
-    error_code = get_physical_address(env, &full, &access_index,
+    memset(out, 0, sizeof(*out));
+    address &= TARGET_PAGE_MASK;
+    out->itree.start = address;
+    out->itree.last = address;
+    out->attrs = MEMTXATTRS_UNSPECIFIED;
+
+    error_code = get_physical_address(env, out, &access_index,
                                       address, access_type, mmu_idx);
     vaddr = address;
     if (likely(error_code == 0)) {
         qemu_log_mask(CPU_LOG_MMU,
                       "Translate at %" VADDR_PRIx " -> "
                       HWADDR_FMT_plx ", vaddr " TARGET_FMT_lx "\n",
-                      address, phys_addr_from_full(&full, address), vaddr);
-        tlb_set_page_full(cs, mmu_idx, &full);
+                      address, phys_addr_from_full(out, address), vaddr);
         return true;
     }
 
@@ -255,8 +261,7 @@ bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
            permissions. If no mapping is available, redirect accesses to
            neverland. Fake/overridden mappings will be flushed when
            switching to normal mode. */
-        full.prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
-        tlb_set_page_full(cs, mmu_idx, &full);
+        out->prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
         return true;
     } else {
         if (access_type == MMU_INST_FETCH) {
@@ -779,27 +784,36 @@ static int get_physical_address(CPUSPARCState *env, CPUTLBEntryFull *full,
 }
 
 /* Perform address translation */
-bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr)
+bool sparc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr address, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr)
 {
     CPUSPARCState *env = cpu_env(cs);
-    CPUTLBEntryFull full = {};
     int error_code = 0, access_index;
 
-    address &= TARGET_PAGE_MASK;
-    full.itree.start = address;
-    full.itree.last = address;
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        sparc_cpu_do_unaligned_access(cs, address, access_type,
+                                      mmu_idx, retaddr);
+    }
 
-    error_code = get_physical_address(env, &full, &access_index,
+    memset(out, 0, sizeof(*out));
+    address &= TARGET_PAGE_MASK;
+    out->itree.start = address;
+    out->itree.last = address;
+    out->attrs = MEMTXATTRS_UNSPECIFIED;
+
+    error_code = get_physical_address(env, out, &access_index,
                                       address, access_type, mmu_idx);
     if (likely(error_code == 0)) {
         trace_mmu_helper_mmu_fault(address,
-                                   phys_addr_from_full(&full, address),
+                                   phys_addr_from_full(out, address),
                                    mmu_idx, env->tl,
                                    env->dmmu.mmu_primary_context,
                                    env->dmmu.mmu_secondary_context);
-        tlb_set_page_full(cs, mmu_idx, &full);
         return true;
     }
     if (probe) {
-- 
2.53.0


