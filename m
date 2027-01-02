Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D98606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f/0bXcgn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYm-0007dZ-RE; Sat, 02 Jan 2027 04:38:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYi-0007G1-HX
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:56 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYf-0006ja-Sr
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:56 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso15909447eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882672; x=1799487472;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Msm2InN2uQ4xZdVUlwe0e6716mSXFj8hW6FbA8jFnhY=;
 b=f/0bXcgnTW1hr/yOkork/WVZieC4CTKQuOWLGqq04bOjvb7N33buqmfjZCC79EnYut
 +KrtidPtFP2o1ftpiY32nmo6kb1yRLnJWmpbTMpnb6E3D+4DBOXqnqjXEg4sA4IXcpVl
 T8JyoKOncsPfydwOQuDD0lAqz16vNYm6rE0WD0o6vyLQfvTC7/TnhKZXXRfQXZ5c8y4M
 2dUzWtFh4YfYnUWLvuavxwnfO+zO0PHCfQI/PLPSazpJqSVyZL6hdy+IQND5Ut33mOTc
 Pev94CJRkSSUMOgLKlbrkiWIX/8BPgjU/Xndwq1dh+i5wPCM3SHxD3yPUVb68nuYh+1B
 1GwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882672; x=1799487472;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Msm2InN2uQ4xZdVUlwe0e6716mSXFj8hW6FbA8jFnhY=;
 b=qXmrIiAYmwuXm0M8yqdauOlOLv04inGO8ELV4i/GwWCr4vuGVN1fIz7+dRcDpc7zhB
 6nXvmhSQO5IIdMxTcIErdn/ot14T+dyzONXG7z4AzmFO/nyz4h1MsQfcdSLbSDBG4TdG
 J4VzSg0uahxQl+eVD8piOytm1t51ectMg7NNSh2ELm7v8fhKl6lrGb2Gq52ufX98loCo
 XO0YsQhH/V3UmzYqjAvm6MhG2QjoK69Wlv5uZ50CSSpaTAyu4ppxbco2U5W5rRsl0pEX
 HmncUpwGJan1Awq88lJg4004IaXZUP0//igBjOry1RlHhZ1NIUr/4uXS9hS3MSgsbVxo
 r2kw==
X-Gm-Message-State: AB4q+uGTOxERcEVgSzrbdcLea56zzDmwVbcJVcf6g2MTPrHKMseygeku
 b3un9nWjdhBPIZVomGGB1Duyih1MVcnJQ5bTE33AKrZr7Ty2fX4GPpD20Mji9HTRyIx4AWIod57
 32PNqfQ8=
X-Gm-Gg: AZFdTZcSkpg/TA/qsMNk1JRkxinDqxQX70YGdB5i9DezgtbukwlhzAccdfuJ4aV6AEj
 xHRGaCBy4gcCkgKm4T5bZkGQxSdaUJCrJrrZRsHDIQiKz/u8ibyOmeWj4uHwouvOfd+QWD/C8vw
 rh2Tg/9UVjAZk5YNH0vtUiEI6Sy1lnKJKAaX1dEQTRXdZTW8AT7+qzkav7ouFsUDqb2VvWzSH4Y
 4pp9QqYSEL4cGaa72NlmhPqioTCDOtHXoniJbvkDqAqhPsZpC1v+HejdHyZ3beKSYfQ7aXafyp7
 45LcIis0pV9VUisopHYpRNkvB9q8Q17oxBVdsnu9lNYjO5UgmLnWSxFTO7CUCKWgInEvIxqRXiY
 aMG1KuEBlA4ahfI+8iB4YSTAEkBpJmkZjJJkOXUP3Bw+i7jKyPedgo8YgWUoAIzGE7q+NlxnB2Z
 opKefKbL0eSLsTAUwigubSpJVKrH/TSdedkh6y17DWuFaXlpa4qrzRcXJ3R2/VYF8aY1WSK5C12
 nIfovWPn8FZ3zDk9Xi2JsHfVImEe3TQXxhPkTsoWkAyuFq6FcuG9hw1n0Mr4ew2SKgGWMBVQPKm
 LaozHpGhUjKyH15F7p5QpDjh6Xes3Q/PanPTvauYenSD5N3SAozMlkk=
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id
 5a478bee46e88-38b181e6befmr45285097eec.4.1798882672007; 
 Sat, 02 Jan 2027 01:37:52 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:51 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 48/88] accel/tcg: Allow arbtrary bounds in CPUTLBEntryFull
