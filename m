Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F56606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=r+yDd0T9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvV3-0003O9-Vf; Sat, 02 Jan 2027 04:34:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUz-0003FT-Ow
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:05 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUx-0006yn-P4
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:34:05 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38aa42d64daso15697303eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:34:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882442; x=1799487242;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pkqgu+r3ixFFUoRuDunhYrOp3hKn+7DTjgiwSSp+WYs=;
 b=r+yDd0T9OXmIvxIY+dk8cNGHPm98kRfFm6R2uKTD7bJTDcK/KVHjQ3MBljJqkldkNJ
 yPsivq+KO/RL99Im6BxS/smCt5sBUiK7DbiFI5s5uayN7re8h7lnR2uRnr/JsijaXqqH
 IJKfvIQagm+dL74Dtzn0TTy1NVNz1mjUIJYKfa6sNjr/slPjLjideDVAREU/gF0T0JoC
 DzEO0iP6TKB78j4j4DfBPlsVipvgPDlSrBAc3RBRcZ7Gd68FzzTjkBpkUyfpWuSkpdeP
 6pcIV6TsmRQSTcEH0sjUl0jKZOUVDuiJl1oCcmb4fbboNzn+ekOTkDlZVDbzgLIgPzu7
 OwPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882442; x=1799487242;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pkqgu+r3ixFFUoRuDunhYrOp3hKn+7DTjgiwSSp+WYs=;
 b=ChUsCURFh0RuJEbDcw2mNdyF5fLyhIherW8PbQbHtr7tOa06wUS2JDDV3vkWOr2HxY
 dwFm7HWXQRfoT6jc610hT/OstX7HstHinaAgnirrdiVZP1vlyma84l5R1y6c1GIDin+Y
 GywALaFYDtzBXdF+nz63guACz9CPNijZ0rcv6i21iaOSP+MUIB/BvrY9I8C82FI5Z0J8
 iiAswc7WqrECFCzGzoiIb5l4jm6UEH6BXQBv+dvModMm4aMeeSqEPEabDP1qo/1nenei
 0VvpuN1plLFo+LckDLfT2+mr+4pZXFzsxYsizfO4Wswup9VlLH42+5JGkb/CA3nUv3Ck
 StjQ==
X-Gm-Message-State: AB4q+uGmNIpDKCYKkvkibIw2BaN24zzdTf1Vuzfva+rhZpfsLiXdbqNI
 8+fOEad3UacN5StCRls9La3jpozIRfe9iAA2XpnWq9XHHhE6796IicX5pWIwL1m7C4exSUDjN7M
 7ULxJTfE=
X-Gm-Gg: AZFdTZem1POZMY4T0/HuKUNqcDQ95WbJtya3cY5mL56HufM3O5hxm5/mGNEXg+fAPh6
 FvkWzsrjpRz0YcaiZsjOzjZTDplk/1aJ7ZskMAudjaI5Zta+vp4aTPFS2blGr4IfBomJPtQzxMn
 KTpex/bNfbTPScz3FDCICNM5YSV/2ccQonc0SuYU4mXkwUyOn9q61Qmz3Znm3H0QLXvVR8q3cIN
 gf0q7vUcmrVvYW3/kg1xIdll7kwbgYGYAyuxupogv/tgEiKOOISlmDGyrERJfRUC3/FS266kQsq
 9VJZdYQK417G2pgPdXDZBvvA7IugDqELwGFCY/Y7ZfVvsxGxgwzGUDa8oHpXBOgovfQaA6FgPUc
 UA+H8BSeiQxEpsAbniEezrc04H519ohaiAQWSsAZkxjp/It3lOZp8VYTC/NS6RtRnDdte0+CKt3
 ghavVFbSBTmynudKpPjkqMSB07dbVVlUA6ApGob/KrKd57Y3woUbnHZElJU8+T+WuIQrf/zEtey
 ZCaIhHsP5XcfpfBwqDcF5nvAVPuGogBwk1STXTFTe9OZqkXUAG+Pzf5RouuHYhpfbBz9EXdxyOV
 9MBE9zBviVAa6HcMaiu2Ds8kPs+XjDVdFfxplt2R20OcfmNEOSQx+BE=
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id
 a92af1059eb24-1c9b96c9121mr29929473c88.29.1798882442013; 
 Sat, 02 Jan 2027 01:34:02 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.34.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:34:01 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 26/88] accel/tcg: Drop CPUTLBDesc.large_page_{addr,mask}
