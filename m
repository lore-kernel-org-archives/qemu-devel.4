Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B643606A684
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aDgoCenB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUo-0002i6-KW; Sat, 02 Jan 2027 04:33:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUm-0002hm-Gy
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:52 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUk-00054q-Ge
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:52 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38af265f23cso20634612eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882429; x=1799487229;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MLuGCzfS7UeOMiGJdqZGPCLV6koSHnkb97Hr8KcJ+vI=;
 b=aDgoCenBk0AZ19lDBcEJvKr6lDMsvSzkoBrY7VtaW1HuHdcn08yy/SEArfgCvhCwG2
 UMdm3PLoauI6s0TXqNFJ2bCtPZwAIdWJV5LNtw6V2pX5SJXOMiGXjAe9jX/gLxv63bMX
 anYRZgKBAy0VXoMwkcnTKxcAaMOUqcNyNR1TzlAOU9lx4dKRYiBbwMOvCv3HxkL0RCOw
 0hjDEQCk24J2cYY+cY3/qh8x9+SQ22btXQfETD2kIPhjJ416S7YNqe3Ivcjq/VMTjlNi
 T18oBG8FCF0eGPv0jh8h8WcNpD1rNzkUmAuPHbY7v2/7FghQ5xFdSbH3ifF5Npcrqbm+
 m7Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882429; x=1799487229;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MLuGCzfS7UeOMiGJdqZGPCLV6koSHnkb97Hr8KcJ+vI=;
 b=LsBFN536vk5nhywPHVLD6Z+5+IoO/22m93glB76b6wGkPpxmywXxJW1IiNAxfg/qlM
 lJZFbvt6q9uJqxdg9kyFaOA5QlIBrcG98SWadO54bBTtOptzjjf0z111F98lIaCoBprH
 hnU4r5+g54iPRNPWg2EVZsZSKO2+P375juAiLCsXjHyQpf/jNr8XTIkLmxZAvxStF5iV
 P6rAAMoW66hyQ6PMsaSk7pcXQ3XVG0Hhv7Ph78R7cqDKIH2NswrKP/kBiQINqt58tWw7
 aFDy8pJdNoMuMfe2TO6+Aynsl7YMbK/6qZdXjCOCDIylKUVmxLmM+VRv1bYyQVCTiDF/
 ix1A==
X-Gm-Message-State: AB4q+uGZdAEyIdsWFmoxGItzIA61/0lrLMjDZiDf/mA5vxlNGfXPmBmJ
 9ZOkuAQ2FWqmU3XIfkSvd7zUlc0p74m5OvgQBBFWNTQIleMhR+aHNCtX3dDcW6c4P/iJTWCLxc3
 PgzPD/MM=
X-Gm-Gg: AZFdTZd/QM7GXxelTkXC07qumT/ikPckj4vLJvVo7qtPY4S8xoFQR437090SNNvUs36
 8sXDvik1WPe40c6Nx3T9PILMca63iiRS9AkA+RmScECaWLtCShP7r+0bmD6/+0qDAtbe+QG8tZG
 T/CmmLlADfO4qvF/r8Cy7wc/khoGGPHCVyEtQy09OC5ML9hOKPAxL/IqbByQTnE3jagQP/8wpkt
 biFSN/k3Y7QVM1M5gXeCEiTgTxgnWFXDW7Oh30eolCN1lred6gRVJ/mNZv1zla9u4ug6zL/EryE
 wIYGOzqrOOZAtY1ykxF6CKPE2Q7CCP1sGeiC47WZpz9Yk4nv0vgX7CCL271+NjMRpRo51VivPAj
 FtB1DlmvNS85hzvvbis+FU/42OsBhDKTGvyMFsM3o76qbzL+PHP4E/DHC4dxweY6ekkW5byH21K
 pF4JR6u0WGmIPwIuYd7DkjFGyvhlZUKtWryRTcDW4wPbI9qV7QN3p+E/3bB0JhTk0jkWoHdw+/+
 KaY2olvqUTs9lH7vZmaKLin8nSY/Js1uG3d11z1wO+RpCuf/t3Orsig2ZzkTRLQwAKVVulnOYAp
 GeCwTZ/8+sM73F4MpRAWz4C+cygCD1d4ttcZl0/MeJruMoj3GghVqF8ahGwVLUB7i8RNjHmFLHa
 R
X-Received: by 2002:a05:7301:4195:b0:386:c3c2:a37b with SMTP id
 5a478bee46e88-38b1487af36mr55746989eec.4.1798882428936; 
 Sat, 02 Jan 2027 01:33:48 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:48 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 20/88] accel/tcg: Implement tlb_flush_page* with
 tlb_flush_range*
Date: Sat,  2 Jan 2027 20:31:51 +1100
Message-ID: <20270102093259.2313570-21-richard.henderson@linaro.com>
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 199 ++++++---------------------------------------
 1 file changed, 23 insertions(+), 176 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 16d348e04d..201dadc97b 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -489,166 +489,6 @@ static void tlbdesc_flush_vtlb_page_mask_locked(CPUTLBDesc *d, vaddr page,
     }
 }
 
