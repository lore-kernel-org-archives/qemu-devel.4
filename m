Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0543D606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VWIKbBtr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvV2-0003J1-3A; Sat, 02 Jan 2027 04:34:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUx-00039H-Rh
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:03 -0500
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUv-0006gZ-J0
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:03 -0500
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-1b5d60183f9so6759494c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882440; x=1799487240;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kaSmCN0gc+tGTqaaVeOAfZbe8gbZ+kQ3m4NSXFegir4=;
 b=VWIKbBtrAbkNbv2E71a6LfPQ7e/4ZVUEqFEAijM3ZuaW4KKZ/wOg3FkS6NgngV+066
 xBKhj0Jl1DTy+6UaoYiIMHLwzy3XwkRau6s9QUgwt7RnXURQc2K/agExH4tcQ3izfHwF
 R9UF//e96YpVGIOMQUDhQN/ytmPqQ3vBR+5Sk1w5d/QGTgmFu9NN9s5S/Wj9nVMPt0SK
 ZiDKkc8fbqH3zLjhhyxmUtHn10ui4NJiZzkFurGN2ui3WfiAEBtOvME91VTyyj6i26iK
 MkSvA6ilwh70RG0J5PCoRj45sMrxAhYffcFvodM586bOoFBYTLX0UaawDH402go1pmp6
 a6Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882440; x=1799487240;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kaSmCN0gc+tGTqaaVeOAfZbe8gbZ+kQ3m4NSXFegir4=;
 b=YTDsJz9+yTwaH/LOuC+unCvsfJh8gVG+TT2Dt2MhLq47qBUk7RTbPog5ArH9tI6K49
 +NUUJQXVWuw/SpFHl3uOLwUDwRAkbsJrWDMeP2wcNjdKg5yy698GuByAGJQvdhQXOD5Y
 ObtIx/5IY/gqaoYqbaM97QyvtUqWbZsPUbZVRQDLmoZu877eWTbflgm6cGu070NB++hi
 Ka8koicU2akHkxJNfZYvJ4BHep6gjnrD2/TToUJBo4KzaiY6yZV1ZTzg8tFwyULQtvr6
 N3B2K/wr7U1z8kSsYWVcTMpV+t2R4ixH7wdPq79F/Jani0cESZUiAY36T5GeqLoY7pSZ
 DDlw==
X-Gm-Message-State: AB4q+uH+8lwMIJwse43PMceMmXomezUh0bQGrr0P2xrYJoD2nh2EA9hx
 9ZMXjXwxTvz3Bs9PygKxWQXxfdkF+3iqHInAI4/7IdfzGhKueD4wNfe5VtDZmaD1aWiTba+8K2E
 jAjt1k3I=
X-Gm-Gg: AZFdTZcJ/h5g0SX7xwFkhvp0ZSf/Z7t4mWDJQu8gVNHyXSwdmETXpSa7s3J5sn2/uAV
 eBVLKJ6uyg3FdffGS5rABB+b7Zq3pqx6Ocb3gXskR5+gz8cCFir8I/2BwKqLtt0+4bN91t1nK2Z
 56Yz16JmHmgp11RbV/ucfyxlhRLZ90Tq3V3fiApYZ/hK0Dwap722S4t/XqOGcS/epBUT343aRr5
 U0BHploVqYKw0dMd27e7fSoBQXkf2RoRAyiNkZcpEUn6YoS01LrYPMx9OCRK4xxwBxeYaYlbtDb
 w+qUrXPFKViwuwD+xzCJYyvDj+jGFgwAAKy6Dmq668XtrJEnPh2/PpBx6eEkhHMB0lWrHzp4XT1
 RVhUHpBln5hSGfJxAk0qRtfDTK8RCPIp4GHE+NqhOmBBsFiffQ4XT8j6AjDCufoFIJ2WjJrFjg6
 bsob7RlXVBG4TSOjs7oeanmdqKEV7Br7A4pAvD5wzsjLJarnM+jGfifisBC+jtp986wht92e1bi
 uRwHhsHMyVgRsO/QuptvVwnj6FNRmvuW5PSmS/QIjMoY8nkm2hZ0Uq4jrkl7Fo2KgVFxHlffDRx
 Fr8+/i0bnHLi3wOnrOsAEvfcUY7ic5bfj+XW+FwUlNgRkJBQQ1FT+so=
