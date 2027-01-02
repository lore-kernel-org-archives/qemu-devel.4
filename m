Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A0E606A687
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bim+XrFy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUM-0002Uz-PF; Sat, 02 Jan 2027 04:33:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUI-0002TT-EG
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:23 -0500
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUG-0001Lv-Bf
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:22 -0500
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so12365660c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882399; x=1799487199;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k3iSNz+1RJJ0m8Nrl1LmAvbre7nPQ6rcd3Hqh5J6cKE=;
 b=bim+XrFy44HxTfEscQsld9qrMZKJ6Wp6aOUerYHsev09P9DfuC5Zl7ZQ3KXqS0ISKq
 95scnrn7xx5tWXYlu6mlDQsHhZlp2r86CnQYsromQ+rsu5V4+MDoVR59FgDPV+MArUuL
 iK6jI8bGK7dCEwnzhD3Sxc3LobOtfdrVE4UuIhWVkXNCxAG3iVNBYTXG57RYDUpPnVvW
 8L66LzLY6BkEKnqxhEqxMxGi2x/YxbYb/oNBYdSMl49LhRNzVy0i945Ag1fez2gvTkKT
 NP+Zb1DlZG+yE/T39GJTFPboXIVzh2jCPHVXhks8KklAGhpZZFwI+uDn3PmaravsDR+F
 dCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882399; x=1799487199;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=k3iSNz+1RJJ0m8Nrl1LmAvbre7nPQ6rcd3Hqh5J6cKE=;
 b=VoYUTZwjweOP0GoPJ21PghsMxd7EZV7Cqkl8WloZmjoxJdS3LvzAfbGotRDWTqjhcm
 9YMEgweznz6+WXn7mwyFiJma/BG/PB92HTJKFq46fZav0/Y7gH1W+16KiRE4fEIhIEdU
 a3YMJr16QX8e1kQi5utS4ueMelfzNmqmQ25vGLm2NcGPTGW2IttUYbPl3tgIv1vYBQU0
 HCPFERJMtnFrzb7OkEIZx9N7h05AftL5ba/mrG6IYId3ur41X+7gMo2glHpLEcXaZU+h
 u1pJRVndHFHpIa3kChCupc5L3Ene4DPg8fYVrtJlVjNA8tB/OzQwmD/Q4Iza5nAex67A
 Co1A==
X-Gm-Message-State: AB4q+uH8sb0CeJi4C773PZZp6tXMAZ2MiHUXIzLU8vk0IWA84Pwk07t2
 vNK8HKYUSeeB+nfUniKJsDaj9Y8xRSv+WAbeKIE6EspP1RRy9ltqkGSUu+iRazhxLe1oOLY/ucS
 mlPBFz1w=
X-Gm-Gg: AZFdTZcb1qWX0uRSO7yFPn6myQTSLA0jZTVmc4cPLlL+pj/0kEEv27+ktArAD9ImJxz
 A6YFOaS6iuYwyXxpqFDivCj6Vgf5AIXTbvcANX7YIgJbdxoiDCpMH73B09ctyZ5W5VU1gE/8p6j
 gloYN9l0iPYzlmlAFQWAom/ne384YhHMzUMM78iEDPz3Zkg5TrXXIt/Jtj4jC92kNF9j3qsauBD
 ovA12oGAP/Hc+e0+V+2AarSj4TRd6mwertDXOV1n54Z12ZGGnAng5fmJEgl0eQfa5fgqm/b60hf
 oRqfOqniwH7hHDkkO7xXrK5UCU+aRs3lc0PY90BXnSmW9ON4hzF33KVMI04yh+oQqH3c6IOCNwN
 cSQ46tSP9Bo+eEDTRi2Qr7vBlbpMVfhHvyNO5mXdtpRjcOPvaNCVsqqMrdjcXSTk561mF7x0Bg3
 QypJtkO4JhOAOrD5FtGqIS+5NPUXd8BIJ0BYR3iZ7Jluskr3ZMlM85t63Kjb81ey6viPPxPS9gL
 hkBuD3ykeBTIuClcgsDwO3cgoyVSRqi6zenNmH30dXH5r6lJffvqpd15lrMJDZNsHwEVxfHW1dD
 Pn9b0EsAsM162u+Y0w99lFn0TQfyPmEvrWg3bhKHz1UQDdUsVGXfKtE=
X-Received: by 2002:a05:701b:450a:20b0:1b5:6e71:3f0b with SMTP id
 a92af1059eb24-1e086428ea7mr9831663c88.18.1798882398637; 
 Sat, 02 Jan 2027 01:33:18 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:18 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 06/88] accel/tcg: Move slow_flags to CPUTLBEntry
