Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FA5606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WuO/IJwv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYi-0007GG-S9; Sat, 02 Jan 2027 04:37:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYg-00073t-G4
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:54 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYd-0006PQ-MU
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:54 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-386bd881d39so701053eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882670; x=1799487470;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GkUM9xYT1gqu4fwcMkMz2t9+6Q7FiFYczE9bbeqtfi8=;
 b=WuO/IJwva5BIPG1ev4Pc1oheBLRa3qbhEFfsw6qyL76JdPl+mmEYjhXGGgm3/T4Xuj
 wf/vvxigXvBgZ95sIeuS5EnJCdfKlmAMILvuQbnqeBW8m9KkJQySd2qWDU6jdBJAM3iE
 a8W6pOIW2reC5Mo3403sK9ouiWyczEDXbXUnCMcsg6JL/DcTt+t0+XHtfHK8ioecxEQa
 Ont39HducuxaBF1eHlOfZCMlQNY9DrAFjGDaYYN5IuGPknK0ezKMhn0sDDsv/AfwbzUQ
 yGa5SNNmC6uHL4IaE9hvyN6z3X775RL6CMFKQcfbz4b4R73VW1QwVK1rjUV/cOGy5im5
 0Ckw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882670; x=1799487470;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GkUM9xYT1gqu4fwcMkMz2t9+6Q7FiFYczE9bbeqtfi8=;
 b=Jb/1Phtq8Ji3gFUnE/iPmkfC7hPhzi08jZ4dn9ieudXACVVL277aNM7JESGm8SB1jN
 uEn/8FU4GY6zN9zw2TInHxMwOH3+e0m9aZrNxNxwmDonxI3fwlJ44g3vERutmdiZjbso
 neXvjppjdUfDrRU7KamGNwuS3p0x1jtdNYDahoJKmSaJcBGndAHqXDJ1hJL5UU/5GzMc
 xjjn3lPcZHxlxH28qW0zpuPqia9E7LGwhIOWSwKQuuKiEbiWVNKYVqcGp/Sh0KPbFUUS
 RJ7YbCxJEvFuwcIzAI38DPXxsLSUZszyIhFEguA+ShGAv5/Z3voEE0zxgIoKy8pCppNr
 cZdA==
X-Gm-Message-State: AB4q+uG90YkW61moHPv91fpZ4grwwRu6TNLVbDJn8tfOLZcqsOi0TJDu
 3E9IcR95NwpZihBaLJ/uDH1gYx78u+BcoVAX2Rj4nU7FpLoIEgqn9uhDgv6pJ/5AJW+rH7ReE86
 Zm0+xiRI=
X-Gm-Gg: AZFdTZe6baY3eD+wxcxKFoLOhWjNytg+Ne6wZQ6BrW1ZAKUCEmLK1VfrWCkUKIRMTu7
 zRHgOrZ3m+TI9ye66FGTtAksFn8zQsPgt2JyP1sy7UB1S7NFNuSsDGSrbVeYyRS053Ut2B8oyHl
 AmLWTDgRz2v8fgJdkjVr4ofiwR2okB4vUoajgWi5WkuVEdPWp7VMw8U6Cp/PqBLEZpVxRTXnWDq
 2wqR7uf6OBJc7eEZyvgt+p0bVTRpzJ3/8LBY85RbLEj2TVsbBOiplHHWj3Fd3sEPRZMtlfWaazc
 7McrwOY8ttY76p1ID0VjV8aPN6Hqqipt790OT1y57Y5EdJbDSmqn+MBZ9w/12eTbSAWxvJ4sWuB
 HNUMMhnV7MQrue94tfdK0lJB1ACrlgiLsU6I4WIOLqCuitMLKxUdiXv1RB7SDdSFmDe4o+bIA46
 KMM148KymVOOMwz4Def0Kr2+fwibcSa5fPfcuu9mCpIQQx6e3EjMTBisgR/iZXcl8nOQ3Kg5ZhL
 oM1L0S/kVAeYreql7vpZmLpv5T8D5sGFtmT2GaUSkubmjaKB0D7KtDO4Ph7iNr0uFwvFMA3NXqt
 29K3ZXTgF1YNibICo5KtX8dGOIj9sK5/CkyBKcKiOnocMCHJWvFzwuQ=
