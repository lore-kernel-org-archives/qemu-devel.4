Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58328606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QXX3dQse
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvVF-0004K6-6Y; Sat, 02 Jan 2027 04:34:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVC-0004CI-RE
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:18 -0500
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvVA-0000Io-J6
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:18 -0500
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-1dc305320baso3103270c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882455; x=1799487255;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cNLSUr0LTq4nNNCDTI0BIxrrLbbV7eLIe+SuLLjZkAc=;
 b=QXX3dQseJKMb7X6b3G4t3k61gOnU4YwgLMwxfAa4OGKt1jPWMA3v2EweX+TKXQ/v9F
 cWBEOipd2cdLWiQMHX8rNwJ++UxRv1QhkWojeg1q+biNzBqIimIQBF7HzgTTyd7KKkx7
 x6bVso1xhPeHnXp4Qy//gfZfK3Pdm4copIkMaCcRkWZ+1ryjahAmfuburL/WE6ilI7Ek
 omhcTrUgEWnJD68ShsOnEVH2R+Em8SI/nfozMG4ETwuzRXScOr34lVc/914H0l/csGCf
 Rj94TPfrhWcftoHhUzN0OxJ4bn34i0w/xrbMiLrhYl0r1HOUiTkLpiPoJVS32DrBrKsn
 oyCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882455; x=1799487255;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cNLSUr0LTq4nNNCDTI0BIxrrLbbV7eLIe+SuLLjZkAc=;
 b=TkGB0ZClEX60VJc00RbsKP/xwMsOv7zbtqmOu3Q8kQRM2X4CNdtVGiwvQ0MO35y9mU
 gHo5mZCFseXN38paXMPIhOHbFn/4zEyaUSUz5+16aBi9p2LHPOYcyI5yT+lmh9Cuy/pM
 Jz0g5KZaulw3GuCYsC1WiFYiiTTJ7A9+RNz6PbkK8zld5y5KVng1w5UbX1uTPOvUZas1
 /ZhUlEZn/K2cd7JxtOXQsa+V9Ym0zQ8/jmY0k3deRAMCwfi3A3CGGN3mZfKUHDhkn1dc
 sCuuohDT8Eh+SAedNeE2T7aSMBpk5xCZ1xDnEIwX60nBbjrzzP5aT0M7PYqgt1ZIOmDo
 kFZQ==
X-Gm-Message-State: AB4q+uE55XpnJrEogb2KbWck8B4lIG09rAVRdffuJ3Uq2lUe+WH+K3vT
 gQ1cXRewyFuJ/6N+HkZjJQzNTrLS4HzD+juoNLBb8SWfzIJ8n8SHB0OdLGELbLkjN0M2EnsJ5Kf
 rpenZml4=
X-Gm-Gg: AZFdTZfcvaHKt6i0az0HhHM3payMtseJTSxm6tV5eimxYt5pU5FSpMK8WKtwzRklFFE
 BQdbBmV9W5KLd/QAyPM1hnAdzZTpB4CyFWO4PGQc50u/b8tz7MTxws7rIEU+kBB7KdoEqOlarN+
 vyONEnaPBYtR9elTet3K9K6GJyLkx8PPCAf2iPHBH7BAY9eqk29gc7Tp/E7uujhigFMc8gknLlH
 KuDmmdOZHQAQ7jru024yu7Ss4nZIUBCB9JH1BU8Ofcja7p0+qi2E74u+9J31yKv4O3Ukjk6fQ3i
 7F8d/j8iL+CP6pnp2owHWIDF5PjqmewrMpQ2CbslZKBkCOhpkW0OF7SxvkgB2W7/M9ULrEro3pY
 Zt2DezCqNa3AsqPDMt81VyDOsP62HPgtVsQbwTnCEaY63URHPZQyL79f1Z4swCCM63pnD+9kymQ
 DvCJzTSWL6DFN47fLBf0DEtg4OiNpuJqOL77LEWCUdy/rmUmvArLrS2OU693RwyAGzjyE1nSuZb
 fLua402tTxAv4kqPnKEEy/Ib9Sm3LK/I79BCgTyyLoebedeg8yfeBMd0awoiAtbb/8XHs4Tirz3
 3b5V+EsnTDZtbZ4I4N5N2D8C0ii6oimwSs0TFRvqUGyF3x42avcLOYx8MLo/n3UL+JrZcHLZq0u
 t
X-Received: by 2002:a05:7022:b149:20b0:1b6:1da2:c7b2 with SMTP id
 a92af1059eb24-1c9b8372267mr31027757c88.30.1798882454941; 
 Sat, 02 Jan 2027 01:34:14 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:14 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 32/88] accel/tcg: Remove the victim tlb
