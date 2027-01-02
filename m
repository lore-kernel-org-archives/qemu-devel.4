Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7F5606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Zrd52Nu0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUR-0002WE-8h; Sat, 02 Jan 2027 04:33:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUQ-0002Vy-0R
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:30 -0500
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUN-0001zO-CP
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:29 -0500
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-1aefd1bf74aso8851752c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882406; x=1799487206;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZyGML2BTtKTyRkAO7TQ+FcoU21zBZDwe0mgwt9/IbgI=;
 b=Zrd52Nu0xOwXmY1qIeNbuZxX9TfYXKOcTtWptYOUvc5G2ItqcTkkIRQSGSKG5Nla2a
 T4HQNGYHYwVKPd8Ry2IrrSLyJe5eQTvyB0jJ/Lw6xAP4CREkpG6bm4bDukAaGbSdJBeF
 APKoE2YpEaNjwDGmMqszRycGmgaJB69w6cG2VTpZMS5cQYkN60PyYg6IzyH3wS2NHr1h
 Z1PCYJ0+/W0TqAZPMDNpwtDaj7A6aAb4GUEVsNdC28zWzyIlSaq1ru4g3TTnfc73VMph
 bqBR1wu8TtVAvv+6uU9rd9qA0HkcgOAjmHoJDU/t5OcqiXkWkm2vm0c8P7DhOkgKm9KS
 Rn/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882406; x=1799487206;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZyGML2BTtKTyRkAO7TQ+FcoU21zBZDwe0mgwt9/IbgI=;
 b=CPz4yX/FOP6msXpPAdLpP8J96s/FsLpIdCJ5tUWZm8r6Xh1GgFq7e6Ol9J7r6nr/9M
 8JyEbOi6zrnb9w9p5vkcxFUhdZr+MD4dl9y8fU7ipbhaaU0thc6hKGDYTVO3RsiwyOP+
 bUw2rO/Wu7b+qW8+IY7huS5WI4bS38GrwBC6RhOnGGO4TMeaoXlXW5tKpVv9yBQA7qkk
 STPRi4kPl3+MpAzWL67gaoKzpEJbIjtx+V8Dqc7tmYsXF+N55oGQyUMN9C/qxTUM09no
 eexn3H8MaVV60YtxB7GgvWrBR8w162FapCKt9k/0X7S38QlUCqq4wizD2UzZDsYFLnc0
 NgoA==
X-Gm-Message-State: AB4q+uFZBLRANCyNvOSs7WnKi1nwdeOlSiafZdxDbqWDPkGZZue4DLuW
 woHfBTw6ROlcu670d4AboDBEwgJAT3LtYB5nbdIw4FHg/7XjYNEW3DxmQT8MqBNWDCtr4wI+Erg
 EX1vVBZI=
X-Gm-Gg: AZFdTZeOBWIQxaTL9dEE87wiPr2ruiim8cAQexTlGdjnGTP1ordwsul4reBSFdMV8px
 sEJRfN8JUxidrYVdQyzVPHre3H5lf/xoV6yIVM1DhkTA+rad8u1BGZ8v3LIdRD1zBsJCdASxhtV
 QS0Kg9YaU0BRJ5t/yYe0I3R4B/w+WSoJcytt4xbzmNINz9v43cL1x/9aW5uIiy9z9qAVPHyPftE
 BdDUY5gw5DnNrFOnDT71OD1WwngS0BiQNVHgaG/6UpNDeUZlwaE4EWtz162K2pdBFUyCxuv7mQD
 asHsIgGqqGRZPoJmXpENb05Z1wvmbL+B+8kCq2Ft5d2AgkXSwtwT6bptCH6rvyM/pIdFH5tSioO
 cmAjj48g9fUNdRUOpn3SE0kJSjCdqsT4kri9bTlhkfYt4+NxGjVqRHa4rg97rBmodjZag8LIPsH
 40nVbcgudUkjxNXrVhg0lYU4tI8vaJmt34i6jmFyimcDf0MP5JZKkUdAzV/AqSzU09YtFHjEzmz
 czlc+eL1OucKZRDBoOnQN///Mfcz1lnx/7sCL7V2wtXhdwsjB3OH7r+Wf4wxiu3KLrPEzRppMjy
 ypz1lnS36j79k3kCeF1uVJcz8WQhDX2SXnPc5ING69gRI20L+Ok30sZN