X-Received: by 2002:a05:7300:dc11:b0:387:4cfc:7ea0 with SMTP id
 5a478bee46e88-38b181e75efmr47295653eec.2.1798882669868; 
 Sat, 02 Jan 2027 01:37:49 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:49 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 47/88] accel/tcg: Drop addr argument to tlb_set_page_full
Date: Sat,  2 Jan 2027 20:32:18 +1100
Message-ID: <20270102093259.2313570-48-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1332.google.com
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

Pass addresses via full->{itree,ftree} instead.

Define a scheme by which it is easy to maintain behavour
with the simplistic tlb_set_page api, but also allows fully
flexible address translation ranges.

Use the simple scheme in all existing users of tlb_set_page_full.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/accel/tcg/cpu-ops.h |  14 +++++
 include/exec/cputlb.h       |   4 +-
 accel/tcg/cputlb.c          | 112 ++++++++++++++++++++----------------
 target/arm/ptw.c            |  12 ++++
 target/hppa/mem_helper.c    |  19 +++---
 target/sparc/mmu_helper.c   |  12 +++-
 6 files changed, 109 insertions(+), 64 deletions(-)

diff --git a/include/accel/tcg/cpu-ops.h b/include/accel/tcg/cpu-ops.h
index 08302499b3..7e84fdaab1 100644
--- a/include/accel/tcg/cpu-ops.h
+++ b/include/accel/tcg/cpu-ops.h
@@ -216,6 +216,20 @@ struct TCGCPUOps {
      * fault with respect to other potential faults from paging.
      * Zero may be passed for @memop to skip any alignment check
      * for non-memory-access operations such as probing.
+     *
+     * @out->itree.start == @out->itree.last, is considered a legacy encoding.
+     * If @out->lg_page_size is less than TARGET_PAGE_BITS, the result is
+     * considered a one-off translation and is not reused; the installed
+     * value of lg_page_size will be squashed to 0.
+     * itree.{start,last} and phys_page will be aligned to TARGET_PAGE_BITS.
+     * ftree.{start,last} will be aligned to lg_page_size.
+     *
+     * Preferrably, {itree,ftree}.{start,last} and phys_addr will be filled
+     * in exactly.  While the legacy encoding demands lg_page_size still be
+     * populated, its use is deprecated; unless the exact bounds are odd,
+     * a non-zero value can be used to signal that the entry is not one-off.
+     * The edge case of a single byte translation region will perforce
+     * match the legacy encoding above and be considered one-off.
      */
     bool (*tlb_fill_align)(CPUState *cpu, CPUTLBEntryFull *out, vaddr addr,
                            MMUAccessType access_type, int mmu_idx,
diff --git a/include/exec/cputlb.h b/include/exec/cputlb.h
index d65ced695b..3f64cc29c3 100644
--- a/include/exec/cputlb.h
+++ b/include/exec/cputlb.h
@@ -35,7 +35,6 @@ void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length);
  * tlb_set_page_full:
  * @cpu: CPU context
  * @mmu_idx: mmu index of the tlb to modify
- * @addr: virtual address of the entry to add
  * @full: the details of the tlb entry
  *
  * Add an entry to @cpu tlb index @mmu_idx.  All of the fields of
@@ -50,8 +49,7 @@ void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length);
  * single TARGET_PAGE_SIZE region is mapped; @full->lg_page_size is only
  * used by tlb_flush_page.
  */
-void tlb_set_page_full(CPUState *cpu, int mmu_idx, vaddr addr,
-                       CPUTLBEntryFull *full);
+void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full);
 
 /**
  * tlb_set_page_with_attrs:
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index c435336667..5792cae42d 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -768,37 +768,54 @@ static inline void tlb_set_compare(CPUTLBEntry *ent, vaddr address, int flags,
  * Called from TCG-generated code, which is under an RCU read-side
  * critical section.
  */
