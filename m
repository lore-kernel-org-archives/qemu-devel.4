Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B185F606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=XLRPRtj4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYs-0007nH-FZ; Sat, 02 Jan 2027 04:38:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYk-0007OJ-I9
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:58 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYi-00072d-4T
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:58 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-387486ad5abso17668215eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882674; x=1799487474;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kozPW7FTJaQMndkSttNLRMLlwe5HKGOd3eiHYRpQ4O8=;
 b=XLRPRtj4s03gG/PzLtKnfbjOBIrNCkMoa/ixJ2iSvkybuOh6sAaEPwONRVJcjF+pHS
 uBTQ7p1HVsOtQwoF+D++KsVBMgyVBYVUwCbEbN6GP5SAlG2+B38fKKL1kL3vUjhjSrLX
 rfrSCHYU8RlOwYpzL093CvFUKu2DkWAJwvnjQJdhs6LAn0hEtI8fIbnGPo2AaQ1wBzo6
 YCTOv2ZXlXJSAhSs2SFZSKfI4WU2vLy9paMjiGTlxw5MOwvpceEz0PZ19vraODKEW/DH
 +0Z5Svb5EF1iCA2sZHhbsn+XXwJ0rhpvzBCkCKKWpsiW0e20ECeahJU9vjPCW2EsGwpO
 QYog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882674; x=1799487474;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kozPW7FTJaQMndkSttNLRMLlwe5HKGOd3eiHYRpQ4O8=;
 b=ApWJ4Bmb861HcB0m7yjYTCttjk6vkvFiYR/9cub70mjRzKC3nWBr36bTIWLqXP2HOU
 e/PoCujfu++1EYUYg2f/62V3g+9SLDk4AOmY8+Ib7xHqiiI+UDSZ/e+maa8In7roVrfP
 LjQ8pjlk9ZLGwH+HVGbeDn+wjLExBM2Dkev6lRhs3hgH3ILy4HTwJN9u8IRJ4UK2ViX2
 FcDBADBdEijp2l0ojBpC3C33vvl2UEYyqOMq7XBQ9izjtmc7jU8kWAi7+7ZN2CHdDFMq
 wjtA+4xb9Y1bId8YIvMmQXDwRk/P+FO7RRJOiMoMtVjSd3W0UXBzGLIBRqY3vIo3yso3
 4JoQ==
X-Gm-Message-State: AB4q+uG/uj7TLKChxEe73/NvFwy6VKMfqCmFRYzZlW3gFKTo49wTCjMW
 Ij3Wl7wpUI9ZJeUfrdxy2IfdQ9GhNEX1/8DJf0WyxqKKK6zYt9HAWbp/ezvHEGQpOtUgE+JEV+0
 6EgsibBk=
X-Gm-Gg: AZFdTZeiqM6wDUFcuc+kWttyFPJUQf+5nC5Ww9fblnW1CiIS97vbTRwX7AJeRZqw/Ik
 g6ikWe5IWwMohl2wUWRAuxCQ/i/U8LdzCWYgws3M6FKgExJqFBasjnYrnHTLzNYBgFVA14IKEtt
 maURtHFsgryhiZoJGT38hdY/zUcN8XZe3ur2lWWZmp0hR0RFQjU9N1K3RvRWPSRJNrNR+fnCqvX
 9VImxh41DiofL7TTuAhqua789L+j1IyEtsoox3jLd1QjWby6etpvc7cD9B2UijjSJ47EKcu+9J2
 EH8YwKOcuhsD/iG4Gsiq+Gqn8MJQY77T1LgTjUQ0UWe8M/E0ZP3KXGA2WPMmhXDX2Sg8f69Xtr+
 XaSDbNosnWK/FixR0vg42rpXPys/JTMTsRZnb1n0pCGw748zmHRyQuEvKd+oCZAUMq1KBVE9lcJ
 1X4U5hkg7Hfaf1DJWa2ftJXiP/9934+GWH3w1VxPTXRcVre3T5MU6ctv7tm35QmQpDgwS6+YwKn
 5ruEN2a3Llv+uQXyz8DcEs8/A/6SCRvBn5H9KrwihhzWV+5XNb4u8HLjj7PFqnPLXbDJlPNuvq8
 /ZoeQylQcuAneVWHaEYInpFfgoAD+mw6mzEbtIsLRSPBWmOWggIzrwY0h7DlS1JHjq7Yr/J+hPz
 f