Date: Sat,  2 Jan 2027 20:32:03 +1100
Message-ID: <20270102093259.2313570-33-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1229;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1229.google.com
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

This has been functionally replaced by the IntervalTree.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h |   7 ---
 accel/tcg/cputlb.c    | 113 +-----------------------------------------
 2 files changed, 2 insertions(+), 118 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index fe64488740..675c937ca2 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -214,9 +214,6 @@ struct CPUClass {
 #define NB_MMU_MODES 22
 typedef uint32_t MMUIdxMap;
 
-/* Use a fully associative victim tlb of 8 entries. */
-#define CPU_VTLB_SIZE 8
-
 /*
  * The full TLB entry, which is not accessed by generated TCG code,
  * so the layout is not as critical as that of CPUTLBEntry. This is
@@ -309,10 +306,6 @@ typedef struct CPUTLBDesc {
     /* maximum number of entries observed in the window */
     size_t window_max_entries;
     size_t n_used_entries;
-    /* The next index to use in the tlb victim table.  */
-    size_t vindex;
-    /* The tlb victim table, in two parts.  */
-    CPUTLBEntry vtable[CPU_VTLB_SIZE];
     /* All active tlb entries for this address space. */
     IntervalTreeRoot iroot;
     IntervalTreeRoot froot;
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index ef27fd8d96..5e8c3aa5b1 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -263,13 +263,9 @@ static CPUTLBEntryFull *ftree_lookup_next(CPUTLBEntryFull *node,
 static void tlbfast_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
 {
     desc->n_used_entries = 0;
-    desc->vindex = 0;
     for (size_t i = 0, n = tlb_n_entries(fast); i < n; ++i) {
         fast->table[i] = EMPTY_FASTTLB;
     }
-    for (size_t i = 0, n = CPU_VTLB_SIZE; i < n; ++i) {
-        desc->vtable[i] = EMPTY_FASTTLB;
-    }
 }
 
 static void tlb_flush_one_mmuidx_locked(CPUState *cpu, int mmu_idx,
@@ -303,11 +299,6 @@ static inline void tlb_n_used_entries_inc(CPUState *cpu, uintptr_t mmu_idx)
     cpu->neg.tlb.d[mmu_idx].n_used_entries++;
 }
 
-static inline void tlb_n_used_entries_dec(CPUState *cpu, uintptr_t mmu_idx)
-{
-    cpu->neg.tlb.d[mmu_idx].n_used_entries--;
-}
-
 void tlb_init(CPUState *cpu)
 {
     int64_t now = get_clock_realtime();
@@ -431,46 +422,6 @@ static bool tlb_hit_page_mask_anyprot(CPUTLBEntry *tlb_entry,
             page == (tlb_entry->addr_code & mask));
 }
 
-static inline bool tlb_hit_page_anyprot(CPUTLBEntry *tlb_entry, vaddr page)
-{
-    return tlb_hit_page_mask_anyprot(tlb_entry, page, -1);
-}
-
-/**
- * tlb_entry_is_empty - return true if the entry is not in use
- * @te: pointer to CPUTLBEntry
- */
-static inline bool tlb_entry_is_empty(const CPUTLBEntry *te)
-{
-    return te->addr_read == -1 && te->addr_write == -1 && te->addr_code == -1;
-}
-
-/* Called with tlb_c.lock held */
-static bool tlb_flush_entry_mask_locked(CPUTLBEntry *tlb_entry,
-                                        vaddr page,
-                                        vaddr mask)
-{
-    if (tlb_hit_page_mask_anyprot(tlb_entry, page, mask)) {
-        *tlb_entry = EMPTY_FASTTLB;
-        return true;
-    }
-    return false;
-}
-
-static inline bool tlb_flush_entry_locked(CPUTLBEntry *tlb_entry, vaddr page)
-{
-    return tlb_flush_entry_mask_locked(tlb_entry, page, -1);
-}
-
-/* Called with tlb_c.lock held */
-static void tlbdesc_flush_vtlb_page_mask_locked(CPUTLBDesc *d, vaddr page,
-                                                vaddr mask)
-{
-    for (int k = 0; k < CPU_VTLB_SIZE; k++) {
-        tlb_flush_entry_mask_locked(&d->vtable[k], page, mask);
-    }
-}
-
 typedef struct {
     vaddr start;
     vaddr last;
@@ -563,7 +514,6 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
                     *entry = EMPTY_FASTTLB;
                     desc->n_used_entries--;
                 }
-                tlbdesc_flush_vtlb_page_mask_locked(desc, page, d.mask);
             }
         }
 
@@ -748,15 +698,6 @@ static void tlb_reset_dirty_range_locked(CPUTLBEntry *ent,
     }
 }
 
