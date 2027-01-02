Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45CC7606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BZnPegWX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvV6-0003aR-M9; Sat, 02 Jan 2027 04:34:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvV4-0003SQ-HL
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:10 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvV1-0007XP-VF
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:10 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-33fb4680717so552679eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882446; x=1799487246;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3nsUqnBi4mX3EuvpZe9CcOqXGW79LlwUGcYOcqjkCzw=;
 b=BZnPegWXl+P3XXPGght30hQPKUtoN2CeYhkLM/AsOQXkEF3wfsUZFHJ9FxqoLaOru2
 OdVoeaWspaMt92OeUZQnADnS4W9vwANhR1w6zZplexzfkrWk2Fcf3RPbIpdnSgdoEvLH
 YxDTaE7HXzcCKu7VdQRFHBmv6ZmdtVKjjL7/WNDkpCPI67oZNUzf8r/fBLp5qcFJJAo4
 ynONca3CGRsot3b5TY0Yee5eOsjMvL7TejHtTMtnzt/NJxDBwlh2ks4/ASVVkGIMXXKM
 iVw5SrOanxUEdZfjdpnkiuTfqoruBqug71H8nPeFH5FNiLv8owcnyx4G0jggu8WJzblL
 7zSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882446; x=1799487246;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3nsUqnBi4mX3EuvpZe9CcOqXGW79LlwUGcYOcqjkCzw=;
 b=vzj/fRko86EL3EesY3vuX8+t8XzPuZ9CtT2tt2aM0WnGm6aHgcRzuTqkDmc2642jel
 yfAFmiLYBov/Zs45mTO2lMkpkQWJ1bSorKgSiFMgUfuj0lnjjkMAvpWhjXnlN+eQiibz
 Dzk/pNZ0BN6uZ9tYQsarkqNZrilOb4AMBOoK09jsO1sz5yA5XBEn6eT+/X41Yoqs7beX
 Oe4jVsnPm0ci7Qso0dC/NUBASHlMO89RXkSSFk5sMM7y6aa5Ie4I1mCX+pZVr1cJ/mmZ
 AjiWlrqmjiICRnVLHwQ0eTCYhcBlK+LFbuHdx/dkYRs1s1MwDpI8BbiRpnEoR0UJlZDS
 KGBQ==
X-Gm-Message-State: AB4q+uEEEDQu+uJFTOVz1dBeLRyv81bFEjYz6yzigC8Q+QTd8yXVuSMJ
 606XbUPj0vd46bZZcZGwpQ8jSw8K5gR7zXig2YhydHbDTzvbzWmZ9S0M0iRIlxbE/1JYXfyUobQ
 YD/AYCFY=
X-Gm-Gg: AZFdTZd0aW2EpRrZgKkOaDlGsTGldI8a4hnurCbceW8hWbVX8CIqLN/p+qhUOkNG9Qf
 Fliw1StFw/78zSarKenmzWZ8KZ7XiUpJSLU1fewAbN7Uo4G/rU6WduTltWh/LkS79L7UuCRoN4s
 ebQPCDkCJNY1vKbKXmu5Aob3gmceUnzmie/Fv8rGT8wV+vRvDD8vgIT81GaAAeJUOWpVH594v5Q
 h7E7rsuRaTQJZr2+Hra0Y2fAYJMy6VAUpOkoX11aY0CZRmuv8knfRTgmuN9+IEXg/T19ac69RK8
 eglVY/a9lSX5pzUGL7+WOIhpLtWLdhz8SxBAmxDy+PBsK1L9i2hdAUrTYgMxSBWrzRDTmABhwkk
 9Re59s0W27RDpo06B7v24BB8p7CUBtAL/340nRU33rVWVAWriOeEcdywqQBBpzuy0TZtP6Qumbk
 eLdcd9eaBq84CA9005sjwlDT2O0LzpA1SuFtXhv2mpWcNWJKJPHOb8hCE8pquQaC8pkOyIWyb6o
 LEBA4EsYyMf/As/Tbbf9xdfx083fZUlvBagILJ54dA0wsG0wE/uoAwCZeBRw7dHF3gJbYpHt1Cx
 +0zz7vDuABosUgXZK/TJZqXxeJ+YSbBgwVjTzBjTnRKX3l1BlP99uqs=
X-Received: by 2002:a05:693c:62db:b0:38d:2baa:fd4d with SMTP id
 5a478bee46e88-38d2bab0088mr28537615eec.22.1798882446268; 
 Sat, 02 Jan 2027 01:34:06 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:05 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 28/88] accel/tcg: Link CPUTLBEntryFull to CPUTLBEntry
Date: Sat,  2 Jan 2027 20:31:59 +1100
Message-ID: <20270102093259.2313570-29-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132d.google.com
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

Link to the IntervalTree structure, which is permanent.
Drop the fulltlb array, as no longer used.
This avoids problems with having to re-lookup the full
entry when the fast tlb is resized.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/tlb-common.h |  3 ++-
 include/hw/core/cpu.h     |  2 --
 accel/tcg/cputlb.c        | 52 +++++++++++----------------------------
 3 files changed, 17 insertions(+), 40 deletions(-)