-void tlb_set_page_full(CPUState *cpu, int mmu_idx,
-                       vaddr addr, CPUTLBEntryFull *full)
+void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full)
 {
     CPUTLB *tlb = &cpu->neg.tlb;
     CPUTLBDesc *desc = &tlb->d[mmu_idx];
+    vaddr start = full->itree.start;
+    vaddr last = full->itree.last;
     MemoryRegionSection *section;
     MemoryRegion *mr;
     uintptr_t addend;
-    hwaddr iotlb, xlat, paddr_page;
+    hwaddr xlat;
     CPUTLBEntryFull *node;
-    vaddr addr_page, page_size;
     int asidx, prot;
 
     assert_cpu_is_self_or_stopped(cpu);
 
-    page_size = TARGET_PAGE_SIZE;
-    if (full->lg_page_size > TARGET_PAGE_BITS) {
-        page_size = 1ull << full->lg_page_size;
-    }
-    addr_page = addr & TARGET_PAGE_MASK;
-    paddr_page = full->phys_addr & TARGET_PAGE_MASK;
+    tcg_debug_assert(start <= last);
 
-    trace_tlb_set_page(addr_page, addr | ~TARGET_PAGE_MASK, full->lg_page_size, paddr_page, full->prot);
+    if (start == last) {
+        /*
+         * Legacy: a simplistic translation of tlb_set_page.
+         * Treat the translation as a single page and treat
+         * lg_page_size as the aligned region for flushing.
+         */
+        vaddr fmask = -1ull << MAX(full->lg_page_size, TARGET_PAGE_BITS);
+
+        full->ftree.start = start & fmask;
+        full->ftree.last = start | ~fmask;
+        full->itree.start = start & TARGET_PAGE_MASK;
+        full->itree.last = start | ~TARGET_PAGE_MASK;
+        start = full->itree.start;
+        last = full->itree.last;
+        full->phys_addr &= TARGET_PAGE_MASK;
+        if (full->lg_page_size < TARGET_PAGE_BITS) {
+            full->lg_page_size = 0;
+        }
+    } else {
+        g_assert_not_reached();
+    }
+
+    trace_tlb_set_page(start, last, full->lg_page_size,
+                       full->phys_addr, full->prot);
 
     prot = full->prot;
     asidx = cpu_asidx_from_attrs(cpu, full->attrs);
-    section = address_space_translate_for_tcg(cpu,
-                                              cpu_get_address_space(cpu, asidx),
-                                              paddr_page,
-                                              paddr_page + TARGET_PAGE_SIZE - 1,
-                                              full->attrs, &xlat, &prot);
+    section = (address_space_translate_for_tcg
+               (cpu, cpu_get_address_space(cpu, asidx),
+                full->phys_addr, full->phys_addr + last - start,
+                full->attrs, &xlat, &prot));
 
     /* We're asking for one TARGET_PAGE, which should always be available. */
     assert(section != NULL);
@@ -806,14 +823,12 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
 
     if (memory_region_is_ram(mr)) {
         addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
-        iotlb = memory_region_get_ram_addr(mr) + xlat;
+        xlat += memory_region_get_ram_addr(mr);
     } else if (memory_region_is_romd(mr)) {
         addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
-        iotlb = xlat;
     } else {
         /* I/O has no host memory; force the address to NULL. */
         addend = 0;
-        iotlb = xlat;
     }
 
     /*
@@ -829,47 +844,46 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     tlb->c.dirty |= 1 << mmu_idx;
 
     /* Replace an old IntervalTree entry, or create a new one. */
-    node = itree_lookup_addr(desc, addr_page);
+    node = itree_lookup_addr(desc, start);
     if (!node) {
         node = g_new(CPUTLBEntryFull, 1);
-        node->itree.start = addr_page;
-        node->itree.last = addr_page + TARGET_PAGE_SIZE - 1;
-        node->ftree.start = addr_page & ~(page_size - 1);
-        node->ftree.last = addr_page | (page_size - 1);
+        node->itree.start = start;
+        node->itree.last = last;
+        node->ftree.start = full->ftree.start;
+        node->ftree.last = full->ftree.last;
         interval_tree_insert(&node->itree, &desc->iroot);
         interval_tree_insert(&node->ftree, &desc->froot);
-    } else if (node->lg_page_size != full->lg_page_size) {
-        interval_tree_remove(&node->ftree, &desc->froot);
-        node->ftree.start = addr_page & ~(page_size - 1);
-        node->ftree.last = addr_page | (page_size - 1);
-        interval_tree_insert(&node->ftree, &desc->froot);
+    } else {
+        assert(node->itree.start == start);
+        assert(node->itree.last == last);
+        if (node->ftree.start != full->ftree.start ||
+            node->ftree.last != full->ftree.last) {
+            interval_tree_remove(&node->ftree, &desc->froot);
+            node->ftree.start = full->ftree.start;
+            node->ftree.last = full->ftree.last;
+            interval_tree_insert(&node->ftree, &desc->froot);
+        }
     }
 
     /*
      * Copy the bulk of full into node without disturbing the
      * interval tree linkage in node->{itree,ftree}.
-     * The input full->[if]tree are so far unused.
      */
     memcpy(node, full, offsetof(CPUTLBEntryFull, itree));
     full = node;
 
     /*
-     * When memory region is ram, iotlb contains a TARGET_PAGE_BITS
-     * aligned ram_addr_t of the page base of the target RAM.
-     * Otherwise, iotlb contains a TARGET_PAGE_BITS aligned
-     * offset within section->mr of the page base (I/O, ROMD)
+     * When memory region is ram, iotlb contains the ram_addr_t of the
+     * page base of the target RAM.  Otherwise, xlat contains an
+     * offset within section->mr of the page base (I/O, ROMD).
      *
-     * We subtract addr_page (which is page aligned and thus won't
-     * disturb the low bits) to give an offset which can be added to the
-     * (non-page-aligned) vaddr of the eventual memory access to get
-     * the MemoryRegion offset for the access. Note that the vaddr we
-     * subtract here is that of the page base, and not the same as the
-     * vaddr we add back in io_prepare()/get_page_addr_code().
+     * We subtract start to give an offset which can be added to the
+     * vaddr of the eventual memory access to get the MemoryRegion offset
+     * for the access.
      */
     full->section = section;
-    full->xlat_offset = iotlb - addr_page;
-    full->host_offset = addend - addr_page;
-    full->phys_addr = paddr_page;
+    full->xlat_offset = xlat - start;
+    full->host_offset = addend - start;
     full->xlat_prot = prot;
 
     /*
@@ -884,6 +898,8 @@ void tlb_set_page_with_attrs(CPUState *cpu, vaddr addr,
                              int mmu_idx, vaddr size)
 {
     CPUTLBEntryFull full = {
+        .itree.start = addr,
+        .itree.last = addr,
         .phys_addr = paddr,
         .attrs = attrs,
         .prot = prot,
@@ -891,7 +907,7 @@ void tlb_set_page_with_attrs(CPUState *cpu, vaddr addr,
     };
 
     assert(is_power_of_2(size));
-    tlb_set_page_full(cpu, mmu_idx, addr, &full);
+    tlb_set_page_full(cpu, mmu_idx, &full);
 }
 
 void tlb_set_page(CPUState *cpu, vaddr addr,
@@ -941,7 +957,7 @@ static bool tlb_fill_align(CPUState *cpu, vaddr addr, MMUAccessType type,
     if (ops->tlb_fill_align) {
         if (ops->tlb_fill_align(cpu, &full, addr, type, mmu_idx,
                                 memop, size, probe, ra)) {
-            tlb_set_page_full(cpu, mmu_idx, addr, &full);
+            tlb_set_page_full(cpu, mmu_idx, &full);
             return true;
         }
     } else {
@@ -1012,7 +1028,7 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     full = itree_lookup_addr(desc, addr);
     if (full
         && full->xlat_prot & (1 << access_type)
-        && full->lg_page_size >= TARGET_PAGE_BITS) {
+        && full->lg_page_size != 0) {
         goto found_itree;
     }
 
@@ -1040,7 +1056,7 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
         int prot = full->xlat_prot;
 
         read_flags = full->tlb_fill_flags;
-        if (full->lg_page_size < TARGET_PAGE_BITS) {
+        if (full->lg_page_size == 0) {
             /* Repeat the MMU check and TLB fill on every access.  */
             read_flags |= TLB_INVALID_MASK;
         }