X-Received: by 2002:a05:701a:699f:20b0:1b2:4e79:bfb0 with SMTP id
 a92af1059eb24-1c9b8c28015mr32306101c88.23.1798882439925; 
 Sat, 02 Jan 2027 01:33:59 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:59 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 25/88] accel/tcg: Use the interval tree for tlb flushing
Date: Sat,  2 Jan 2027 20:31:56 +1100
Message-ID: <20270102093259.2313570-26-richard.henderson@linaro.com>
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

Remove interval tree nodes during tlb flushing.  Since the
interval tree is a superset of the fast tlb, a miss on the
interval tree means we need not search further.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 148 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 106 insertions(+), 42 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index e982f9e0f8..5bb17fad5a 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -275,6 +275,19 @@ static CPUTLBEntryFull *itree_lookup_addr(CPUTLBDesc *desc, vaddr addr)
     return itree_lookup_range(desc, addr, addr);
 }
 
+static CPUTLBEntryFull *ftree_lookup_range(CPUTLBDesc *desc, vaddr s, vaddr l)
+{
+    IntervalTreeNode *i = interval_tree_iter_first(&desc->froot, s, l);
+    return i ? container_of(i, CPUTLBEntryFull, ftree) : NULL;
+}
+
+static CPUTLBEntryFull *ftree_lookup_next(CPUTLBEntryFull *node,
+                                          vaddr s, vaddr l)
+{
+    IntervalTreeNode *i = interval_tree_iter_next(&node->ftree, s, l);
+    return i ? container_of(i, CPUTLBEntryFull, ftree) : NULL;
+}
+
 static void tlbfast_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
 {
     desc->n_used_entries = 0;
@@ -500,8 +513,7 @@ typedef struct {
 static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
                                               TLBFlushRangeData d)
 {
-    bool flush_all = false;
-    int64_t n_pages;
+    vaddr flush_all_start = -1, flush_all_last = 0;
 
     assert_cpu_is_self_or_stopped(cpu);
 
@@ -514,23 +526,8 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
         int mmu_idx = ctz32(w);
         CPUTLBDesc *desc = &cpu->neg.tlb.d[mmu_idx];
         CPUTLBDescFast *fast = cpu_tlb_fast(cpu, mmu_idx);
-
-        /*
-         * If mask is smaller than the tlb size, there may be
-         * multiple entries within the TLB; otherwise all addresses
-         * that match under mask hit the same TLB entry.
-         * TODO: Perhaps allow bits to be a few bits less than the size.
-         * For now, just flush the entire TLB.
-         *
-         * If the range is larger than the tlb size, then it will take
-         * longer to test all of the entries in the TLB than it will
-         * to flush it all.
-         */
-        if (d.mask < fast->mask || (d.last - d.start) >= fast->mask) {
-            tlb_flush_one_mmuidx_locked(cpu, mmu_idx, get_clock_realtime());
-            flush_all = true;
-            continue;
-        }
+        vaddr flush_start = -1, flush_last = 0;
+        int64_t n_pages, m_pages;
 
         /*
          * Check if we need to flush due to large pages.
@@ -539,41 +536,108 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
          */
         if ((d.last & desc->large_page_mask) == desc->large_page_addr) {
             tlb_flush_one_mmuidx_locked(cpu, mmu_idx, get_clock_realtime());
-            flush_all = true;
+            flush_all_start = 0;
+            flush_all_last = -1;
             continue;
         }
 
-        n_pages = ((d.last - d.start) >> TARGET_PAGE_BITS) + 1;
-        for (int64_t i = 0; i < n_pages; ++i) {
-            vaddr page = d.start + (i << TARGET_PAGE_BITS);
-            CPUTLBEntry *entry = tlbfast_entry(fast, page);
+        /* The interval tree search is much simpler without a mask. */
+        if (likely(d.mask == -1)) {
+            CPUTLBEntryFull *node =
+                ftree_lookup_range(desc, d.start, d.last);
 
-            if (tlb_flush_entry_mask_locked(entry, page, d.mask)) {
-                desc->n_used_entries--;
+            if (node == NULL) {
+                continue;
+            }
+            flush_start = node->ftree.start;
+            flush_last = node->ftree.last;
+
+            while (1) {
+                interval_tree_remove(&node->itree, &desc->iroot);
+                interval_tree_remove(&node->ftree, &desc->froot);
+                g_free(node);
+
+                node = ftree_lookup_range(desc, d.start, d.last);
+                if (likely(!node)) {
+                    break;
+                }
+                flush_start = MIN(flush_start, node->ftree.start);
+                flush_last = MAX(flush_last, node->ftree.last);
+            }
+        } else {
+            vaddr last_imask = d.last | ~d.mask;
+            CPUTLBEntryFull *node =
+                ftree_lookup_range(desc, d.start, last_imask);
+
+            while (node) {
+                CPUTLBEntryFull *next =
+                    ftree_lookup_next(node, d.start, last_imask);
+                vaddr node_start = node->ftree.start & d.mask;
+                vaddr node_last = node->ftree.last & d.mask;
+
+                if (d.start <= node_last && node_start <= d.last) {
+                    flush_start = MIN(flush_start, node_start);
+                    flush_last = MAX(flush_last, node_last);
+
+                    interval_tree_remove(&node->itree, &desc->iroot);
+                    interval_tree_remove(&node->ftree, &desc->froot);
+                    g_free(node);
+                }
+                node = next;
+            }
+
+            if (flush_last < flush_start) {
+                continue;
             }
-            tlbdesc_flush_vtlb_page_mask_locked(desc, page, d.mask);
         }
+
+        n_pages = ((flush_last - flush_start) >> TARGET_PAGE_BITS) + 1;
+        m_pages = tlb_n_entries(fast);
+
+        /* If the range of pages to be flushed is large, empty the fast tlb. */
+        if (n_pages >= m_pages) {
+            tlb_mmu_resize_locked(desc, fast, get_clock_realtime());
+            tlbfast_mmu_flush_locked(desc, fast);
+        } else {
+            for (int64_t i = 0; i < n_pages; ++i) {
+                vaddr page = flush_start + (i << TARGET_PAGE_BITS);
+                CPUTLBEntry *entry = tlbfast_entry(fast, page);
+
+                if (tlb_hit_page_mask_anyprot(entry, page, d.mask)) {
+                    *entry = EMPTY_FASTTLB;
+                    desc->n_used_entries--;
+                }
+                tlbdesc_flush_vtlb_page_mask_locked(desc, page, d.mask);
+            }
+        }
+
+        flush_all_start = MIN(flush_all_start, flush_start);
+        flush_all_last = MAX(flush_all_last, flush_last);
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 
-    /*
-     * If the length is larger than the jump cache size, then it will take
-     * longer to clear each entry individually than it will to clear it all.
-     */
-    if (flush_all ||
-        d.last - d.start >= TB_JMP_CACHE_SIZE << TARGET_PAGE_BITS) {
-        tcg_flush_jmp_cache(cpu);
-        return;
-    }
-
     /*
      * Discard jump cache entries for any tb which might potentially
-     * overlap the flushed pages, which includes the previous.
+     * overlap the flushed pages, which includes the page just before
+     * the range, for TranslationBlocks which cross page boundaries.
      */
-    n_pages = ((d.last - d.start) >> TARGET_PAGE_BITS) + 1;
-    for (int64_t i = -1; i < n_pages; ++i) {
-        vaddr page = d.start + (i << TARGET_PAGE_BITS);
-        tb_jmp_cache_clear_page(cpu, page);
+    if (flush_all_start <= flush_all_last) {
+        int64_t n_pages =
+            ((flush_all_last - flush_all_start) >> TARGET_PAGE_BITS) + 1;
+
+        /*
+         * If the length is larger than the jump cache size, then it will
+         * take longer to clear each entry individually than it will to
+         * clear it all.
+         */
+        if (n_pages + 1 >= TB_JMP_CACHE_SIZE) {
+            tcg_flush_jmp_cache(cpu);
+        } else {
+            for (int64_t i = -1; i < n_pages; ++i) {
+                vaddr page = flush_all_start + (i << TARGET_PAGE_BITS);
+                tb_jmp_cache_clear_page(cpu, page);
+            }
+        }
     }
 }
 
-- 
2.53.0


