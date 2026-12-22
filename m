Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47DC606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XsvtxUPc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxj6-0007rL-WE; Tue, 22 Dec 2026 06:08:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxip-0006Ai-6d
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:59 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxim-00044F-Vp
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:07:58 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-3869f03af6aso759781eec.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937675; x=1798542475; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Fopbu7a9VuwjxCxYhHHR4eo3dySPnrCxTTz7Q/7tGGM=;
 b=XsvtxUPcm7kSqoL0hsltGt+B6lDGaXg0yRykcHXmQBVev3raHpZWjhIw7XHJYYTnmD
 isIPRxcRTEwADmbQUrP5Zp3ywiteg8XUbfJJ6QUmSNhJXJHvfhYrjQaNkWfnEgtyVE7d
 gb69/xkVHfbJBc1g08E0i2CHcFNemSt7jS+B+XxInDbaBpmXGHV9Vv2zwQP2deyHZ2yQ
 lR+8YlzBG7N0mN7fsEqyGpp6+kh0bHWPXIpTWAgVSjOvReGQHGjXiBNgZoRlGp4O6PSF
 2+/QKVLlxnmjLuvOvYjt0FXv6fSPD5VFEi4TUVuEMQoBJsnG1WIaZxSf0UX2I7ik46Fc
 D6JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937675; x=1798542475;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Fopbu7a9VuwjxCxYhHHR4eo3dySPnrCxTTz7Q/7tGGM=;
 b=XeUk2kwAS59yY4oUhO7Iet475d/qd+T461LzJdl1uj9i7P8SGV9/9sfwV8HqaPEjmO
 ttqtd/uFLvsZarGHEQQpFGR12XXqtdNyqUoG9vEUZTbewhTc4hB4hCFe2ISS0TP/a47H
 aR5crxK2QViX/e9DoAiFKvs7UdLPyaQaG9C+97xdNZTwccPYnTnrwIxEo2anwTr0G5eK
 p6qaFLUmE22/0Sfisy4lfu78HRvUNXvenM0BI08YBBrD3Zn9vCq4tCT9naiXy79qFk8Y
 zjdUG1Ox4B5qWTKbp6X7hmpqL0MQtwwoGbujX4EvTMETAcE/SV14URyzgHYUpeZejecr
 KRaA==
X-Gm-Message-State: AB4q+uFYEhGpDMe3mKISFWgiQhfetxpdcVy2N7pMnoXjApORw2GC/aOB
 O5oQ2L7QDyqOzUtDN9glwtCbNXffz7zsceZciIuJlam6BdNQ4bcItmXQ0nfYXK3rPfAYF4n4jAe
 ZJo6nc1k=
X-Gm-Gg: AZFdTZf+DCgDpQ+Lh0j6Pjl7D4b4y4hwEUZcZsOb0a2MbJk6EkuJcMDO+Px+1jB9+Q4
 XC1iLFxv8RT+NW/O6ko1KiIQll9iMP1RUzqIlxStPmqdOFrB+DNQMuu8iyA2bA9z2pKC8L42LZa
 AY2dTnrcxxyrPZWN0qbE2jZr5IgBJJmnadoFy1O/HchNYGrAW4baPCSiEFAfgJuAznsGr3woHdH
 /HSzHSKoP5QLjAi/QMiRHkfCnn7dIHpFKRR7r7b/di7yfZq1/jTyrUi39o17sb02JtyxwOnDuX2
 861Em4uXog1ipy1syhIs9uNLdTbT+JjZD9qnAwc5VR3eMtrfib5GLYxkseYtsOYolnKYD7s3BT4
 LzWjGVWqA5LlmJrny6t/NA479N1nMGltiGvveu8egA2bBzXjduxSirWqz905dbERD930TDuLW/S
 6yGiaJsTXMNPF3R4ZlidgasCr6Kng0594348tMSUZWFBbf0JsOxkrqgiXeqCvuVKdEszBD+tGa3
 oXlTjhDRJeqboFQpiCauVoplQSpXb/aiRt7EvHLmw4l0DlcI80jweyiF6wEmL5ULpD6EmVpbY+J
 daBp7wbNXzImRnqL+jOAp7/oQ8Oagy2ObL5+8aR5YNY1NKPSalnMRrQ=
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id
 5a478bee46e88-38b27a7cd2dmr2517117eec.12.1797937675295; 
 Tue, 22 Dec 2026 03:07:55 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:54 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 49/52] accel/tcg: Use start/last in tlb_flush_range_locked