diff --git a/include/exec/tlb-common.h b/include/exec/tlb-common.h
index 5f310e85f2..e1d4398893 100644
--- a/include/exec/tlb-common.h
+++ b/include/exec/tlb-common.h
@@ -33,12 +33,13 @@ typedef union CPUTLBEntry {
          */
         uintptr_t addend;
 
+        CPUTLBEntryFull *full;
         /*
          * Additional tlb flags for use by the slow path. If non-zero,
          * the corresponding comparator above must have TLB_FORCE_SLOW.
          */
         uint8_t slow_flags[MMU_ACCESS_COUNT];
-        /* 29 unused bytes */
+        /* 21 unused bytes */
     };
     /*
      * Padding to get a power of two size, as well as index
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 7da43d8fcb..fe64488740 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -313,8 +313,6 @@ typedef struct CPUTLBDesc {
     size_t vindex;
     /* The tlb victim table, in two parts.  */
     CPUTLBEntry vtable[CPU_VTLB_SIZE];
-    CPUTLBEntryFull vfulltlb[CPU_VTLB_SIZE];
-    CPUTLBEntryFull *fulltlb;
     /* All active tlb entries for this address space. */
     IntervalTreeRoot iroot;
     IntervalTreeRoot froot;
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 5ac4ae5370..28208a84b3 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -113,13 +113,6 @@ static inline CPUTLBEntry *tlbfast_entry(const CPUTLBDescFast *fast, vaddr addr)
     return fast->table + tlbfast_index(fast, addr);
 }
 
-/* Find the TLB index corresponding to the mmu_idx + address pair.  */
-static inline uintptr_t tlb_index(CPUState *cpu, uintptr_t mmu_idx,
-                                  vaddr addr)
-{
-    return tlbfast_index(cpu_tlb_fast(cpu, mmu_idx), addr);
-}
-
 /* Find the TLB entry corresponding to the mmu_idx + address pair.  */
 static inline CPUTLBEntry *tlb_entry(CPUState *cpu, uintptr_t mmu_idx,
                                      vaddr addr)
@@ -234,22 +227,20 @@ static void tlb_mmu_resize_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast,
     }
 
     g_free(fast->table);
-    g_free(desc->fulltlb);
 
     tlb_window_reset(desc, now, 0);
     /* desc->n_used_entries is cleared by the caller */
     fast->mask = (new_size - 1) << CPU_TLB_ENTRY_BITS;
     fast->table = g_try_new(CPUTLBEntry, new_size);
-    desc->fulltlb = g_try_new(CPUTLBEntryFull, new_size);
 
     /*
-     * If the allocations fail, try smaller sizes. We just freed some
+     * If the allocation fails, try smaller sizes. We just freed some
      * memory, so going back to half of new_size has a good chance of working.
      * Increased memory pressure elsewhere in the system might cause the
      * allocations to fail though, so we progressively reduce the allocation
      * size, aborting if we cannot even allocate the smallest TLB we support.
      */
-    while (fast->table == NULL || desc->fulltlb == NULL) {
+    while (fast->table == NULL) {
         if (new_size == (1 << CPU_TLB_DYN_MIN_BITS)) {
             error_report("%s: %s", __func__, strerror(errno));
             abort();
@@ -258,9 +249,7 @@ static void tlb_mmu_resize_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast,
         fast->mask = (new_size - 1) << CPU_TLB_ENTRY_BITS;
 
         g_free(fast->table);
-        g_free(desc->fulltlb);
         fast->table = g_try_new(CPUTLBEntry, new_size);
-        desc->fulltlb = g_try_new(CPUTLBEntryFull, new_size);
     }
 }
 
@@ -321,7 +310,6 @@ static void tlb_mmu_init(CPUTLBDesc *desc, CPUTLBDescFast *fast, int64_t now)
     desc->n_used_entries = 0;
     fast->mask = (n_entries - 1) << CPU_TLB_ENTRY_BITS;
     fast->table = g_new(CPUTLBEntry, n_entries);
-    desc->fulltlb = g_new(CPUTLBEntryFull, n_entries);
     tlbfast_mmu_flush_locked(desc, fast);
     memset(&desc->iroot, 0, sizeof(desc->iroot));
     memset(&desc->froot, 0, sizeof(desc->froot));
@@ -362,7 +350,6 @@ void tlb_destroy(CPUState *cpu)
         CPUTLBDescFast *fast = cpu_tlb_fast(cpu, i);
 
         g_free(fast->table);
-        g_free(desc->fulltlb);
         interval_tree_free_nodes(&desc->iroot,
                                  offsetof(CPUTLBEntryFull, itree));
     }
@@ -881,7 +868,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     CPUTLBDesc *desc = &tlb->d[mmu_idx];
     MemoryRegionSection *section;
     MemoryRegion *mr;
-    unsigned int index;
     uintptr_t addend;
     CPUTLBEntry *te;
     hwaddr iotlb, xlat, paddr_page;
@@ -922,7 +908,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
         iotlb = xlat;
     }
 
