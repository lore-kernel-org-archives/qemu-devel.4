Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E927C606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lkuh6RcN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUj-0002h1-Qk; Sat, 02 Jan 2027 04:33:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUi-0002gL-Ew
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:48 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUg-0004SP-Dr
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:48 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38af265f23cso20634543eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882425; x=1799487225;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+jdMTahVaLhuJKWwjqZn4p2vkmx/AIHmCWcjje3wx0c=;
 b=lkuh6RcNvnxLirppHD4FO8rgxO0xVDzTzIWpjDdZ/4Y7zi1BY1ftmTja7AF2OVn9/v
 txpuPtmPChfTLQsRs1W+5v/Y06Lw22gL4a2rBznjz+fXaBcAYrXARcFTHFIllepgo9Xj
 rXrtCVXJAq+MCL0bIdTyti7I9qlMKt2C6/zfnM/hZ4syrM8+L+NnUiiD+dd9+CLUJPjy
 p0FjvJwI41U1vtIM5Sr+p99LZoC9ypiqc0UmpbvlOyJyWDhQcWsdPdF6mxo044JcO/6G
 zpbUeth/Td57i0peJJGQMWHAHezWsvrXZLeA1WRzeKGupfIa1CVr9CKqkpP8fwLGBDhR
 yo5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882425; x=1799487225;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+jdMTahVaLhuJKWwjqZn4p2vkmx/AIHmCWcjje3wx0c=;
 b=Dlmy2r+g169Va9scJoWKC8c6VQVGKD4WIo+jlXENkuyFZdazZIkVzTXm/lVP1FX4qr
 p73fECXAvoxHf/Pqv1P4rtsy+MjvzxTPFUIz22FM+vsu8gV2k+1F65HOdgM2qqV9x+jJ
 PW2Cnj46SdhRRs68/zvSpqOfhW/QV8BJ6Zp/ZbWTN7up3NwZJN2smmTDF22+QnbpEp32
 aLrnQkEc0j2GIeC4j/Mr9cLkqjXeq8H4Fww7WgjQbVUBT2BmD/tiyeYbRbNK3sL1Hi6j
 s+Gj3B+ard3sYv5KO7rNaXQoUEtZBTPPHkDeuqBTtQ+bkPkQr+N4LulNL0+aEFFzBq52
 7akA==
X-Gm-Message-State: AB4q+uGl/VmuiNSVwO2CMWy0XSB9BPygDcMXOD1L4K1zosF8BA9eUinp
 7sGBe+eunRz2pHrCBef9+areJdqHd8qFOvznopKNWGR/BXsdTYy8zV2CfDJtgLFc3uHeetwj7jv
 ZBuyyTd4=
X-Gm-Gg: AZFdTZcy1IFt3DGKURZ1JvqLKsv5dLoX6wUgREbBQZJv7Af05IDF6OINcoRym7BiKX5
 EUCyWZlBau1WoGe8fUddVAn21uDi14g9xDHkB/3vU+QadzCMyPZKyVK/LqW3HWa8IhYEMkLb6bA
 ivpHQBrdOhqlOLlx00kJC0nZcqeon2OOdb8GjyErJHCXNfc9GXVYauCpXmLEFy9lDmtJw30+nQy
 uALiXIE2Ipmfez+H1QJTeaOEwqDJVY9Q5dFp3D1alAwezJAvxaq9GrcmHiqGlnviNQ4vMRvzauF
 dnTg8MN10kryOPL+uo3vPztFD//1YDX3CcFSCQniovm8XH0tAkE/jRTWB3GsBwOY9X3zfowvrxU
 owyiDCPqOWCbmbqDHfdz6pPUpmFHITM77yyuydSD1/B14A5LeGEPpLr8P2qkFpZBuhbYnthHcNd
 wI/3rzRgcoteSvVBiHpA4Oqjnmt0ci3uOV6hhY81PMS7XEL3/xak56TL2VYrSHo8wt/J7mBx32m
 +TIexrEoom+jPXBhALC5dTf8VPD1v/LYBilfTQp7WJaK8MoXQ+NHr075fNCYfHqXNjDuPsYAkfQ
 QoIG8dN1/yduh9oqxycPNZHWa70Yc3HNa1ytcNPNL9xEg7zR2XBG0YI=