Date: Sat,  2 Jan 2027 20:32:19 +1100
Message-ID: <20270102093259.2313570-49-richard.henderson@linaro.com>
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

Allow itree.{start,last} to describe an arbitrary range, from a single
byte to the entire address space.  When we create a CPUTLBEntry from the
CPUTLBEntryFull, install the single TARGET_PAGE_SIZE for the address in
the larger region.

Rename some CPUTLBEntryFull members to reinforce the change in usage.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/tlb-common.h |  21 +++--
 accel/tcg/cputlb.c        | 173 +++++++++++++++++++++++++++-----------
 2 files changed, 136 insertions(+), 58 deletions(-)

diff --git a/include/exec/tlb-common.h b/include/exec/tlb-common.h
index f0d1afff97..2703ec6012 100644
--- a/include/exec/tlb-common.h
+++ b/include/exec/tlb-common.h
@@ -76,23 +76,28 @@ typedef struct CPUTLBDescFast {
  * also why we don't want to combine the two structs.
  */
 struct CPUTLBEntryFull {
-    /* @section contains physical section. */
-    MemoryRegionSection *section;
+    /*
+     * @single_section contains physical section, if a single section
+     * covers the entire translation range of @itree.
+     */
+    MemoryRegionSection *single_section;
 
     /*
-     * @xlat_offset: TARGET_PAGE_BITS aligned offset which must be added to
-     * the virtual address to obtain:
+     * @single_xlat_offset: offset which must be added to the virtual
+     * address to obtain:
      *   + the ram_addr_t of the target RAM (if the physical section
      *     number is PHYS_SECTION_NOTDIRTY or PHYS_SECTION_ROM)
      *   + the offset within the target MemoryRegion (otherwise)
+     * Set only if @single_section is non-NULL.
      */
-    hwaddr xlat_offset;
+    hwaddr single_xlat_offset;
 
     /*
-     * @host_offset: TARGET_PAGE_BITS aligned offset which must be added to
-     * the virtual address to obtain the host address of the target RAM.
+     * @single_host_offset: offset which must be added to the virtual
+     * address to obtain the host address of the target RAM.
+     * Set only if @single_section is non-NULL.
      */
-    uintptr_t host_offset;
+    uintptr_t single_host_offset;
 
     /*
      * @phys_addr contains the physical address in the address space
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 5792cae42d..eb71ff6ced 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -761,12 +761,8 @@ static inline void tlb_set_compare(CPUTLBEntry *ent, vaddr address, int flags,
 }
 
 /*
- * Add a new TLB entry. At most one entry for a given virtual address
- * is permitted. Only a single TARGET_PAGE_SIZE region is mapped, the
- * supplied size is only used by tlb_flush_page.
- *
- * Called from TCG-generated code, which is under an RCU read-side
- * critical section.
+ * Add a new TLB entry.
+ * At most one entry for a given virtual address is permitted.
  */
 void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full)
 {
@@ -775,7 +771,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full)
     vaddr start = full->itree.start;
     vaddr last = full->itree.last;
     MemoryRegionSection *section;
-    MemoryRegion *mr;
     uintptr_t addend;
     hwaddr xlat;
     CPUTLBEntryFull *node;
@@ -804,7 +799,8 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full)
             full->lg_page_size = 0;
         }
     } else {
-        g_assert_not_reached();
+        tcg_debug_assert(full->ftree.start <= start);
+        tcg_debug_assert(last <= full->ftree.last);
     }
 
     trace_tlb_set_page(start, last, full->lg_page_size,
@@ -817,18 +813,22 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full)
                 full->phys_addr, full->phys_addr + last - start,
                 full->attrs, &xlat, &prot));
 