X-Received: by 2002:a05:701a:cc9e:20b0:1ba:e55e:a51f with SMTP id
 a92af1059eb24-1c8b5ef9b12mr34969691c88.8.1798882405510; 
 Sat, 02 Jan 2027 01:33:25 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:25 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 09/88] accel/tcg: Introduce tlb_lookup
Date: Sat,  2 Jan 2027 20:31:40 +1100
Message-ID: <20270102093259.2313570-10-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1236;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1236.google.com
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

Unify 3 instances of tlb lookup, through tlb_hit, tlbtree_hit,
and tlb_full_align.  Use structures to avoid too many arguments.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 335 ++++++++++++++++++++++-----------------------
 1 file changed, 163 insertions(+), 172 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 2d7b7a6a0d..ca08a12406 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1244,6 +1244,112 @@ static inline void cpu_unaligned_access(CPUState *cpu, vaddr addr,
                                           mmu_idx, retaddr);
 }
 
+typedef struct TLBLookupInput {
+    vaddr addr;
+    uintptr_t ra;
+    int memop_probe;
+    int size;
+    MMUAccessType access_type;
+    int mmu_idx;
+} TLBLookupInput;
+
+typedef struct TLBLookupOutput {
+    CPUTLBEntryFull *full;
+    void *haddr;
+    int flags;
+    bool did_tlb_fill;
+} TLBLookupOutput;
+
+static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
+                       const TLBLookupInput *i)
+{
+    CPUTLBDesc *desc = &cpu->neg.tlb.d[i->mmu_idx];
+    CPUTLBDescFast *fast = cpu_tlb_fast(cpu, i->mmu_idx);
+    vaddr addr = i->addr;
+    MMUAccessType access_type = i->access_type;
+    bool probe = i->memop_probe < 0;
+    MemOp memop = probe ? 0 : i->memop_probe;
+    bool did_tlb_fill = false;
+
+    /* Primary lookup in the fast tlb. */
+    CPUTLBEntry *entry = tlbfast_entry(fast, addr);
+    CPUTLBEntryFull *full = &desc->fulltlb[tlbfast_index(fast, addr)];
+    uint64_t cmp = tlb_read_idx(entry, access_type);
+    if (likely(tlb_hit(cmp, addr))) {
+        goto found;
+    }
+
+    /* Secondary lookup in the victim tlb. */
+    for (size_t vidx = 0; vidx < CPU_VTLB_SIZE; ++vidx) {
+        CPUTLBEntry *ventry = &desc->vtable[vidx];
+        CPUTLBEntryFull *vfull = &desc->vfulltlb[vidx];
+
+        cmp = tlb_read_idx(ventry, access_type);
+        if (tlb_hit(cmp, addr)) {
+            /* Found entry in victim tlb, swap tlb and iotlb.  */
+            CPUTLBEntry tmpe;
+            CPUTLBEntryFull tmpf;
+
+            qemu_spin_lock(&cpu->neg.tlb.c.lock);
+            copy_tlb_helper_locked(&tmpe, entry);
+            copy_tlb_helper_locked(entry, ventry);
+            copy_tlb_helper_locked(ventry, &tmpe);
+
+            tmpf = *full; *full = *vfull; *vfull = tmpf;
+            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
+            goto found;
+        }
+    }
+
+    /* Finally, query the target hook. */
+    if (!tlb_fill_align(cpu, addr, access_type, i->mmu_idx,
+                        memop, i->size, probe, i->ra)) {
+        tcg_debug_assert(probe);
+        return false;
+    }
+    did_tlb_fill = true;
+
+    entry = tlbfast_entry(fast, addr);
+    full = &desc->fulltlb[tlbfast_index(fast, addr)];
+    cmp = tlb_read_idx(entry, access_type);
+
+ found:
+    {
+        int flags = cmp & TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
+        flags |= entry->slow_flags[access_type];
+
+        /*
+         * With PAGE_WRITE_INV, we set TLB_INVALID_MASK immediately, to
+         * force the next access through tlb_fill_align.  If we've just
+         * called tlb_fill_align, we know that this entry is valid.
+         */
+        if (did_tlb_fill) {
+            flags &= ~TLB_INVALID_MASK;
+        } else {
+            /* Alignment has not been checked by tlb_fill_align. */
+            int a_bits = memop_tlb_alignment_bits(memop, flags & TLB_CHECK_ALIGNED);
+            if (unlikely(addr & ((1 << a_bits) - 1))) {
+                cpu_unaligned_access(cpu, addr, access_type, i->mmu_idx, i->ra);
+            }
+        }
+
+        *o = (TLBLookupOutput){
+            .full = full,
+            .haddr = (void *)((uintptr_t)addr + entry->addend),
+            .flags = flags,
+            .did_tlb_fill = did_tlb_fill,
+        };
+    }
+    return true;
+}
+
+static void tlb_lookup_nofail(CPUState *cpu, TLBLookupOutput *o,
+                              const TLBLookupInput *i)
+{
+    bool ok = tlb_lookup(cpu, o, i);
+    tcg_debug_assert(ok);
+}
+
 static MemoryRegionSection *
 io_prepare(hwaddr *out_offset, CPUState *cpu, CPUTLBEntryFull *full,
            vaddr addr, uintptr_t retaddr)