X-Received: by 2002:a05:7022:b18b:10b0:187:c940:21b9 with SMTP id
 a92af1059eb24-1c9b96c91c5mr32042303c88.30.1798882424730; 
 Sat, 02 Jan 2027 01:33:44 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:44 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 18/88] accel/tcg: Populate IntervalTree in tlb_set_page_full
Date: Sat,  2 Jan 2027 20:31:49 +1100
Message-ID: <20270102093259.2313570-19-richard.henderson@linaro.com>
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

Add or replace an entry in the IntervalTree for each
page installed into softmmu.  We do not yet use the
tree for anything else.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 46 ++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 42 insertions(+), 4 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index c34a06eda0..66f8e37a4f 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -264,6 +264,17 @@ static void tlb_mmu_resize_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast,
     }
 }
 
+static CPUTLBEntryFull *itree_lookup_range(CPUTLBDesc *desc, vaddr s, vaddr l)
+{
+    IntervalTreeNode *i = interval_tree_iter_first(&desc->iroot, s, l);
+    return i ? container_of(i, CPUTLBEntryFull, itree) : NULL;
+}
+
+static CPUTLBEntryFull *itree_lookup_addr(CPUTLBDesc *desc, vaddr addr)
+{
+    return itree_lookup_range(desc, addr, addr);
+}
+
 static void tlb_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
 {
     desc->n_used_entries = 0;
@@ -1016,14 +1027,17 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     uintptr_t addend;
     CPUTLBEntry *te, tn;
     hwaddr iotlb, xlat, paddr_page;
-    vaddr addr_page;
+    CPUTLBEntryFull *node;
+    vaddr addr_page, page_size;
     int asidx, wp_flags, prot;
     bool is_ram, is_romd;
 
     assert_cpu_is_self_or_stopped(cpu);
 
+    page_size = TARGET_PAGE_SIZE;
     if (full->lg_page_size > TARGET_PAGE_BITS) {
-        tlb_add_large_page(cpu, mmu_idx, addr, (hwaddr)1 << full->lg_page_size);
+        page_size = 1ull << full->lg_page_size;
+        tlb_add_large_page(cpu, mmu_idx, addr, page_size);
     }
     addr_page = addr & TARGET_PAGE_MASK;
     paddr_page = full->phys_addr & TARGET_PAGE_MASK;
@@ -1120,6 +1134,31 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
         tlb_n_used_entries_dec(cpu, mmu_idx);
     }
 
+    /* Replace an old IntervalTree entry, or create a new one. */
+    node = itree_lookup_addr(desc, addr_page);
+    if (!node) {
+        node = g_new(CPUTLBEntryFull, 1);
+        node->itree.start = addr_page;
+        node->itree.last = addr_page + TARGET_PAGE_SIZE - 1;
+        node->ftree.start = addr_page & ~(page_size - 1);
+        node->ftree.last = addr_page | (page_size - 1);
+        interval_tree_insert(&node->itree, &desc->iroot);
+        interval_tree_insert(&node->ftree, &desc->froot);
+    } else if (node->lg_page_size != full->lg_page_size) {
+        interval_tree_remove(&node->ftree, &desc->froot);
+        node->ftree.start = addr_page & ~(page_size - 1);
+        node->ftree.last = addr_page | (page_size - 1);
+        interval_tree_insert(&node->ftree, &desc->froot);
+    }
+
+    /*
+     * Copy the bulk of full into node without disturbing the
+     * interval tree linkage in node->{itree,ftree}.
+     * The input full->[if]tree are so far unused.
+     */
+    memcpy(node, full, offsetof(CPUTLBEntryFull, itree));
+    full = node;
+
     /* refill the tlb */
     /*
      * When memory region is ram, iotlb contains a TARGET_PAGE_BITS
@@ -1134,8 +1173,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
      * subtract here is that of the page base, and not the same as the
      * vaddr we add back in io_prepare()/get_page_addr_code().
      */
-    desc->fulltlb[index] = *full;
-    full = &desc->fulltlb[index];
     full->xlat_offset = iotlb - addr_page;
     full->section = section;
     full->phys_addr = paddr_page;
@@ -1161,6 +1198,7 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     tlb_set_compare(&tn, addr_page, write_flags,
                     MMU_DATA_STORE, prot & PAGE_WRITE);
 
+    desc->fulltlb[index] = *full;
     copy_tlb_helper_locked(te, &tn);
     tlb_n_used_entries_inc(cpu, mmu_idx);
     qemu_spin_unlock(&tlb->c.lock);
-- 
2.53.0