X-Received: by 2002:a05:7300:6917:b0:38a:c571:98e0 with SMTP id
 5a478bee46e88-38b27877a58mr48800004eec.25.1798882674201; 
 Sat, 02 Jan 2027 01:37:54 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:53 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 49/88] target/alpha: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:20 +1100
Message-ID: <20270102093259.2313570-50-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132b.google.com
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
 target/alpha/cpu.h    |   6 +-
 target/alpha/cpu.c    |   2 +-
 target/alpha/helper.c | 154 +++++++++++++++++++++++++-----------------
 3 files changed, 95 insertions(+), 67 deletions(-)

diff --git a/target/alpha/cpu.h b/target/alpha/cpu.h
index c5b4c8d90b..8f561528a7 100644
--- a/target/alpha/cpu.h
+++ b/target/alpha/cpu.h
@@ -453,9 +453,9 @@ void alpha_cpu_record_sigsegv(CPUState *cs, vaddr address,
 void alpha_cpu_record_sigbus(CPUState *cs, vaddr address,
                              MMUAccessType access_type, uintptr_t retaddr);
 #else
-bool alpha_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr);
+bool alpha_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr addr,
+                              MMUAccessType access_type, int mmu_idx,
+                              MemOp memop, int size, bool probe, uintptr_t ra);
 G_NORETURN void alpha_cpu_do_unaligned_access(CPUState *cpu, vaddr addr,
                                               MMUAccessType access_type, int mmu_idx,
                                               uintptr_t retaddr);
