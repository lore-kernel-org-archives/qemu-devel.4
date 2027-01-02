Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AF7606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WrX6DC6n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvb2-00049c-Vx; Sat, 02 Jan 2027 04:40:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZV-00009l-Ha
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:47 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZS-0005Ao-Mp
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:45 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-38aa42d64daso15701025eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882721; x=1799487521;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cJ1+gCeTXS27SWSyPGFUKxoUVLOst6Rp/xZDTGi1AiM=;
 b=WrX6DC6n+gRmhzVQD1x/n1hh5IaEd+WwpS+7xiSiTj/jHBcZ6Qoym5rGL738Mj/fhf
 ic3g/0z7StG4EE+I+YNecHmvtE9+G0KlvmcKrkkJh2wtHuIuayvX6wIxYaCTR7YFPInP
 MZKgYMcCbNbSiPpxRjBfMN3Z12g5qx5nP666n/2KmnR46PkFLIzmtYhrEQCcyauV3UO5
 nbQdxqwVotobYfPKI4dPmFiRNzyWojOoZ8O2h2+Sho+41jfJU4RBX2tIMW+dRjfCA7jS
 FCCBX77H6MxVAzsUBcmojqrvnnSXxn26j3tOje0+WQLX3zVe3TADTCMzzkbWRxMFUsXR
 5fwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882721; x=1799487521;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=cJ1+gCeTXS27SWSyPGFUKxoUVLOst6Rp/xZDTGi1AiM=;
 b=HF3R3aF6vfigntKtjde2G8YSQHf+xgRdQSMfChyvve7c/akmiCYB4KZyCkyNXUu+tI
 jy+IIeYinuAPifkeFxhdpnlVpbYbt+FPXUvpeiO7C05wtZb3+CIlMVtCrdcu26QO92sg
 OPC/wTZas/kder1yPfniWRNmkrVhKEO73OeqAGeuOC6zR6ugrX6gTRAk7WoIjFkp+iiD
 Y5t0g2QYVxu68WASGC5wkpubzDcbjgMHzNvjBg2kclD+rj8npRu7PqdZfgWRP5WAbFvl
 yt3mn2rygLCpHbQfht4QSNBxIa0KoIYqzHNErYNmQwMb4Rr2ssUNFGQQ6FsJEWMMb5AE
 07vg==
X-Gm-Message-State: AB4q+uGU/wfv15Nvli8LHLx4Q+E3LOrzT9Y/Dji97bWdaCpPsnFVMRaI
 3vaNWX7BIAptep3LwmwSoqqKf0hWkvpzLdxkgT5FIqPyTSYQ9hQux9ghzn4HfgcVWRvG57FQTdO
 cBgYm5zs=
X-Gm-Gg: AZFdTZdl6b6bBhy2cw/FCWemJjP+rp2rS+iaEjIwLMSyGjyDjFalDz3D6PSsCXx+81H
 B/YGsvJiKzIvnhz7Juu2yP2lrVJyYJ6MTZgDFqPj/TaM4/k+ISEDGYidwpzfVNk/YPgK8Zq9jXc
 e0SUVRJuGSe2luwt5ubnunoyhmJlN2h3sRIdmoZ7jZcReIdtOLzlmzL2EChw4Ky5q0biVIua5Cy
 Wq9HhYDVBMXINUMKUKpbfjOjzIbVEqd5BCWaR786FSQ3pORh4x1pz+9dIuPj3Ixa843YYnZcFFl
 ZmBtPn78mzbt8LBLHjzpNbFaMeQXhtITWYeeaMDsDfNwHzldUUcuYDFZ6wL/FPdO22sZlukioUA
 /BgL02SY0oFXTHceITiUJNquZYWokDfUVX2X1geSksi+ZaMsKiDmDlHrcyJFYDMXrpySBh9nTf5
 ZVwhbjlsFn/39jBnZYJdNCsal/UywNH8SvZU1KJTc4PQjiYZ2MhEMRAyuIKCwk3D3fT9p5NC124
 kXuouGODXITCKbexrHHIFG3/64UooKHCaNRB04fdUXzBoFqSqa9gT9hug3dyXRYFghfuBrqj1LS
 HkcPy6zLgVRor+bma4fd0AUVSNVp7sGNBIFv6LJaPYLRSCmOIW8w/1E=