-/* Return true if the entire tlb was flushed. */
-static bool tlb_flush_page_locked(CPUState *cpu, int midx, vaddr page)
-{
-    vaddr lp_addr = cpu->neg.tlb.d[midx].large_page_addr;
-    vaddr lp_mask = cpu->neg.tlb.d[midx].large_page_mask;
-
-    /* Check if we need to flush due to large pages.  */
-    if ((page & lp_mask) == lp_addr) {
-        tlb_flush_one_mmuidx_locked(cpu, midx, get_clock_realtime());
-        return true;
-    }
-    if (tlb_flush_entry_locked(tlb_entry(cpu, midx, page), page)) {
-        tlb_n_used_entries_dec(cpu, midx);
-    }
-    tlbdesc_flush_vtlb_page_mask_locked(&cpu->neg.tlb.d[midx], page, -1);
-    return false;
-}
-
-/**
- * tlb_flush_page_by_mmuidx_async_0:
- * @cpu: cpu on which to flush
- * @addr: page of virtual address to flush
- * @idxmap: set of mmu_idx to flush
- *
- * Helper for tlb_flush_page_by_mmuidx and friends, flush one page
- * at @addr from the tlbs indicated by @idxmap from @cpu.
- */
-static void tlb_flush_page_by_mmuidx_async_0(CPUState *cpu,
-                                             vaddr addr,
-                                             MMUIdxMap idxmap)
-{
-    bool flush_all = false;
-
-    assert_cpu_is_self_or_stopped(cpu);
-
-    qemu_spin_lock(&cpu->neg.tlb.c.lock);
-    /*
-     * An mmu_idx that is clean in c.dirty has been flushed and holds no
-     * entries, so only the dirty ones need scanning.
-     */
-    for (MMUIdxMap w = idxmap & cpu->neg.tlb.c.dirty; w != 0; w &= w - 1) {
-        flush_all |= tlb_flush_page_locked(cpu, ctz32(w), addr);
-    }
-    qemu_spin_unlock(&cpu->neg.tlb.c.lock);
-
-    /*
-     * Discard jump cache entries for any tb which might potentially
-     * overlap the flushed page, which includes the previous.
-     */
-    if (flush_all) {
-        tcg_flush_jmp_cache(cpu);
-    } else {
-        tb_jmp_cache_clear_page(cpu, addr - TARGET_PAGE_SIZE);
-        tb_jmp_cache_clear_page(cpu, addr);
-    }
-}
-
-/**
- * tlb_flush_page_by_mmuidx_async_1:
- * @cpu: cpu on which to flush
- * @data: encoded addr + idxmap
- *
- * Helper for tlb_flush_page_by_mmuidx and friends, called through
- * async_run_on_cpu.  The idxmap parameter is encoded in the page
- * offset of the target_ptr field.  This limits the set of mmu_idx
- * that can be passed via this method.
- */
-static void tlb_flush_page_by_mmuidx_async_1(CPUState *cpu,
-                                             run_on_cpu_data data)
-{
-    vaddr addr_and_idxmap = data.target_ptr;
-    vaddr addr = addr_and_idxmap & TARGET_PAGE_MASK;
-    MMUIdxMap idxmap = addr_and_idxmap & ~TARGET_PAGE_MASK;
-
-    tlb_flush_page_by_mmuidx_async_0(cpu, addr, idxmap);
-}
-
-typedef struct {
-    vaddr addr;
-    MMUIdxMap idxmap;
-} TLBFlushPageByMMUIdxData;
-
-/**
- * tlb_flush_page_by_mmuidx_async_2:
- * @cpu: cpu on which to flush
- * @data: allocated addr + idxmap
- *
- * Helper for tlb_flush_page_by_mmuidx and friends, called through
- * async_run_on_cpu.  The addr+idxmap parameters are stored in a
- * TLBFlushPageByMMUIdxData structure that has been allocated
- * specifically for this helper.  Free the structure when done.
- */
-static void tlb_flush_page_by_mmuidx_async_2(CPUState *cpu,
-                                             run_on_cpu_data data)
-{
-    TLBFlushPageByMMUIdxData *d = data.host_ptr;
-
-    tlb_flush_page_by_mmuidx_async_0(cpu, d->addr, d->idxmap);
-    g_free(d);
-}
-
-void tlb_flush_page_by_mmuidx(CPUState *cpu, vaddr addr, MMUIdxMap idxmap)
-{
-    assert_cpu_is_self_or_stopped(cpu);
-
-    /* This should already be page aligned */
-    addr &= TARGET_PAGE_MASK;
-
-    tlb_flush_page_by_mmuidx_async_0(cpu, addr, idxmap);
-}
-
-void tlb_flush_page(CPUState *cpu, vaddr addr)
-{
-    tlb_flush_page_by_mmuidx(cpu, addr, ALL_MMUIDX_BITS);
-}
-
-void tlb_flush_page_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
-                                              vaddr addr,
-                                              MMUIdxMap idxmap)
-{
-    /* This should already be page aligned */
-    addr &= TARGET_PAGE_MASK;
-
-    /*
-     * Allocate memory to hold addr+idxmap only when needed.
-     * See tlb_flush_page_by_mmuidx for details.
-     */
-    if (idxmap < TARGET_PAGE_SIZE) {
-        flush_all_helper(src_cpu, tlb_flush_page_by_mmuidx_async_1,
-                         RUN_ON_CPU_TARGET_PTR(addr | idxmap));
-        async_safe_run_on_cpu(src_cpu, tlb_flush_page_by_mmuidx_async_1,
-                              RUN_ON_CPU_TARGET_PTR(addr | idxmap));
-    } else {
-        CPUState *dst_cpu;
-        TLBFlushPageByMMUIdxData *d;
-
-        /* Allocate a separate data block for each destination cpu.  */
-        CPU_FOREACH(dst_cpu) {
-            if (dst_cpu != src_cpu) {
-                d = g_new(TLBFlushPageByMMUIdxData, 1);
-                d->addr = addr;
-                d->idxmap = idxmap;
-                async_run_on_cpu(dst_cpu, tlb_flush_page_by_mmuidx_async_2,
-                                 RUN_ON_CPU_HOST_PTR(d));
-            }
-        }
-
-        d = g_new(TLBFlushPageByMMUIdxData, 1);
-        d->addr = addr;
-        d->idxmap = idxmap;
-        async_safe_run_on_cpu(src_cpu, tlb_flush_page_by_mmuidx_async_2,
-                              RUN_ON_CPU_HOST_PTR(d));
-    }
-}
-
-void tlb_flush_page_all_cpus_synced(CPUState *src, vaddr addr)
-{
-    tlb_flush_page_by_mmuidx_all_cpus_synced(src, addr, ALL_MMUIDX_BITS);
-}
-
 /* Return true if the entire tlb was flushed. */
 static bool tlb_flush_range_locked(CPUState *cpu, int midx,
                                    vaddr addr, vaddr len,
@@ -761,14 +601,6 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
         tlb_flush_by_mmuidx(cpu, idxmap);
         return;
     }