diff --git a/target/alpha/cpu.c b/target/alpha/cpu.c
index 38c073977a..6002bbdfb9 100644
--- a/target/alpha/cpu.c
+++ b/target/alpha/cpu.c
@@ -262,7 +262,7 @@ static const TCGCPUOps alpha_tcg_ops = {
     .record_sigsegv = alpha_cpu_record_sigsegv,
     .record_sigbus = alpha_cpu_record_sigbus,
 #else
-    .tlb_fill = alpha_cpu_tlb_fill,
+    .tlb_fill_align = alpha_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_notreached,
     .cpu_exec_interrupt = alpha_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/alpha/helper.c b/target/alpha/helper.c
index 7fcb4ece6a..00d830192d 100644
--- a/target/alpha/helper.c
+++ b/target/alpha/helper.c
@@ -195,9 +195,8 @@ void alpha_cpu_record_sigsegv(CPUState *cs, vaddr address,
 }
 #else
 /* Returns the OSF/1 entMM failure indication, or -1 on success.  */
-static int get_physical_address(CPUAlphaState *env, vaddr addr,
-                                int prot_need, int mmu_idx,
-                                hwaddr *pphys, int *pprot)
+static int get_physical_address(CPUAlphaState *env, CPUTLBEntryFull *out,
+                                vaddr addr, int prot_need, int mmu_idx)
 {
     const MemTxAttrs attrs = MEMTXATTRS_UNSPECIFIED;
     CPUState *cs = env_cpu(env);
@@ -207,21 +206,28 @@ static int get_physical_address(CPUAlphaState *env, vaddr addr,
     uint64_t pt;
     uint16_t index;
     int prot = 0;
-    int ret = MM_K_ACV;
     MemTxResult txres;
+    vaddr start, last;
 
     /* Handle physical accesses.  */
     if (mmu_idx == MMU_PHYS_IDX) {
-        phys = addr;
-        prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
-        ret = -1;
-        goto exit;
+        *out = (CPUTLBEntryFull){
+            .itree.start = 0,
+            .itree.last = -1,
+            .ftree.start = 0,
+            .ftree.last = -1,
+            .phys_addr = 0,
+            .prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC,
+            .lg_page_size = 64,
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+        };
+        return -1;
     }
 
     /* Ensure that the virtual address is properly sign-extended from
        the last implemented virtual address bit.  */
     if (saddr >> TARGET_VIRT_ADDR_SPACE_BITS != saddr >> 63) {
-        goto exit;
+        return MM_K_ACV;
     }
 
     /* Translate the superpage.  */
@@ -230,17 +236,26 @@ static int get_physical_address(CPUAlphaState *env, vaddr addr,
     if (saddr < 0 && ((saddr >> 41) & 3) == 2) {
         /* User-space cannot access KSEG addresses.  */
         if (mmu_idx != MMU_KERNEL_IDX) {
-            goto exit;
+            return MM_K_ACV;
         }
 
-        /* For the benefit of the Typhoon chipset, move bit 40 to bit 43.
-           We would not do this if the 48-bit KSEG is enabled.  */
-        phys = saddr & ((1ull << 40) - 1);
-        phys |= (saddr & (1ull << 40)) << 3;
-
-        prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
-        ret = -1;
-        goto exit;
+        start = saddr & ~((1ull << 40) - 1);
+        last = saddr | ((1ull << 40) - 1);
+        *out = (CPUTLBEntryFull){
+            .itree.start = start,
+            .itree.last = last,
+            .ftree.start = start,
+            .ftree.last = last,
+            /*
+             * For the benefit of the Typhoon chipset, move bit 40 to bit 43.
+             * We would not do this if the 48-bit KSEG is enabled.
+             */
+            .phys_addr = (saddr & (1ull << 40)) << 3,
+            .prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC,
+            .lg_page_size = 40,
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+        };
+        return -1;
     }
 
     /* Interpret the page table exactly like PALcode does.  */
@@ -252,15 +267,14 @@ static int get_physical_address(CPUAlphaState *env, vaddr addr,
     L1pte = address_space_ldq_le(cs->as, pt + index * 8, attrs, &txres);
     if (txres != MEMTX_OK) {
         /* bus fault */
-        goto exit;
+        return MM_K_ACV;
     }
 
     if (unlikely((L1pte & PTE_VALID) == 0)) {
-        ret = MM_K_TNV;
-        goto exit;
+        return MM_K_TNV;
     }
     if (unlikely((L1pte & PTE_KRE) == 0)) {
-        goto exit;
+        return MM_K_ACV;
     }
     pt = L1pte >> 32 << TARGET_PAGE_BITS;
 
@@ -269,15 +283,14 @@ static int get_physical_address(CPUAlphaState *env, vaddr addr,
     L2pte = address_space_ldq_le(cs->as, pt + index * 8, attrs, &txres);
     if (txres != MEMTX_OK) {
         /* bus fault */
-        goto exit;
+        return MM_K_ACV;
     }
 
     if (unlikely((L2pte & PTE_VALID) == 0)) {
-        ret = MM_K_TNV;
-        goto exit;
+        return MM_K_TNV;
     }
     if (unlikely((L2pte & PTE_KRE) == 0)) {
-        goto exit;
+        return MM_K_ACV;
     }
     pt = L2pte >> 32 << TARGET_PAGE_BITS;
 
@@ -286,13 +299,12 @@ static int get_physical_address(CPUAlphaState *env, vaddr addr,
     L3pte = address_space_ldq_le(cs->as, pt + index * 8, attrs, &txres);
     if (txres != MEMTX_OK) {
         /* bus fault */
-        goto exit;
+        return MM_K_ACV;
     }
 
     phys = L3pte >> 32 << TARGET_PAGE_BITS;
     if (unlikely((L3pte & PTE_VALID) == 0)) {
-        ret = MM_K_TNV;
-        goto exit;
+        return MM_K_TNV;
     }
 
     /* A granularity hint of N maps a block of 8^N pages with one entry. */
@@ -314,71 +326,87 @@ static int get_physical_address(CPUAlphaState *env, vaddr addr,
         prot |= PAGE_WRITE;
     }
     if (unlikely((prot & prot_need) == 0 && prot_need)) {
-        goto exit;
+        return MM_K_ACV;
     }
 
     /* Check fault-on-operation violations.  */
     prot &= ~(L3pte >> 1);
-    ret = -1;
     if (unlikely((prot & prot_need) == 0)) {
-        ret = (prot_need & PAGE_EXEC ? MM_K_FOE :
-               prot_need & PAGE_WRITE ? MM_K_FOW :
-               prot_need & PAGE_READ ? MM_K_FOR : -1);
+        if (prot_need & PAGE_EXEC) {
+            return MM_K_FOE;
+        }
+        if (prot_need & PAGE_WRITE) {
+            return MM_K_FOW;
+        }
+        if (prot_need & PAGE_READ) {
+            return MM_K_FOR;
+        }
+        g_assert_not_reached();
     }
 
- exit:
-    *pphys = phys;
-    *pprot = prot;
-    return ret;
+    /* TODO: Honor the granularity hint */
+    start = saddr & TARGET_PAGE_MASK;
+    last = saddr | ~TARGET_PAGE_MASK;
+    *out = (CPUTLBEntryFull){
+        .itree.start = start,
+        .itree.last = last,
+        .ftree.start = start,
+        .ftree.last = last,
+        .phys_addr = phys,
+        .prot = prot,
+        .lg_page_size = TARGET_PAGE_BITS,
+        .attrs = MEMTXATTRS_UNSPECIFIED,
+    };
+    return -1;
 }
 
 bool alpha_cpu_translate_for_debug(CPUState *cs, vaddr addr,
                                    TranslateForDebugResult *result)
 {
-    hwaddr phys;
-    int prot, fail;
+    CPUTLBEntryFull full;
+    int fail = get_physical_address(cpu_env(cs), &full, addr, 0, 0);
 
-    fail = get_physical_address(cpu_env(cs), addr, 0, 0, &phys, &prot);
     if (fail >= 0) {
         return false;
     }
 
-    phys |= addr & ~TARGET_PAGE_MASK;
-
     *result = (TranslateForDebugResult) {
-        .physaddr = phys,
-        .lg_page_size = TARGET_PAGE_BITS,
+        .physaddr = phys_addr_from_full(&full, addr),
+        .lg_page_size = full.lg_page_size,
         .attrs.debug = 1,
     };
     return true;
 }
 
-bool alpha_cpu_tlb_fill(CPUState *cs, vaddr addr, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr)
+bool alpha_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr addr,
+                              MMUAccessType access_type, int mmu_idx,
+                              MemOp memop, int size, bool probe, uintptr_t ra)
 {
     CPUAlphaState *env = cpu_env(cs);
-    hwaddr phys;
-    int prot, fail;
+    int fail;
 
-    fail = get_physical_address(env, addr, 1 << access_type,
-                                mmu_idx, &phys, &prot);
-    if (unlikely(fail >= 0)) {
+    if (addr & ((1 << memop_alignment_bits(memop)) - 1)) {
         if (probe) {
             return false;
         }
-        cs->exception_index = EXCP_MMFAULT;
-        env->trap_arg0 = addr;
-        env->trap_arg1 = fail;
-        env->trap_arg2 = (access_type == MMU_DATA_LOAD ? 0ull :
-                          access_type == MMU_DATA_STORE ? 1ull :
-                          /* access_type == MMU_INST_FETCH */ -1ull);
-        cpu_loop_exit_restore(cs, retaddr);
+        alpha_cpu_do_unaligned_access(cs, addr, access_type, mmu_idx, ra);
     }
 
-    tlb_set_page(cs, addr & TARGET_PAGE_MASK, phys & TARGET_PAGE_MASK,
-                 prot, mmu_idx, TARGET_PAGE_SIZE);
-    return true;
+    fail = get_physical_address(env, out, addr, 1 << access_type, mmu_idx);
+    if (likely(fail < 0)) {
+        return true;
+    }
+    if (probe) {
+        return false;
+    }
+
+    cs->exception_index = EXCP_MMFAULT;
+    env->trap_arg0 = addr;
+    env->trap_arg1 = fail;
+    env->trap_arg2 = (access_type == MMU_DATA_LOAD ? 0ull :
+                      access_type == MMU_DATA_STORE ? 1ull :
+                      /* access_type == MMU_INST_FETCH */ -1ull);
+    cpu_loop_exit_restore(cs, ra);
 }
 
 void alpha_cpu_do_interrupt(CPUState *cs)
-- 
2.53.0