X-Received: by 2002:a05:7300:7256:b0:38a:44df:5d19 with SMTP id
 5a478bee46e88-38b277eaaa9mr46083406eec.19.1798882720863; 
 Sat, 02 Jan 2027 01:38:40 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:40 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 71/88] accel/tcg: Merge tlb_set_page_full into tlb_lookup
Date: Sat,  2 Jan 2027 20:32:42 +1100
Message-ID: <20270102093259.2313570-72-richard.henderson@linaro.com>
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 293 ++++++++++++++++++++-------------------------
 1 file changed, 133 insertions(+), 160 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 95ab14614e..235f2c09a8 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -760,160 +760,6 @@ static inline void tlb_set_compare(CPUTLBEntry *ent, vaddr address, int flags,
     ent->slow_flags[access_type] = flags;
 }
 
-/*
- * Add a new TLB entry.
- * At most one entry for a given virtual address is permitted.
- */
-static void tlb_set_page_full(CPUState *cpu, int mmu_idx, CPUTLBEntryFull *full)
-{
-    CPUTLB *tlb = &cpu->neg.tlb;
-    CPUTLBDesc *desc = &tlb->d[mmu_idx];
-    vaddr start = full->itree.start;
-    vaddr last = full->itree.last;
-    MemoryRegionSection *section;
-    uintptr_t addend;
-    hwaddr xlat;
-    CPUTLBEntryFull *node;
-    int asidx, prot;
-
-    assert_cpu_is_self_or_stopped(cpu);
-
-    tcg_debug_assert(start <= last);
-
-    if (start == last) {
-        /*
-         * Legacy: a simplistic translation of tlb_set_page.
-         * Treat the translation as a single page and treat
-         * lg_page_size as the aligned region for flushing.
-         */
-        vaddr fmask = -1ull << MAX(full->lg_page_size, TARGET_PAGE_BITS);
-
-        full->ftree.start = start & fmask;
-        full->ftree.last = start | ~fmask;
-        full->itree.start = start & TARGET_PAGE_MASK;
-        full->itree.last = start | ~TARGET_PAGE_MASK;
-        start = full->itree.start;
-        last = full->itree.last;
-        full->phys_addr &= TARGET_PAGE_MASK;
-        if (full->lg_page_size < TARGET_PAGE_BITS) {
-            full->lg_page_size = 0;
-        }
-    } else {
-        tcg_debug_assert(full->ftree.start <= start);
-        tcg_debug_assert(last <= full->ftree.last);
-    }
-
-    trace_tlb_set_page(start, last, full->lg_page_size,
-                       full->phys_addr, full->prot);
-
-    prot = full->prot;
-    asidx = cpu_asidx_from_attrs(cpu, full->attrs);
-    section = (address_space_translate_for_tcg
-               (cpu, cpu_get_address_space(cpu, asidx),
-                full->phys_addr, full->phys_addr + last - start,
-                full->attrs, &xlat, &prot));
-
-    if (unlikely(section == NULL)) {
-        /* If asking for one TARGET_PAGE, it should always be available. */
-        assert(full->lg_page_size > TARGET_PAGE_BITS);
-        addend = xlat = 0;
-    } else {
-        MemoryRegion *mr = section->mr;
-
-        if (memory_region_is_ram(mr)) {
-            addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
-            xlat += memory_region_get_ram_addr(mr);
-        } else if (memory_region_is_romd(mr)) {
-            addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
-        } else {
-            /* I/O has no host memory; force the address to NULL. */
-            addend = 0;
-        }
-    }
-
-    /*
-     * Hold the TLB lock for the rest of the function. We could acquire/release
-     * the lock several times in the function, but it is faster to amortize the
-     * acquisition cost by acquiring it just once. Note that this leads to
-     * a longer critical section, but this is not a concern since the TLB lock
-     * is unlikely to be contended.
-     */
-    qemu_spin_lock(&tlb->c.lock);
-
-    /* Note that the tlb is no longer clean.  */
-    tlb->c.dirty |= 1 << mmu_idx;
-
-    /*
-     * Replace an old IntervalTree entry, or create a new one.
-     * A common case is replacing an existing page with different
-     * permissions (e.g. software dirty page tracking adding write),
-     * so look out for an exact replacement.
-     */
-    node = itree_lookup_range(desc, start, last);
-    if (!node) {
-        node = g_memdup2(full, sizeof(*full));
-        interval_tree_insert(&node->itree, &desc->iroot);
-        interval_tree_insert(&node->ftree, &desc->froot);
-    } else if (start != node->itree.start || last != node->itree.last) {
-        /*
-         * Drop all overlapping entries from the itree.
-         * Retain one node to avoid reallocation.
-         */
-        while (1) {
-            CPUTLBEntryFull *next;
-
-            interval_tree_remove(&node->itree, &desc->iroot);
-            interval_tree_remove(&node->ftree, &desc->froot);
-            next = itree_lookup_range(desc, start, last);
-            if (!next) {
-                break;
-            }
-            g_free(node);
-            node = next;
-        }
-        *node = *full;
-        interval_tree_insert(&node->itree, &desc->iroot);
-        interval_tree_insert(&node->ftree, &desc->froot);
-    } else {
-        /*
-         * Check for changes in the flush interval, but overlaps
-         * between nodes there are perfectly fine.
-         */
-        if (node->ftree.start != full->ftree.start
-            || node->ftree.last != full->ftree.last) {
-            interval_tree_remove(&node->ftree, &desc->froot);
-            node->ftree.start = full->ftree.start;
-            node->ftree.last = full->ftree.last;
-            interval_tree_insert(&node->ftree, &desc->froot);
-        }
-        /*
-         * Copy the bulk of full into node without disturbing the
-         * interval tree linkage in node->{itree,ftree}.
-         */
-        memcpy(node, full, offsetof(CPUTLBEntryFull, itree));
-    }
-
-    /*
-     * When memory region is ram, iotlb contains the ram_addr_t of the
-     * page base of the target RAM.  Otherwise, xlat contains an
-     * offset within section->mr of the page base (I/O, ROMD).
-     *
-     * We subtract start to give an offset which can be added to the
-     * vaddr of the eventual memory access to get the MemoryRegion offset
-     * for the access.
-     */
-    node->single_section = section;
-    node->single_xlat_offset = xlat - start;
-    node->single_host_offset = addend - start;
-    node->xlat_prot = prot;
-
-    /*
-     * Finished installing the full tlb entry.  The fast tlb entry will be
-     * computed in tlb_lookup from the values recorded here.
-     */
-    qemu_spin_unlock(&tlb->c.lock);
-}
-
 /**
  * tlb_hit_page: return true if page aligned @addr is a hit against the
  * TLB entry @tlb_addr
@@ -999,20 +845,147 @@ static bool tlb_lookup(CPUState *cpu, TLBLookupOutput *o,
     /* Finally, query the target hook. */
     {
         CPUTLBEntryFull fill;
+        vaddr start, last;
+        int prot, asidx;
+        MemoryRegionSection *section;
+        uintptr_t addend;
+        hwaddr xlat;
+
         if (!cpu->cc->tcg_ops->tlb_fill_align(cpu, &fill, addr, access_type,
                                               i->mmu_idx, memop, i->size,
                                               probe, i->ra)) {
             tcg_debug_assert(probe);
             return false;
         }
-        tlb_set_page_full(cpu, i->mmu_idx, &fill);
+
+        start = fill.itree.start;
+        last = fill.itree.last;
+
+        if (start == last) {
+            /*
+             * Legacy: a simplistic translation of tlb_set_page.
+             * Treat the translation as a single page and treat
+             * lg_page_size as the aligned region for flushing.
+             */
+            vaddr fmask = -1ull << MAX(fill.lg_page_size, TARGET_PAGE_BITS);
+
+            fill.ftree.start = start & fmask;
+            fill.ftree.last = start | ~fmask;
+            fill.itree.start = start & TARGET_PAGE_MASK;
+            fill.itree.last = start | ~TARGET_PAGE_MASK;
+            start = fill.itree.start;
+            last = fill.itree.last;
+            fill.phys_addr &= TARGET_PAGE_MASK;
+            if (fill.lg_page_size < TARGET_PAGE_BITS) {
+                fill.lg_page_size = 0;
+            }
+        } else {
+            tcg_debug_assert(fill.ftree.start <= start);
+            tcg_debug_assert(start <= last);
+            tcg_debug_assert(last <= fill.ftree.last);
+        }
+
+        trace_tlb_set_page(start, last, fill.lg_page_size,
+                           fill.phys_addr, fill.prot);
+
+        prot = fill.prot;
+        asidx = cpu_asidx_from_attrs(cpu, fill.attrs);
+        section = (address_space_translate_for_tcg
+                   (cpu, cpu_get_address_space(cpu, asidx),
+                    fill.phys_addr, fill.phys_addr + last - start,
+                    fill.attrs, &xlat, &prot));
+
+        if (unlikely(section == NULL)) {
+            /* If asking for one TARGET_PAGE, it should always be available. */
+            assert(fill.lg_page_size > TARGET_PAGE_BITS);
+            addend = xlat = 0;
+        } else {
+            MemoryRegion *mr = section->mr;
+
+            if (memory_region_is_ram(mr)) {
+                addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
+                xlat += memory_region_get_ram_addr(mr);
+            } else if (memory_region_is_romd(mr)) {
+                addend = (uintptr_t)memory_region_get_ram_ptr(mr) + xlat;
+            } else {
+                /* I/O has no host memory; force the address to NULL. */
+                addend = 0;
+            }
+        }
+
+        /* Hold the TLB lock for the rest of the installation. */
+        qemu_spin_lock(&cpu->neg.tlb.c.lock);
+
+        /* Note that the tlb is no longer clean.  */
+        cpu->neg.tlb.c.dirty |= 1 << i->mmu_idx;
+
+        /*
+         * Replace an old IntervalTree entry, or create a new one.
+         * A common case is replacing an existing page with different
+         * permissions (e.g. software dirty page tracking adding write),
+         * so look out for an exact replacement.
+         */
+        full = itree_lookup_range(desc, start, last);
+        if (!full) {
+            full = g_memdup2(&fill, sizeof(fill));
+            interval_tree_insert(&full->itree, &desc->iroot);
+            interval_tree_insert(&full->ftree, &desc->froot);
+        } else if (start != full->itree.start || last != full->itree.last) {
+            /*
+             * Drop all overlapping entries from the itree.
+             * Retain one full to avoid reallocation.
+             */
+            while (1) {
+                CPUTLBEntryFull *next;
+
+                interval_tree_remove(&full->itree, &desc->iroot);
+                interval_tree_remove(&full->ftree, &desc->froot);
+                next = itree_lookup_range(desc, start, last);
+                if (!next) {
+                    break;
+                }
+                g_free(full);
+                full = next;
+            }
+            *full = fill;
+            interval_tree_insert(&full->itree, &desc->iroot);
+            interval_tree_insert(&full->ftree, &desc->froot);
+        } else {
+            /*
+             * Check for changes in the flush interval, but overlaps
+             * between fulls there are perfectly fine.
+             */
+            if (full->ftree.start != fill.ftree.start
+                || full->ftree.last != fill.ftree.last) {
+                interval_tree_remove(&full->ftree, &desc->froot);
+                full->ftree.start = fill.ftree.start;
+                full->ftree.last = fill.ftree.last;
+                interval_tree_insert(&full->ftree, &desc->froot);
+            }
+            /*
+             * Copy the bulk of fill into full without disturbing the
+             * interval tree linkage in full->{itree,ftree}.
+             */
+            memcpy(full, &fill, offsetof(CPUTLBEntryFull, itree));
+        }
+
+        /*
+         * When memory region is ram, iotlb contains the ram_addr_t of the
+         * page base of the target RAM.  Otherwise, xlat contains an
+         * offset within section->mr of the page base (I/O, ROMD).
+         *
+         * We subtract start to give an offset which can be added to the
+         * vaddr of the eventual memory access to get the MemoryRegion offset
+         * for the access.
+         */
+        full->single_section = section;
+        full->single_xlat_offset = xlat - start;
+        full->single_host_offset = addend - start;
+        full->xlat_prot = prot;
+
+        qemu_spin_unlock(&cpu->neg.tlb.c.lock);
     }
     did_tlb_fill = true;
-
-    /* Lookup the node we just insertted. */
-    full = itree_lookup_addr(desc, addr);
-    tcg_debug_assert(full);
-
     entry = tlbfast_entry(fast, addr);
 
  found_itree:
-- 
2.53.0