Date: Sat,  2 Jan 2027 20:31:37 +1100
Message-ID: <20270102093259.2313570-7-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1230;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1230.google.com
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

Expand CPUTLBEntry to 64 bytes.  So far, with 29 unused bytes,
this seems wasteful.  But we will use most of these in the
near future.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/tlb-common.h |  9 ++++++++-
 include/hw/core/cpu.h     |  6 ------
 accel/tcg/cputlb.c        | 38 +++++++++++++++++---------------------
 3 files changed, 25 insertions(+), 28 deletions(-)

diff --git a/include/exec/tlb-common.h b/include/exec/tlb-common.h
index 03b5a8ffc7..5f310e85f2 100644
--- a/include/exec/tlb-common.h
+++ b/include/exec/tlb-common.h
@@ -19,7 +19,7 @@
 #ifndef EXEC_TLB_COMMON_H
 #define EXEC_TLB_COMMON_H 1
 
-#define CPU_TLB_ENTRY_BITS (HOST_LONG_BITS == 32 ? 4 : 5)
+#define CPU_TLB_ENTRY_BITS  6
 
 /* Minimalized TLB entry for use by TCG fast path. */
 typedef union CPUTLBEntry {
@@ -32,6 +32,13 @@ typedef union CPUTLBEntry {
          * use the corresponding iotlb value.
          */
         uintptr_t addend;
+
+        /*
+         * Additional tlb flags for use by the slow path. If non-zero,
+         * the corresponding comparator above must have TLB_FORCE_SLOW.
+         */
+        uint8_t slow_flags[MMU_ACCESS_COUNT];
+        /* 29 unused bytes */
     };
     /*
      * Padding to get a power of two size, as well as index
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 5b7c330047..7f890e87e7 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -252,12 +252,6 @@ struct CPUTLBEntryFull {
     /* Additional tlb flags requested by tlb_fill. */
     uint8_t tlb_fill_flags;
 
-    /*
-     * Additional tlb flags for use by the slow path. If non-zero,
-     * the corresponding CPUTLBEntry comparator must have TLB_FORCE_SLOW.
-     */
-    uint8_t slow_flags[MMU_ACCESS_COUNT];
-
     /*
      * Allow target-specific additions to this structure.
      * This may be used to cache items from the guest cpu
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 7dace21e6e..244d5276f1 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -852,11 +852,11 @@ void tlb_unprotect_code(ram_addr_t ram_addr)
  *
  * Called with tlb_c.lock held.
  */
-static void tlb_reset_dirty_range_locked(CPUTLBEntryFull *full, CPUTLBEntry *ent,
+static void tlb_reset_dirty_range_locked(CPUTLBEntry *ent,
                                          uintptr_t start, uintptr_t length)
 {
     const uintptr_t addr = ent->addr_write;
-    int flags = addr | full->slow_flags[MMU_DATA_STORE];
+    int flags = addr | ent->slow_flags[MMU_DATA_STORE];
 
     flags &= TLB_INVALID_MASK | TLB_MMIO | TLB_DISCARD_WRITE | TLB_NOTDIRTY;
     if (flags == 0) {
@@ -896,13 +896,11 @@ void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length)
         unsigned int i;
 
         for (i = 0; i < n; i++) {
-            tlb_reset_dirty_range_locked(&desc->fulltlb[i], &fast->table[i],
-                                         start, length);
+            tlb_reset_dirty_range_locked(&fast->table[i], start, length);
         }
 
         for (i = 0; i < CPU_VTLB_SIZE; i++) {
-            tlb_reset_dirty_range_locked(&desc->vfulltlb[i], &desc->vtable[i],
-                                         start, length);
+            tlb_reset_dirty_range_locked(&desc->vtable[i], start, length);
         }
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
@@ -964,8 +962,7 @@ static void tlb_add_large_page(CPUState *cpu, int mmu_idx,
     cpu->neg.tlb.d[mmu_idx].large_page_mask = lp_mask;
 }
 
-static inline void tlb_set_compare(CPUTLBEntryFull *full, CPUTLBEntry *ent,
-                                   vaddr address, int flags,
+static inline void tlb_set_compare(CPUTLBEntry *ent, vaddr address, int flags,
                                    MMUAccessType access_type, bool enable)
 {
     if (enable) {
@@ -979,7 +976,7 @@ static inline void tlb_set_compare(CPUTLBEntryFull *full, CPUTLBEntry *ent,
         flags = 0;
     }
     ent->addr_idx[access_type] = address;
-    full->slow_flags[access_type] = flags;
+    ent->slow_flags[access_type] = flags;
 }
 
 /*
@@ -1125,13 +1122,13 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     /* Now calculate the new entry */
     tn.addend = addend - addr_page;
 
-    tlb_set_compare(full, &tn, addr_page, read_flags,
+    tlb_set_compare(&tn, addr_page, read_flags,
                     MMU_INST_FETCH, prot & PAGE_EXEC);
 
     if (wp_flags & BP_MEM_READ) {
         read_flags |= TLB_WATCHPOINT;
     }
-    tlb_set_compare(full, &tn, addr_page, read_flags,
+    tlb_set_compare(&tn, addr_page, read_flags,
                     MMU_DATA_LOAD, prot & PAGE_READ);
 
     if (prot & PAGE_WRITE_INV) {
@@ -1140,7 +1137,7 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     if (wp_flags & BP_MEM_WRITE) {
         write_flags |= TLB_WATCHPOINT;
     }
-    tlb_set_compare(full, &tn, addr_page, write_flags,
+    tlb_set_compare(&tn, addr_page, write_flags,
                     MMU_DATA_STORE, prot & PAGE_WRITE);
 
     copy_tlb_helper_locked(te, &tn);
@@ -1334,7 +1331,6 @@ static int probe_access_internal(CPUState *cpu, vaddr addr,
     uint64_t tlb_addr = tlb_read_idx(entry, access_type);
     vaddr page_addr = addr & TARGET_PAGE_MASK;
     int flags = TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
-    CPUTLBEntryFull *full;
 
     if (!tlb_hit_page(tlb_addr, page_addr)) {
         if (!victim_tlb_hit(cpu, mmu_idx, index, access_type, page_addr)) {
@@ -1361,8 +1357,8 @@ static int probe_access_internal(CPUState *cpu, vaddr addr,
     }
     flags &= tlb_addr;
 
-    *pfull = full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
-    flags |= full->slow_flags[access_type];
+    *pfull = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
+    flags |= entry->slow_flags[access_type];
     if (check_mem_cbs && cpu_plugin_mem_cbs_enabled(cpu)) {
         flags |= TLB_FORCE_SLOW;
     }
@@ -1554,7 +1550,7 @@ bool tlb_plugin_lookup(CPUState *cpu, vaddr addr, int mmu_idx,
     data->phys_addr = full->phys_addr | (addr & ~TARGET_PAGE_MASK);
 
     /* We must have an iotlb entry for MMIO */
-    if (full->slow_flags[access_type] & TLB_MMIO) {
+    if (tlbe->slow_flags[access_type] & TLB_MMIO) {
         MemoryRegionSection *section = full->section;
         data->is_io = true;
         data->mr = section->mr;
@@ -1631,7 +1627,7 @@ static bool mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
 
     full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
     flags = tlb_addr & (TLB_FLAGS_MASK & ~TLB_FORCE_SLOW);
-    flags |= full->slow_flags[access_type];
+    flags |= entry->slow_flags[access_type];
 
     if (likely(!maybe_resized)) {
         /* Alignment has not been checked by tlb_fill_align. */
@@ -1839,8 +1835,8 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
     /* Finish collecting tlb flags for both read and write. */
     full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
     flags &= tlbe->addr_read | tlb_addr_write(tlbe);
-    flags |= full->slow_flags[MMU_DATA_STORE];
-    flags |= full->slow_flags[MMU_DATA_LOAD];
+    flags |= tlbe->slow_flags[MMU_DATA_STORE];
+    flags |= tlbe->slow_flags[MMU_DATA_LOAD];
 
     /* Notice an IO access or a needs-MMU-lookup access */
     if (unlikely(flags & (TLB_MMIO | TLB_DISCARD_WRITE))) {
@@ -1858,10 +1854,10 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
     if (unlikely(flags & TLB_WATCHPOINT)) {
         int wp_flags = 0;
 
-        if (full->slow_flags[MMU_DATA_STORE] & TLB_WATCHPOINT) {
+        if (tlbe->slow_flags[MMU_DATA_STORE] & TLB_WATCHPOINT) {
             wp_flags |= BP_MEM_WRITE;
         }
-        if (full->slow_flags[MMU_DATA_LOAD] & TLB_WATCHPOINT) {
+        if (tlbe->slow_flags[MMU_DATA_LOAD] & TLB_WATCHPOINT) {
             wp_flags |= BP_MEM_READ;
         }
         cpu_check_watchpoint(cpu, addr, size,
-- 
2.53.0