-/*
- * Called with tlb_c.lock held.
- * Called only from the vCPU context, i.e. the TLB's owner thread.
- */
-static inline void copy_tlb_helper_locked(CPUTLBEntry *d, const CPUTLBEntry *s)
-{
-    *d = *s;
-}
-
 /* This is a cross vCPU call (i.e. another vCPU resetting the flags of
  * the target vCPU).
  * We must take tlb_c.lock to avoid racing with another vCPU update. The only
@@ -771,18 +712,11 @@ void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length)
      */
     for (MMUIdxMap work = cpu->neg.tlb.c.dirty; work != 0; work &= work - 1) {
         int mmu_idx = ctz32(work);
-        CPUTLBDesc *desc = &cpu->neg.tlb.d[mmu_idx];
         CPUTLBDescFast *fast = cpu_tlb_fast(cpu, mmu_idx);
-        unsigned int n = tlb_n_entries(fast);
-        unsigned int i;
 
-        for (i = 0; i < n; i++) {
+        for (size_t i = 0, n = tlb_n_entries(fast); i < n; i++) {
             tlb_reset_dirty_range_locked(&fast->table[i], start, length);
         }
-
-        for (i = 0; i < CPU_VTLB_SIZE; i++) {
-            tlb_reset_dirty_range_locked(&desc->vtable[i], start, length);
-        }
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 }
@@ -812,9 +746,6 @@ static void tlb_set_dirty(CPUState *cpu, vaddr addr)
         int mmu_idx = ctz32(work);
 
         tlb_set_dirty1_locked(tlb_entry(cpu, mmu_idx, addr), addr);
-        for (int k = 0; k < CPU_VTLB_SIZE; k++) {
-            tlb_set_dirty1_locked(&cpu->neg.tlb.d[mmu_idx].vtable[k], addr);
-        }
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 }
@@ -852,7 +783,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     MemoryRegionSection *section;
     MemoryRegion *mr;
     uintptr_t addend;
-    CPUTLBEntry *te;
     hwaddr iotlb, xlat, paddr_page;
     CPUTLBEntryFull *node;
     vaddr addr_page, page_size;
@@ -891,8 +821,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
         iotlb = xlat;
     }
 
-    te = tlb_entry(cpu, mmu_idx, addr_page);
-
     /*
      * Hold the TLB lock for the rest of the function. We could acquire/release
      * the lock several times in the function, but it is faster to amortize the
@@ -905,22 +833,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     /* Note that the tlb is no longer clean.  */
     tlb->c.dirty |= 1 << mmu_idx;
 
-    /* Make sure there's no cached translation for the new page.  */
-    tlbdesc_flush_vtlb_page_mask_locked(desc, addr_page, -1);
-
-    /*
-     * Only evict the old entry to the victim tlb if it's for a
-     * different page; otherwise just overwrite the stale data.
-     */
-    if (!tlb_hit_page_anyprot(te, addr_page) && !tlb_entry_is_empty(te)) {
-        unsigned vidx = desc->vindex++ % CPU_VTLB_SIZE;
-        CPUTLBEntry *tv = &desc->vtable[vidx];
-
-        /* Evict the old entry into the victim tlb.  */
-        copy_tlb_helper_locked(tv, te);
-        tlb_n_used_entries_dec(cpu, mmu_idx);
-    }
-
     /* Replace an old IntervalTree entry, or create a new one. */
     node = itree_lookup_addr(desc, addr_page);
     if (!node) {
@@ -1096,29 +1008,8 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
         goto found;
     }
 
-    /* Secondary lookup in the victim tlb. */
-    for (size_t vidx = 0; vidx < CPU_VTLB_SIZE; ++vidx) {
-        CPUTLBEntry *ventry = &desc->vtable[vidx];
-
-        cmp = tlb_read_idx(ventry, access_type);
-        if (tlb_hit(cmp, addr)) {
-            /* Found entry in victim tlb, swap tlb and iotlb.  */
-            CPUTLBEntry tmpe;
-
-            qemu_spin_lock(&cpu->neg.tlb.c.lock);
-            copy_tlb_helper_locked(&tmpe, entry);
-            copy_tlb_helper_locked(entry, ventry);
-            copy_tlb_helper_locked(ventry, &tmpe);
-            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
-
-            full = entry->full;
-            tcg_debug_assert(full);
-            goto found;
-        }
-    }
-
     /*
-     * Next, lookup in the interval tree.
+     * Secondary lookup in the interval tree.
      * If permissions check fails, or if it's a subpage translation,
      * fall through to tlb_fill_align anyway to allow the target to
      * raise required permission faults.
-- 
2.53.0


