Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED44606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CydLYiuT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUq-0002iU-Ce; Sat, 02 Jan 2027 04:33:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUo-0002iB-Lz
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:54 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUm-0005RA-Qu
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:54 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38adbe81e8dso10907588eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882431; x=1799487231;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hUg7SHOFZmGCY1wiUcbdyrkfU8HBWAb7XgoA9VZuu/c=;
 b=CydLYiuTvPbImE8/pAJatqCIL3aRo7fUU8zDoUuw/VBIt5jJ+VRgbm2nbNQwY+z8HG
 WOP8AvcGoJDTZ0TJvvvAZ3rHvjVHt9paFzFXUOx6HeVMwy8i4Pz0MDCsb2lJrgVxMZNT
 gyP0RR/FPPGkk9iknULZCqdKyWuxTQ1XWExGE5vAbvDORM65s4XGbBAv0qpuYH6WfcdV
 2ULLt1y9cferfrVb23aIRfB9ZJzg6P7bTJQ+kru8LVXY5RBiEOqTl+Ddkl94VUN0r47X
 hSf74DyH0sA9KXADQ6xbge1BfTMnLcftnpeu6BJSbg+hW320jd+NKc8AdqqMQoMW5AAG
 c33g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882431; x=1799487231;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hUg7SHOFZmGCY1wiUcbdyrkfU8HBWAb7XgoA9VZuu/c=;
 b=BiTi/AX6L/i4SwD0d7v0DfMvC+5XN9uL4+wW2klvB2SRQk6Ab3zvYu5ERAYnOx4OUM
 cOu/kgazzne8Lobdhb7GHvUf1kbsL3DAj48/ch7cImiwARu+5G7F+pNW/qVfc8RNPIqY
 MqTHr0uxWOp9C2Khr9Z39WmGC0MJ9X60y2Ryea+BPMm0T9rgG+FAGp6zGWR8JfXbI8BK
 JKYrbkSEhQlIyPp5R1wUOtHbZTf/V/RUW65o4/gE/Odm6ObImQZImJSEEy22USII0/XQ
 bvuSDqV/RFaD88RGH2JIMssNYBlRVK2/tNVPPKhC0oaot4TP6DM0L6DGCmmb/aqd/2mD
 jeUQ==
X-Gm-Message-State: AB4q+uHo+GBOMX4wOeaJKUDhSVWX8PovPzYicD471EQR8v1Oasj52ST7
 wXB4iwPKR3Zcz/pipg0eeQEp+fz5oZyMY0ES6jMuKY8e9thfTih+TthHPXC6ma1jdNdv2aYUDxV
 iwVTQRU8=
X-Gm-Gg: AZFdTZdftpCR3DsxGIH9SNbws79Jwnr5gSK7RgsbEaWlQAzl9EzJBS+pMwrqI6GcZw+
 s/7TrVZV0uGaKqNCnZUVL6+0LgzVsC+Km7/1STP3DpYHg+ETGEjx3rta6JqH1GWp8sRisx1beBN
 DAsMEE6pff+QPGtguWBgisX1L0lDowr1xd5u6gH6Q9hDSq3eSsTrKPmAhZ8Smfq9JdUfbuS91ch
 5pLgLGU9mmbkInZmRBMzwnVqEk9hIzXkwSGQlqJjWC1JSS8jzeL8ypveTc0JXB/3v37kys0ZxDJ
 fO72ODmE+IFJbiTj4h5kwYuV9HQ1+JdoOrN2L/FY2lHGkEqWyg1af5ADQzklGv3kSgVllcN/ked
 e7maPksDgaHU1i9FoNXLJ1Rexap/D4HrycQAQSR7wAWUzIZB1mNm4cADh1WZ4gLbl/w2gb/MxwA
 iTdBZtjg4WmDjrFfQMJ1oc3UHZCVK0YvtEQ/tXjU6kvelXNR844UD1nJ7OxOlSnWHqZOM5VVXsV
 GRh3NOqWV2nREIfYiWjOZLr57sZsM0khaxuCxBQZzFKuTXalddFuMBDq7gFC4Ry1OUKCoTc6ph/
 HXrLlQmqhtauDoEM/rLrRI126xx7aBeUUE5xSRaPzYVI2UACy+Bo60yJU+WCI9ENckBI7fgJGap
 Rtg==
X-Received: by 2002:a05:7301:9f04:b0:383:71a:2b14 with SMTP id
 5a478bee46e88-38b18344eddmr46198664eec.10.1798882431073; 
 Sat, 02 Jan 2027 01:33:51 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:50 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 21/88] accel/tcg: Pass start/last/mask to
 tlb_flush_range_locked
Date: Sat,  2 Jan 2027 20:31:52 +1100
Message-ID: <20270102093259.2313570-22-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1331.google.com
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