-    /*
-     * If all bits are significant, and len is small,
-     * this devolves to tlb_flush_page.
-     */
-    if (len <= TARGET_PAGE_SIZE && bits >= target_long_bits()) {
-        tlb_flush_page_by_mmuidx(cpu, addr, idxmap);
-        return;
-    }
 
     /* This should already be page aligned */
     d.addr = addr & TARGET_PAGE_MASK;
@@ -785,6 +617,16 @@ void tlb_flush_page_bits_by_mmuidx(CPUState *cpu, vaddr addr,
     tlb_flush_range_by_mmuidx(cpu, addr, TARGET_PAGE_SIZE, idxmap, bits);
 }
 
+void tlb_flush_page_by_mmuidx(CPUState *cpu, vaddr addr, MMUIdxMap idxmap)
+{
+    tlb_flush_page_bits_by_mmuidx(cpu, addr, idxmap, target_long_bits());
+}
+
+void tlb_flush_page(CPUState *cpu, vaddr addr)
+{
+    tlb_flush_page_by_mmuidx(cpu, addr, ALL_MMUIDX_BITS);
+}
+
 void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
                                                vaddr addr,
                                                vaddr len,
@@ -799,14 +641,6 @@ void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
         tlb_flush_by_mmuidx_all_cpus_synced(src_cpu, idxmap);
         return;
     }
-    /*
-     * If all bits are significant, and len is small,
-     * this devolves to tlb_flush_page.
-     */
-    if (len <= TARGET_PAGE_SIZE && bits >= target_long_bits()) {
-        tlb_flush_page_by_mmuidx_all_cpus_synced(src_cpu, addr, idxmap);
-        return;
-    }
 
     /* This should already be page aligned */
     d.addr = addr & TARGET_PAGE_MASK;
@@ -837,6 +671,19 @@ void tlb_flush_page_bits_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
                                               idxmap, bits);
 }
 
+void tlb_flush_page_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
+                                              vaddr addr,
+                                              MMUIdxMap idxmap)
+{
+    tlb_flush_page_bits_by_mmuidx_all_cpus_synced(src_cpu, addr, idxmap,
+                                                  target_long_bits());
+}
+
+void tlb_flush_page_all_cpus_synced(CPUState *src, vaddr addr)
+{
+    tlb_flush_page_by_mmuidx_all_cpus_synced(src, addr, ALL_MMUIDX_BITS);
+}
+
 /* update the TLBs so that writes to code in the virtual page 'addr'
    can be detected */
 void tlb_protect_code(ram_addr_t ram_addr)
-- 
2.53.0