Date: Sat,  2 Jan 2027 20:31:57 +1100
Message-ID: <20270102093259.2313570-27-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132f.google.com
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

Tracking of large pages is now done with an interval tree.
Drop the inexact worst case bounds checking.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h |  8 --------
 accel/tcg/cputlb.c    | 39 ---------------------------------------
 2 files changed, 47 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index de39c2d03f..2ec5a46a74 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -295,14 +295,6 @@ struct CPUTLBEntryFull {
  * the TCG fast path.
  */
 typedef struct CPUTLBDesc {
-    /*
-     * Describe a region covering all of the large pages allocated
-     * into the tlb.  When any page within this region is flushed,
-     * we must flush the entire tlb.  The region is matched if
-     * (addr & large_page_mask) == large_page_addr.
-     */
-    vaddr large_page_addr;
-    vaddr large_page_mask;
     /* host time (in ns) at the beginning of the time window */
     int64_t window_begin_ns;
     /* maximum number of entries observed in the window */
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 5bb17fad5a..8d7cea7571 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -291,8 +291,6 @@ static CPUTLBEntryFull *ftree_lookup_next(CPUTLBEntryFull *node,
 static void tlbfast_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
 {
     desc->n_used_entries = 0;
-    desc->large_page_addr = -1;
-    desc->large_page_mask = -1;
     desc->vindex = 0;
     for (size_t i = 0, n = tlb_n_entries(fast); i < n; ++i) {
         fast->table[i] = EMPTY_FASTTLB;
@@ -529,18 +527,6 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
         vaddr flush_start = -1, flush_last = 0;
         int64_t n_pages, m_pages;
 
-        /*
-         * Check if we need to flush due to large pages.
-         * Because large_page_mask contains all 1's from the msb,
-         * we only need to test the end of the range.
-         */
-        if ((d.last & desc->large_page_mask) == desc->large_page_addr) {
-            tlb_flush_one_mmuidx_locked(cpu, mmu_idx, get_clock_realtime());
-            flush_all_start = 0;
-            flush_all_last = -1;
-            continue;
-        }
-
         /* The interval tree search is much simpler without a mask. */
         if (likely(d.mask == -1)) {
             CPUTLBEntryFull *node =
@@ -863,30 +849,6 @@ static void tlb_set_dirty(CPUState *cpu, vaddr addr)
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 }
 
-/* Our TLB does not support large pages, so remember the area covered by
-   large pages and trigger a full TLB flush if these are invalidated.  */
-static void tlb_add_large_page(CPUState *cpu, int mmu_idx,
-                               vaddr addr, uint64_t size)
-{
-    vaddr lp_addr = cpu->neg.tlb.d[mmu_idx].large_page_addr;
-    vaddr lp_mask = ~(size - 1);
-
-    if (lp_addr == (vaddr)-1) {
-        /* No previous large page.  */
-        lp_addr = addr;
-    } else {
-        /* Extend the existing region to include the new page.
-           This is a compromise between unnecessary flushes and
-           the cost of maintaining a full variable size TLB.  */
-        lp_mask &= cpu->neg.tlb.d[mmu_idx].large_page_mask;
-        while (((lp_addr ^ addr) & lp_mask) != 0) {
-            lp_mask <<= 1;
-        }
-    }
-    cpu->neg.tlb.d[mmu_idx].large_page_addr = lp_addr & lp_mask;
-    cpu->neg.tlb.d[mmu_idx].large_page_mask = lp_mask;
-}
-
 static inline void tlb_set_compare(CPUTLBEntry *ent, vaddr address, int flags,
                                    MMUAccessType access_type, bool enable)
 {
@@ -932,7 +894,6 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     page_size = TARGET_PAGE_SIZE;
     if (full->lg_page_size > TARGET_PAGE_BITS) {
         page_size = 1ull << full->lg_page_size;
-        tlb_add_large_page(cpu, mmu_idx, addr, page_size);
     }
     addr_page = addr & TARGET_PAGE_MASK;
     paddr_page = full->phys_addr & TARGET_PAGE_MASK;
-- 
2.53.0