@@ -1276,39 +1382,6 @@ static void io_failed(CPUState *cpu, CPUTLBEntryFull *full, vaddr addr,
     }
 }
 
-/* Return true if ADDR is present in the victim tlb, and has been copied
-   back to the main tlb.  */
-static bool victim_tlb_hit(CPUState *cpu, size_t mmu_idx, size_t index,
-                           MMUAccessType access_type, vaddr page)
-{
-    size_t vidx;
-
-    assert_cpu_is_self_or_stopped(cpu);
-    for (vidx = 0; vidx < CPU_VTLB_SIZE; ++vidx) {
-        CPUTLBEntry *vtlb = &cpu->neg.tlb.d[mmu_idx].vtable[vidx];
-        uint64_t cmp = tlb_read_idx(vtlb, access_type);
-
-        if (cmp == page) {
-            /* Found entry in victim tlb, swap tlb and iotlb.  */
-            CPUTLBEntry tmptlb, *tlb = &cpu_tlb_fast(cpu, mmu_idx)->table[index];
-
-            qemu_spin_lock(&cpu->neg.tlb.c.lock);
-            copy_tlb_helper_locked(&tmptlb, tlb);
-            copy_tlb_helper_locked(tlb, vtlb);
-            copy_tlb_helper_locked(vtlb, &tmptlb);
-
-            CPUTLBEntryFull *f1 = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
-            CPUTLBEntryFull *f2 = &cpu->neg.tlb.d[mmu_idx].vfulltlb[vidx];
-            CPUTLBEntryFull tmpf;
-            tmpf = *f1; *f1 = *f2; *f2 = tmpf;
-            qemu_spin_unlock(&cpu->neg.tlb.c.lock);
-
-            return true;
-        }
-    }
-    return false;
-}
-
 static void notdirty_write(CPUState *cpu, vaddr mem_vaddr, unsigned size,
                            CPUTLBEntryFull *full, uintptr_t retaddr)
 {
@@ -1339,46 +1412,32 @@ static int probe_access_internal(CPUState *cpu, vaddr addr,
                                  void **phost, CPUTLBEntryFull **pfull,
                                  uintptr_t retaddr, bool check_mem_cbs)
 {
-    uintptr_t index = tlb_index(cpu, mmu_idx, addr);
-    CPUTLBEntry *entry = tlb_entry(cpu, mmu_idx, addr);
-    uint64_t tlb_addr = tlb_read_idx(entry, access_type);
-    vaddr page_addr = addr & TARGET_PAGE_MASK;
-    int flags = TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
+    TLBLookupInput i = {
+        .addr = addr,
+        .ra = retaddr,
+        .access_type = access_type,
+        .size = fault_size,
+        .memop_probe = nonfault ? -1 : 0,
+        .mmu_idx = mmu_idx,
+    };
+    TLBLookupOutput o;
+    int flags;
 
-    if (!tlb_hit_page(tlb_addr, page_addr)) {
-        if (!victim_tlb_hit(cpu, mmu_idx, index, access_type, page_addr)) {
-            if (!tlb_fill_align(cpu, addr, access_type, mmu_idx,
-                                0, fault_size, nonfault, retaddr)) {
-                /* Non-faulting page table read failed.  */
-                *phost = NULL;
-                *pfull = NULL;
-                return TLB_INVALID_MASK;
-            }
-
-            /* TLB resize via tlb_fill_align may have moved the entry.  */
-            index = tlb_index(cpu, mmu_idx, addr);
-            entry = tlb_entry(cpu, mmu_idx, addr);
-
-            /*
-             * With PAGE_WRITE_INV, we set TLB_INVALID_MASK immediately,
-             * to force the next access through tlb_fill_align.  We've just
-             * called tlb_fill_align, so we know that this entry *is* valid.
-             */
-            flags &= ~TLB_INVALID_MASK;
-        }
-        tlb_addr = tlb_read_idx(entry, access_type);
+    if (!tlb_lookup(cpu, &o, &i)) {
+        /* Non-faulting page table read failed.  */
+        *phost = NULL;
+        *pfull = NULL;
+        return TLB_INVALID_MASK;
     }
-    flags &= tlb_addr;
 
-    *pfull = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
-    flags |= entry->slow_flags[access_type];
+    *pfull = o.full;
+    flags = o.flags;
     if (check_mem_cbs && cpu_plugin_mem_cbs_enabled(cpu)) {
         flags |= TLB_FORCE_SLOW;
     }
 
     *phost = (flags & ~(TLB_WATCHPOINT | TLB_NOTDIRTY | TLB_CHECK_ALIGNED)
-              ? NULL
-              : (void *)((uintptr_t)addr + entry->addend));
+              ? NULL : o.haddr);
     return flags;
 }
 
@@ -1586,6 +1645,7 @@ typedef struct MMULookupPageData {
     vaddr addr;
     int flags;
     int size;
+    TLBLookupOutput o;
 } MMULookupPageData;
 
 typedef struct MMULookupLocals {
@@ -1611,51 +1671,21 @@ typedef struct MMULookupLocals {
 static bool mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
                         int mmu_idx, MMUAccessType access_type, uintptr_t ra)
 {
-    vaddr addr = data->addr;
-    uintptr_t index = tlb_index(cpu, mmu_idx, addr);
-    CPUTLBEntry *entry = tlb_entry(cpu, mmu_idx, addr);
-    uint64_t tlb_addr = tlb_read_idx(entry, access_type);
-    bool maybe_resized = false;
-    CPUTLBEntryFull *full;
-    int flags = TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
+    TLBLookupInput i = {
+        .addr = data->addr,
+        .ra = ra,
+        .access_type = access_type,
+        .memop_probe = memop,
+        .size = data->size,
+        .mmu_idx = mmu_idx,
+    };
 
-    /* If the TLB entry is for a different page, reload and try again.  */
-    if (!tlb_hit(tlb_addr, addr)) {
-        if (!victim_tlb_hit(cpu, mmu_idx, index, access_type,
-                            addr & TARGET_PAGE_MASK)) {
-            tlb_fill_align(cpu, addr, access_type, mmu_idx,
-                           memop, data->size, false, ra);
-            maybe_resized = true;
-            index = tlb_index(cpu, mmu_idx, addr);
-            entry = tlb_entry(cpu, mmu_idx, addr);
-            /*
-             * With PAGE_WRITE_INV, we set TLB_INVALID_MASK immediately,
-             * to force the next access through tlb_fill.  We've just
-             * called tlb_fill, so we know that this entry *is* valid.
-             */
-            flags &= ~TLB_INVALID_MASK;
-        }
-        tlb_addr = tlb_read_idx(entry, access_type);
-    }
+    tlb_lookup_nofail(cpu, &data->o, &i);
 
-    full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
-    flags = tlb_addr & (TLB_FLAGS_MASK & ~TLB_FORCE_SLOW);
-    flags |= entry->slow_flags[access_type];
-
-    if (likely(!maybe_resized)) {
-        /* Alignment has not been checked by tlb_fill_align. */
-        int a_bits = memop_tlb_alignment_bits(memop, flags & TLB_CHECK_ALIGNED);
-        if (unlikely(addr & ((1 << a_bits) - 1))) {
-            cpu_unaligned_access(cpu, addr, access_type, mmu_idx, ra);
-        }
-    }
-
-    data->full = full;
-    data->flags = flags;
-    /* Compute haddr speculatively; depending on flags it might be invalid. */
-    data->haddr = (void *)((uintptr_t)addr + entry->addend);
-
-    return maybe_resized;
+    data->full = data->o.full;
+    data->flags = data->o.flags;
+    data->haddr = data->o.haddr;
+    return data->o.did_tlb_fill;
 }
 
 /**
@@ -1776,51 +1806,27 @@ static bool mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
 static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
                                int size, uintptr_t retaddr)
 {
-    uintptr_t mmu_idx = get_mmuidx(oi);
-    MemOp mop = get_memop(oi);
-    uintptr_t index;
-    CPUTLBEntry *tlbe;
-    void *hostaddr;
-    CPUTLBEntryFull *full;
-    bool did_tlb_fill = false;
+    TLBLookupInput i = {
+        .addr = addr,
+        .ra = retaddr - GETPC_ADJ,
+        .access_type = MMU_DATA_STORE,
+        .memop_probe = get_memop(oi),
+        .mmu_idx = get_mmuidx(oi),
+    };
+    TLBLookupOutput o;
+    int wp_flags;
     int flags;
 
-    tcg_debug_assert(mmu_idx < NB_MMU_MODES);
-
-    /* Adjust the given return address.  */
-    retaddr -= GETPC_ADJ;
-
-    index = tlb_index(cpu, mmu_idx, addr);
-    tlbe = tlb_entry(cpu, mmu_idx, addr);
-
-    /* Check TLB entry and enforce page permissions.  */
-    flags = TLB_FLAGS_MASK;
-    if (!tlb_hit(tlb_addr_write(tlbe), addr)) {
-        if (!victim_tlb_hit(cpu, mmu_idx, index, MMU_DATA_STORE,
-                            addr & TARGET_PAGE_MASK)) {
-            tlb_fill_align(cpu, addr, MMU_DATA_STORE, mmu_idx,
-                           mop, size, false, retaddr);
-            did_tlb_fill = true;
-            index = tlb_index(cpu, mmu_idx, addr);
-            tlbe = tlb_entry(cpu, mmu_idx, addr);
-            /*
-             * With PAGE_WRITE_INV, we set TLB_INVALID_MASK immediately,
-             * to force the next access through tlb_fill.  We've just
-             * called tlb_fill, so we know that this entry *is* valid.
-             */
-            flags &= ~TLB_INVALID_MASK;
-        }
-    }
+    i.size = memop_size(i.memop_probe);
+    tlb_lookup_nofail(cpu, &o, &i);
 
     /*
      * Let the guest notice RMW on a write-only page.
      * We have just verified that the page is writable.
-     * Subpage lookups may have left TLB_INVALID_MASK set,
-     * but addr_read will only be -1 if PAGE_READ was unset.
      */
-    if (unlikely(tlbe->addr_read == -1)) {
-        tlb_fill_align(cpu, addr, MMU_DATA_LOAD, mmu_idx,
-                       0, size, false, retaddr);
+    if (unlikely(!(o.full->prot & PAGE_READ))) {
+        tlb_fill_align(cpu, addr, MMU_DATA_LOAD, i.mmu_idx,
+                       0, i.size, false, i.ra);
         /*
          * Since we don't support reads and writes to different
          * addresses, and we do have the proper page loaded for
@@ -1830,12 +1836,13 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
     }
 
     /* Enforce guest required alignment, if not handled by tlb_fill_align. */
-    if (!did_tlb_fill && (addr & ((1 << memop_alignment_bits(mop)) - 1))) {
-        cpu_unaligned_access(cpu, addr, MMU_DATA_STORE, mmu_idx, retaddr);
+    if (!o.did_tlb_fill
+        && (addr & ((1 << memop_alignment_bits(i.memop_probe)) - 1))) {
+        cpu_unaligned_access(cpu, addr, MMU_DATA_STORE, i.mmu_idx, i.ra);
     }
 
     /* Enforce qemu required alignment.  */
-    if (unlikely(addr & (size - 1))) {
+    if (unlikely(addr & (i.size - 1))) {
         /*
          * We get here if guest alignment was not requested, or was not
          * enforced by cpu_unaligned_access or tlb_fill_align above.
@@ -1845,42 +1852,26 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
         goto stop_the_world;
     }
 
-    /* Finish collecting tlb flags for both read and write. */
-    full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
-    flags &= tlbe->addr_read | tlb_addr_write(tlbe);
-    flags |= tlbe->slow_flags[MMU_DATA_STORE];
-    flags |= tlbe->slow_flags[MMU_DATA_LOAD];
-
     /* Notice an IO access or a needs-MMU-lookup access */
+    flags = o.flags;
     if (unlikely(flags & (TLB_MMIO | TLB_DISCARD_WRITE))) {
         /* There's really nothing that can be done to
            support this apart from stop-the-world.  */
         goto stop_the_world;
     }
 
-    hostaddr = (void *)((uintptr_t)addr + tlbe->addend);
-
     if (unlikely(flags & TLB_NOTDIRTY)) {
-        notdirty_write(cpu, addr, size, full, retaddr);
+        notdirty_write(cpu, addr, i.size, o.full, i.ra);
     }
 
-    if (unlikely(flags & TLB_WATCHPOINT)) {
-        int wp_flags = 0;
-
-        if (tlbe->slow_flags[MMU_DATA_STORE] & TLB_WATCHPOINT) {
-            wp_flags |= BP_MEM_WRITE;
-        }
-        if (tlbe->slow_flags[MMU_DATA_LOAD] & TLB_WATCHPOINT) {
-            wp_flags |= BP_MEM_READ;
-        }
-        cpu_check_watchpoint(cpu, addr, size,
-                             full->attrs, wp_flags, retaddr);
+    wp_flags = cpu_watchpoint_address_matches(cpu, addr, i.size);
+    if (unlikely(wp_flags)) {
+        cpu_check_watchpoint(cpu, addr, i.size, o.full->attrs, wp_flags, i.ra);
     }
-
-    return hostaddr;
+    return o.haddr;
 
  stop_the_world:
-    cpu_loop_exit_atomic(cpu, retaddr);
+    cpu_loop_exit_atomic(cpu, i.ra);
 }
 
 /*
-- 
2.53.0