Date: Tue, 22 Dec 2026 22:01:32 +1100
Message-ID: <20261222110135.3769238-50-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Change from addr/len to start/last in the implementation.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 70 +++++++++++++++++++++++++---------------------
 1 file changed, 38 insertions(+), 32 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 83a3004530..8829d363b4 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -626,7 +626,7 @@ void tlb_flush_page_all_cpus_synced(CPUState *src, vaddr addr)
 
 /* Return true if the entire tlb was flushed. */
 static bool tlb_flush_range_locked(CPUState *cpu, int midx,
-                                   vaddr addr, vaddr len,
+                                   vaddr start, vaddr last,
                                    unsigned bits)
 {
     CPUTLBDesc *d = &cpu->neg.tlb.d[midx];
@@ -640,10 +640,10 @@ static bool tlb_flush_range_locked(CPUState *cpu, int midx,
      * TODO: Perhaps allow bits to be a few bits less than the size.
      * For now, just flush the entire TLB.
      *
-     * If @len is larger than the tlb size, then it will take longer to
-     * test all of the entries in the TLB than it will to flush it all.
+     * If [start:last] is larger than the tlb size, then it will take longer
+     * to test all of the entries in the TLB than it will to flush it all.
      */
-    if (mask < f->mask || len > f->mask) {
+    if (mask < f->mask || ((start ^ last) & ~f->mask) != 0) {
         tlb_flush_one_mmuidx_locked(cpu, midx, get_clock_realtime());
         return true;
     }
@@ -653,26 +653,29 @@ static bool tlb_flush_range_locked(CPUState *cpu, int midx,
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
+    for (vaddr page = start; ; page += TARGET_PAGE_SIZE) {
         CPUTLBEntry *entry = tlb_entry(cpu, midx, page);
 
         if (tlb_flush_entry_mask_locked(entry, page, mask)) {
             tlb_n_used_entries_dec(cpu, midx);
         }
         tlb_flush_vtlb_page_mask_locked(cpu, midx, page, mask);
+
+        if (page == last) {
+            break;
+        }
     }
     return false;
 }
 
 typedef struct {
-    vaddr addr;
-    vaddr len;
+    vaddr start;
+    vaddr last;
     MMUIdxMap idxmap;
     unsigned bits;
 } TLBFlushRangeData;
@@ -688,8 +691,8 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
     qemu_spin_lock(&cpu->neg.tlb.c.lock);
     for (mmu_idx = 0; mmu_idx < NB_MMU_MODES; mmu_idx++) {
         if ((d.idxmap >> mmu_idx) & 1) {
-            flush_all |= tlb_flush_range_locked(cpu, mmu_idx, d.addr,
-                                                d.len, d.bits);
+            flush_all |= tlb_flush_range_locked(cpu, mmu_idx, d.start,
+                                                d.last, d.bits);
         }
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
@@ -698,7 +701,8 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
      * If the length is larger than the jump cache size, then it will take
      * longer to clear each entry individually than it will to clear it all.
      */
-    if (flush_all || d.len >= (TARGET_PAGE_SIZE * TB_JMP_CACHE_SIZE)) {
+    if (flush_all ||
+        ((d.last - d.start) >> TARGET_PAGE_BITS) + 1 >= TB_JMP_CACHE_SIZE) {
         tcg_flush_jmp_cache(cpu);
         return;
     }
@@ -707,10 +711,11 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
      * Discard jump cache entries for any tb which might potentially
      * overlap the flushed pages, which includes the previous.
      */
-    d.addr -= TARGET_PAGE_SIZE;
-    for (vaddr i = 0, n = d.len / TARGET_PAGE_SIZE + 1; i < n; i++) {
-        tb_jmp_cache_clear_page(cpu, d.addr);
-        d.addr += TARGET_PAGE_SIZE;
+    tb_jmp_cache_clear_page(cpu, d.start - TARGET_PAGE_SIZE);
+    for (vaddr page = d.start; ; page += TARGET_PAGE_SIZE) {
+        if (page == d.last) {
+            break;
+        }
     }
 }
 
@@ -726,7 +731,12 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
                                vaddr len, MMUIdxMap idxmap,
                                unsigned bits)
 {
-    TLBFlushRangeData d;
+    TLBFlushRangeData d = {
+        .start = addr & TARGET_PAGE_MASK,
+        .last = (addr + len - 1) & TARGET_PAGE_MASK,
+        .idxmap = idxmap,
+        .bits = bits,
+    };
 
     assert_cpu_is_self_or_stopped(cpu);
 
@@ -735,21 +745,16 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
         tlb_flush_by_mmuidx(cpu, idxmap);
         return;
     }
+
     /*
      * If all bits are significant, and len is small,
      * this devolves to tlb_flush_page.
      */
-    if (len <= TARGET_PAGE_SIZE && bits >= target_long_bits()) {
+    if (d.start == d.last && bits >= target_long_bits()) {
         tlb_flush_page_by_mmuidx(cpu, addr, idxmap);
         return;
     }
 
-    /* This should already be page aligned */
-    d.addr = addr & TARGET_PAGE_MASK;
-    d.len = len;
-    d.idxmap = idxmap;
-    d.bits = bits;
-
     tlb_flush_range_by_mmuidx_async_0(cpu, d);
 }
 
@@ -765,7 +770,13 @@ void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
                                                MMUIdxMap idxmap,
                                                unsigned bits)
 {
-    TLBFlushRangeData d, *p;
+    TLBFlushRangeData d = {
+        .start = addr & TARGET_PAGE_MASK,
+        .last = (addr + len - 1) & TARGET_PAGE_MASK,
+        .idxmap = idxmap,
+        .bits = bits,
+    };
+    TLBFlushRangeData *p;
     CPUState *dst_cpu;
 
     /* If no page bits are significant, this devolves to tlb_flush. */
@@ -773,21 +784,16 @@ void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
         tlb_flush_by_mmuidx_all_cpus_synced(src_cpu, idxmap);
         return;
     }
+
     /*
      * If all bits are significant, and len is small,
      * this devolves to tlb_flush_page.
      */
-    if (len <= TARGET_PAGE_SIZE && bits >= target_long_bits()) {
+    if (d.start == d.last && bits >= target_long_bits()) {
         tlb_flush_page_by_mmuidx_all_cpus_synced(src_cpu, addr, idxmap);
         return;
     }
 
-    /* This should already be page aligned */
-    d.addr = addr & TARGET_PAGE_MASK;
-    d.len = len;
-    d.idxmap = idxmap;
-    d.bits = bits;
-
     /* Allocate a separate data block for each destination cpu.  */
     CPU_FOREACH(dst_cpu) {
         if (dst_cpu != src_cpu) {
-- 
2.53.0