-    /* We're asking for one TARGET_PAGE, which should always be available. */
-    assert(section != NULL);
-    mr = section->mr;
-
-    if (memory_region_is_ram(mr)) {
-        addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
-        xlat += memory_region_get_ram_addr(mr);
-    } else if (memory_region_is_romd(mr)) {
-        addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
+    if (unlikely(section == NULL)) {
+        /* If asking for one TARGET_PAGE, it should always be available. */
+        assert(full->lg_page_size > TARGET_PAGE_BITS);
+        addend = xlat = 0;
     } else {
-        /* I/O has no host memory; force the address to NULL. */
-        addend = 0;
+        MemoryRegion *mr = section->mr;
+
+        if (memory_region_is_ram(mr)) {
+            addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
+            xlat += memory_region_get_ram_addr(mr);
+        } else if (memory_region_is_romd(mr)) {
+            addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
+        } else {
+            /* I/O has no host memory; force the address to NULL. */
+            addend = 0;
+        }
     }
 
     /*
@@ -843,35 +843,56 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full)
     /* Note that the tlb is no longer clean.  */
     tlb->c.dirty |= 1 << mmu_idx;
 
-    /* Replace an old IntervalTree entry, or create a new one. */
-    node = itree_lookup_addr(desc, start);
+    /*
+     * Replace an old IntervalTree entry, or create a new one.
+     * A common case is replacing an existing page with different
+     * permissions (e.g. software dirty page tracking adding write),
+     * so look out for an exact replacement.
+     */
+    node = itree_lookup_range(desc, start, last);
     if (!node) {
-        node = g_new(CPUTLBEntryFull, 1);
-        node->itree.start = start;
-        node->itree.last = last;
-        node->ftree.start = full->ftree.start;
-        node->ftree.last = full->ftree.last;
+        node = g_memdup2(full, sizeof(*full));
+        interval_tree_insert(&node->itree, &desc->iroot);
+        interval_tree_insert(&node->ftree, &desc->froot);
+    } else if (start != node->itree.start || last != node->itree.last) {
+        /*
+         * Drop all overlapping entries from the itree.
+         * Retain one node to avoid reallocation.
+         */
+        while (1) {
+            CPUTLBEntryFull *next;
+
+            interval_tree_remove(&node->itree, &desc->iroot);
+            interval_tree_remove(&node->ftree, &desc->froot);
+            next = itree_lookup_range(desc, start, last);
+            if (!next) {
+                break;
+            }
+            g_free(node);
+            node = next;
+        }
+        *node = *full;
         interval_tree_insert(&node->itree, &desc->iroot);
         interval_tree_insert(&node->ftree, &desc->froot);
     } else {
-        assert(node->itree.start == start);
-        assert(node->itree.last == last);
-        if (node->ftree.start != full->ftree.start ||
-            node->ftree.last != full->ftree.last) {
+        /*
+         * Check for changes in the flush interval, but overlaps
+         * between nodes there are perfectly fine.
+         */
+        if (node->ftree.start != full->ftree.start
+            || node->ftree.last != full->ftree.last) {
             interval_tree_remove(&node->ftree, &desc->froot);
             node->ftree.start = full->ftree.start;
             node->ftree.last = full->ftree.last;
             interval_tree_insert(&node->ftree, &desc->froot);
         }
+        /*
+         * Copy the bulk of full into node without disturbing the
+         * interval tree linkage in node->{itree,ftree}.
+         */
+        memcpy(node, full, offsetof(CPUTLBEntryFull, itree));
     }
 
-    /*
-     * Copy the bulk of full into node without disturbing the
-     * interval tree linkage in node->{itree,ftree}.
-     */
-    memcpy(node, full, offsetof(CPUTLBEntryFull, itree));
-    full = node;
-
     /*
      * When memory region is ram, iotlb contains the ram_addr_t of the
      * page base of the target RAM.  Otherwise, xlat contains an
@@ -881,10 +902,10 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full)
      * vaddr of the eventual memory access to get the MemoryRegion offset
      * for the access.
      */
-    full->section = section;
-    full->xlat_offset = xlat - start;
-    full->host_offset = addend - start;
-    full->xlat_prot = prot;
+    node->single_section = section;
+    node->single_xlat_offset = xlat - start;
+    node->single_host_offset = addend - start;
+    node->xlat_prot = prot;
 
     /*
      * Finished installing the full tlb entry.  The fast tlb entry will be
@@ -1050,14 +1071,66 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     /* Construct the fast tlb entry from the full entry. */
     {
         int read_flags, write_flags, wp_flags;
-        MemoryRegionSection *section = full->section;
-        MemoryRegion *mr = section->mr;
+        MemoryRegionSection *section = full->single_section;
         vaddr addr_page = addr & TARGET_PAGE_MASK;
-        int prot = full->xlat_prot;
+        MemoryRegion *mr;
+        uintptr_t host_offset;
+        hwaddr xlat_offset;
+        int prot;
+
+        if (likely(section != NULL)) {
+            /* A single section covers the entire full tlb: reuse it. */
+            mr = section->mr;
+            host_offset = full->single_host_offset;
+            xlat_offset = full->single_xlat_offset;
+            prot = full->xlat_prot;
+        } else {
+            /*
+             * The full tlb covers multiple MemoryRegionSection.
+             * Ask for the section that covers this single page.
+             */
+            int asidx = cpu_asidx_from_attrs(cpu, full->attrs);
+            AddressSpace *as = cpu_get_address_space(cpu, asidx);
+            hwaddr phys_page = full->phys_addr - full->itree.start + addr_page;
+            hwaddr iotlb, xlat;
+            uintptr_t addend;
+
+            prot = full->prot;
+            section = address_space_translate_for_tcg
+                          (cpu, as, phys_page,
+                           phys_page + TARGET_PAGE_SIZE - 1,
+                           full->attrs, &xlat, &prot);
+
+            /* One TARGET_PAGE should always be available. */
+            assert(section != NULL);
+            mr = section->mr;
+
+            if (memory_region_is_ram(mr)) {
+                addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
+                iotlb = memory_region_get_ram_addr(mr) + xlat;
+            } else if (memory_region_is_romd(mr)) {
+                addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
+                iotlb = xlat;
+            } else {
+                /* I/O has no host memory; force the address to NULL. */
+                addend = 0;
+                iotlb = xlat;
+            }
+
+            host_offset = addend - addr_page;
+            xlat_offset = iotlb - addr_page;
+        }
 
         read_flags = full->tlb_fill_flags;
-        if (full->lg_page_size == 0) {
-            /* Repeat the MMU check and TLB fill on every access.  */
+
+        /*
+         * If the full tlb entry does not completely cover this
+         * TARGET_PAGE_SIZE range, mark invalid so that we come
+         * back and check the TLB on every access.  This is for
+         * range-based translations like Arm MPU or RISC-V PMP.
+         */
+        if (addr_page < full->itree.start ||
+            full->itree.last < addr_page + TARGET_PAGE_SIZE - 1) {
             read_flags |= TLB_INVALID_MASK;
         }
 
@@ -1071,7 +1144,7 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
                 if (section->readonly) {
                     write_flags |= TLB_DISCARD_WRITE;
                 } else {
-                    hwaddr iotlb = full->xlat_offset + addr_page;
+                    hwaddr iotlb = xlat_offset + addr_page;
                     if (physical_memory_is_clean(iotlb)) {
                         write_flags |= TLB_NOTDIRTY;
                     }
@@ -1094,10 +1167,10 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
 
         qemu_spin_lock(&cpu->neg.tlb.c.lock);
 
-        entry->addend = full->host_offset;
+        entry->addend = host_offset;
         entry->full = full;
-        entry->mr = full->section->mr;
-        entry->xlat_offset = full->xlat_offset;
+        entry->mr = mr;
+        entry->xlat_offset = xlat_offset;
 
         tlb_set_compare(entry, addr_page, read_flags,
                         MMU_INST_FETCH, prot & PAGE_EXEC);
-- 
2.53.0