-    index = tlb_index(cpu, mmu_idx, addr_page);
     te = tlb_entry(cpu, mmu_idx, addr_page);
 
     /*
@@ -950,7 +935,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
 
         /* Evict the old entry into the victim tlb.  */
         copy_tlb_helper_locked(tv, te);
-        desc->vfulltlb[vidx] = desc->fulltlb[index];
         tlb_n_used_entries_dec(cpu, mmu_idx);
     }
 
@@ -998,8 +982,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     full->phys_addr = paddr_page;
     full->xlat_prot = prot;
 
-    desc->fulltlb[index] = *full;
-
     /*
      * Finished installing the full tlb entry.  The fast tlb entry will be
      * computed in tlb_lookup from the values recorded here.
@@ -1124,30 +1106,30 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
 
     /* Primary lookup in the fast tlb. */
     CPUTLBEntry *entry = tlbfast_entry(fast, addr);
-    CPUTLBEntryFull *full = &desc->fulltlb[tlbfast_index(fast, addr)];
+    CPUTLBEntryFull *full = entry->full;
     uint64_t cmp = tlb_read_idx(entry, access_type);
     if (likely(tlb_hit(cmp, addr))) {
+        tcg_debug_assert(full);
         goto found;
     }
 
     /* Secondary lookup in the victim tlb. */
     for (size_t vidx = 0; vidx < CPU_VTLB_SIZE; ++vidx) {
         CPUTLBEntry *ventry = &desc->vtable[vidx];
-        CPUTLBEntryFull *vfull = &desc->vfulltlb[vidx];
 
         cmp = tlb_read_idx(ventry, access_type);
         if (tlb_hit(cmp, addr)) {
             /* Found entry in victim tlb, swap tlb and iotlb.  */
             CPUTLBEntry tmpe;
-            CPUTLBEntryFull tmpf;
 
             qemu_spin_lock(&cpu->neg.tlb.c.lock);
             copy_tlb_helper_locked(&tmpe, entry);
             copy_tlb_helper_locked(entry, ventry);
             copy_tlb_helper_locked(ventry, &tmpe);
-
-            tmpf = *full; *full = *vfull; *vfull = tmpf;
             qemu_spin_unlock(&cpu->neg.tlb.c.lock);
+
+            full = entry->full;
+            tcg_debug_assert(full);
             goto found;
         }
     }
@@ -1160,8 +1142,11 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     }
     did_tlb_fill = true;
 
+    /* Lookup the node we just insertted. */
+    full = itree_lookup_addr(desc, addr);
+    tcg_debug_assert(full);
+
     entry = tlbfast_entry(fast, addr);
-    full = &desc->fulltlb[tlbfast_index(fast, addr)];
 
     /* Construct the fast tlb entry from the full entry. */
     {
@@ -1211,6 +1196,7 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
         qemu_spin_lock(&cpu->neg.tlb.c.lock);
 
         entry->addend = full->host_offset;
+        entry->full = full;
 
         tlb_set_compare(entry, addr_page, read_flags,
                         MMU_INST_FETCH, prot & PAGE_EXEC);
@@ -1531,7 +1517,6 @@ bool tlb_plugin_lookup(CPUState *cpu, vaddr addr, int mmu_idx,
                        bool is_store, struct qemu_plugin_hwaddr *data)
 {
     CPUTLBEntry *tlbe = tlb_entry(cpu, mmu_idx, addr);
-    uintptr_t index = tlb_index(cpu, mmu_idx, addr);
     MMUAccessType access_type = is_store ? MMU_DATA_STORE : MMU_DATA_LOAD;
     uint64_t tlb_addr = tlb_read_idx(tlbe, access_type);
     CPUTLBEntryFull *full;
@@ -1540,7 +1525,7 @@ bool tlb_plugin_lookup(CPUState *cpu, vaddr addr, int mmu_idx,
         return false;
     }
 
-    full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
+    full = tlbe->full;
     data->phys_addr = full->phys_addr | (addr & ~TARGET_PAGE_MASK);
 
     /* We must have an iotlb entry for MMIO */
@@ -1685,15 +1670,8 @@ static bool mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
         l->page[1].addr = cpu->cc->tcg_ops->pointer_wrap(cpu, l->mmu_idx,
                                                          addr1, addr);
 
-        /*
-         * Lookup and recognize exceptions from the second page.
-         * If the lookup potentially resized the table, refresh the
-         * first CPUTLBEntryFull pointer.
-         */
-        if (mmu_lookup1(cpu, &l->page[1], 0, l->mmu_idx, type, ra)) {
-            uintptr_t index = tlb_index(cpu, l->mmu_idx, addr);
-            l->page[0].o.full = &cpu->neg.tlb.d[l->mmu_idx].fulltlb[index];
-        }
+        /* Lookup and recognize exceptions from the second page. */
+        mmu_lookup1(cpu, &l->page[1], 0, l->mmu_idx, type, ra);
 
         flags = l->page[0].o.flags | l->page[1].o.flags;
         if (unlikely(flags & (TLB_WATCHPOINT | TLB_NOTDIRTY))) {
-- 
2.53.0