@@ -1353,7 +1369,7 @@ tb_page_addr_t get_page_addr_code_hostp(CPUArchState *env, vaddr addr,
         return -1;
     }
 
-    if (full->lg_page_size < TARGET_PAGE_BITS) {
+    if (full->lg_page_size == 0) {
         *hostp = NULL;
         return -1;
     }
diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index d6e1339b4d..2ce85655a3 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -3776,6 +3776,14 @@ static bool get_phys_addr_twostage(CPUARMState *env, S1Translate *ptw,
         return ret;
     }
 
+    /*
+     * TODO: Legacy encoding where only lg_page_size is significant.
+     * Reset to the S1 address which was overwritten by the S2 call
+     * to get_phys_addr_nogpc.
+     */
+    result->f.itree.start = address;
+    result->f.itree.last = address;
+
     /*
      * If either S1 or S2 returned a result smaller than TARGET_PAGE_SIZE,
      * this means "don't put this in the TLB"; in this case, return a
@@ -3839,6 +3847,10 @@ static bool get_phys_addr_nogpc(CPUARMState *env, S1Translate *ptw,
     ARMMMUIdx mmu_idx = ptw->in_mmu_idx;
     ARMMMUIdx s1_mmu_idx;
 
+    /* TODO: Legacy encoding where only lg_page_size is significant.  */
+    result->f.itree.start = address;
+    result->f.itree.last = address;
+
     /*
      * The page table entries may downgrade Secure to NonSecure, but
      * cannot upgrade a NonSecure translation regime's attributes
diff --git a/target/hppa/mem_helper.c b/target/hppa/mem_helper.c
index 7a316f59ea..2207d3edf9 100644
--- a/target/hppa/mem_helper.c
+++ b/target/hppa/mem_helper.c
@@ -499,17 +499,16 @@ bool hppa_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr addr,
 
     /*
      * Success!  Store the translation into the QEMU TLB.
-     * Note that we always install a single-page entry, because that
-     * is what works best with softmmu -- anything else will trigger
-     * the large page protection mask.  We do not require this,
-     * because we record the large page here in the hppa tlb.
+     * TODO: Report the entire translation, not just a single page.
      */
-    memset(out, 0, sizeof(*out));
-    out->phys_addr = phys;
-    out->prot = prot;
-    out->attrs = MEMTXATTRS_UNSPECIFIED;
-    out->lg_page_size = TARGET_PAGE_BITS;
-
+    *out = (CPUTLBEntryFull) {
+        .itree.start = addr,
+        .itree.last = addr,
+        .phys_addr = phys,
+        .prot = prot,
+        .attrs = MEMTXATTRS_UNSPECIFIED,
+        .lg_page_size = TARGET_PAGE_BITS,
+    };
     return true;
 }
 