These can be computed early, outside the mmu_idx loops.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 52 ++++++++++++++++++++++++----------------------
 1 file changed, 27 insertions(+), 25 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 201dadc97b..1e2a69f2ff 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -491,12 +491,12 @@ static void tlbdesc_flush_vtlb_page_mask_locked(CPUTLBDesc *d, vaddr page,
 
 /* Return true if the entire tlb was flushed. */
 static bool tlb_flush_range_locked(CPUState *cpu, int midx,
-                                   vaddr addr, vaddr len,
-                                   unsigned bits)
+                                   vaddr start, vaddr last,
+                                   vaddr mask)
 {
     CPUTLBDesc *d = &cpu->neg.tlb.d[midx];
     CPUTLBDescFast *f = cpu_tlb_fast(cpu, midx);
-    vaddr mask = MAKE_64BIT_MASK(0, bits);
+    int64_t n_pages;
 
     /*
      * If @bits is smaller than the tlb size, there may be multiple entries
@@ -508,7 +508,7 @@ static bool tlb_flush_range_locked(CPUState *cpu, int midx,
      * If @len is larger than the tlb size, then it will take longer to
      * test all of the entries in the TLB than it will to flush it all.
      */
-    if (mask < f->mask || len > f->mask) {
+    if (mask < f->mask || (last - start) >= f->mask) {
         tlb_flush_one_mmuidx_locked(cpu, midx, get_clock_realtime());
         return true;
     }
@@ -518,13 +518,14 @@ static bool tlb_flush_range_locked(CPUState *cpu, int midx,
      * Because large_page_mask contains all 1's from the msb,
      * we only need to test the end of the range.
      */
-    if (((addr + len - 1) & d->large_page_mask) == d->large_page_addr) {
+    if ((last & d->large_page_mask) == d->large_page_addr) {
         tlb_flush_one_mmuidx_locked(cpu, midx, get_clock_realtime());
         return true;
     }
 
-    for (vaddr i = 0; i < len; i += TARGET_PAGE_SIZE) {
-        vaddr page = addr + i;
+    n_pages = ((last - start) >> TARGET_PAGE_BITS) + 1;
+    for (int64_t i = 0; i < n_pages; ++i) {
+        vaddr page = start + (i << TARGET_PAGE_BITS);
         CPUTLBEntry *entry = tlb_entry(cpu, midx, page);
 
         if (tlb_flush_entry_mask_locked(entry, page, mask)) {
@@ -536,16 +537,17 @@ static bool tlb_flush_range_locked(CPUState *cpu, int midx,
 }
 
 typedef struct {
-    vaddr addr;
-    vaddr len;
+    vaddr start;
+    vaddr last;
+    vaddr mask;
     MMUIdxMap idxmap;
-    unsigned bits;
 } TLBFlushRangeData;
 
 static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
                                               TLBFlushRangeData d)
 {
     bool flush_all = false;
+    int64_t n_pages;
 
     assert_cpu_is_self_or_stopped(cpu);
 
@@ -555,8 +557,8 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
      * entries, so only the dirty ones need scanning.
      */
     for (MMUIdxMap w = d.idxmap & cpu->neg.tlb.c.dirty; w != 0; w &= w - 1) {
-        flush_all |= tlb_flush_range_locked(cpu, ctz32(w), d.addr,
-                                            d.len, d.bits);
+        flush_all |= tlb_flush_range_locked(cpu, ctz32(w), d.start,
+                                            d.last, d.mask);
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 
@@ -564,7 +566,8 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
      * If the length is larger than the jump cache size, then it will take
      * longer to clear each entry individually than it will to clear it all.
      */
-    if (flush_all || d.len >= (TARGET_PAGE_SIZE * TB_JMP_CACHE_SIZE)) {
+    if (flush_all ||
+        d.last - d.start >= TB_JMP_CACHE_SIZE << TARGET_PAGE_BITS) {
         tcg_flush_jmp_cache(cpu);
         return;
     }
@@ -573,10 +576,10 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
      * Discard jump cache entries for any tb which might potentially
      * overlap the flushed pages, which includes the previous.
      */
-    d.addr -= TARGET_PAGE_SIZE;
-    for (vaddr i = 0, n = d.len / TARGET_PAGE_SIZE + 1; i < n; i++) {
-        tb_jmp_cache_clear_page(cpu, d.addr);
-        d.addr += TARGET_PAGE_SIZE;
+    n_pages = ((d.last - d.start) >> TARGET_PAGE_BITS) + 1;
+    for (int64_t i = -1; i < n_pages; ++i) {
+        vaddr page = d.start + (i << TARGET_PAGE_BITS);
+        tb_jmp_cache_clear_page(cpu, page);
     }
 }
 
@@ -602,11 +605,10 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
         return;
     }
 
-    /* This should already be page aligned */
-    d.addr = addr & TARGET_PAGE_MASK;
-    d.len = len;
+    d.mask = MAKE_64BIT_MASK(0, bits);
+    d.start = addr & d.mask & TARGET_PAGE_MASK;
+    d.last = (addr + len - 1) & d.mask & TARGET_PAGE_MASK;
     d.idxmap = idxmap;
-    d.bits = bits;
 
     tlb_flush_range_by_mmuidx_async_0(cpu, d);
 }
@@ -642,11 +644,11 @@ void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
         return;
     }
 
-    /* This should already be page aligned */
-    d.addr = addr & TARGET_PAGE_MASK;
-    d.len = len;
+    d.mask = MAKE_64BIT_MASK(0, bits);
+    d.start = addr & d.mask & TARGET_PAGE_MASK;
+    d.last = (addr + len - 1) & d.mask & TARGET_PAGE_MASK;
+    d.mask = MAKE_64BIT_MASK(0, bits);
     d.idxmap = idxmap;
-    d.bits = bits;
 
     /* Allocate a separate data block for each destination cpu.  */
     CPU_FOREACH(dst_cpu) {
-- 
2.53.0