diff --git a/target/sparc/mmu_helper.c b/target/sparc/mmu_helper.c
index 2c6fdbb913..7f15a28584 100644
--- a/target/sparc/mmu_helper.c
+++ b/target/sparc/mmu_helper.c
@@ -229,6 +229,9 @@ bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     assert(!probe);
 
     address &= TARGET_PAGE_MASK;
+    full.itree.start = address;
+    full.itree.last = address;
+
     error_code = get_physical_address(env, &full, &access_index,
                                       address, access_type, mmu_idx);
     vaddr = address;
@@ -237,7 +240,7 @@ bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                       "Translate at %" VADDR_PRIx " -> "
                       HWADDR_FMT_plx ", vaddr " TARGET_FMT_lx "\n",
                       address, phys_addr_from_full(&full, address), vaddr);
-        tlb_set_page_full(cs, mmu_idx, vaddr, &full);
+        tlb_set_page_full(cs, mmu_idx, &full);
         return true;
     }
 
@@ -253,7 +256,7 @@ bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
            neverland. Fake/overridden mappings will be flushed when
            switching to normal mode. */
         full.prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
-        tlb_set_page_full(cs, mmu_idx, vaddr, &full);
+        tlb_set_page_full(cs, mmu_idx, &full);
         return true;
     } else {
         if (access_type == MMU_INST_FETCH) {
@@ -785,6 +788,9 @@ bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     int error_code = 0, access_index;
 
     address &= TARGET_PAGE_MASK;
+    full.itree.start = address;
+    full.itree.last = address;
+
     error_code = get_physical_address(env, &full, &access_index,
                                       address, access_type, mmu_idx);
     if (likely(error_code == 0)) {
@@ -793,7 +799,7 @@ bool sparc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                                    mmu_idx, env->tl,
                                    env->dmmu.mmu_primary_context,
                                    env->dmmu.mmu_secondary_context);
-        tlb_set_page_full(cs, mmu_idx, address, &full);
+        tlb_set_page_full(cs, mmu_idx, &full);
         return true;
     }
     if (probe) {
-- 
2.53.0


