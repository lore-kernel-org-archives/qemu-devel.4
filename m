Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF980606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lfyoLgiU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUM-0002Uj-51; Sat, 02 Jan 2027 04:33:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUG-0002Sj-Iw
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:20 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUE-0001Aq-HM
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:20 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-38a2a394335so12358932eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882397; x=1799487197;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OBqk9LXa0QxhFNXXzlmIeDhxdQkVDYydPZYxUYPShjs=;
 b=lfyoLgiUrLgqFZc6P5oLcnuM4wvoKVvYd3cWRPB4k37yAsupahM5c2EUXY0n1GBAPM
 MHvYsZMp0Q9tTGSG35K+b4XXU/CzXTbxWlrScpUZynV017SqIhmHgdeFr2vXji9srJfb
 Jq1i9mkhXBm+5rntZP7CjipG9VIBMWiP1ONry9pSAqYckeKsmTYw7Te0cCLqkDxLf+bh
 tBYBqiteveYt1jW0+Bt9S9sO5fHo+dlAyPq0cDepbMnPflFbQkFqc0rPgGNAgy4TyqcV
 VcklF6eb7rN2/SiR+qvQYW+17EjmJGRNuFLFSih0YK+JOIXiKtnB0UnXppbMwd2VfYxt
 brlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882397; x=1799487197;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OBqk9LXa0QxhFNXXzlmIeDhxdQkVDYydPZYxUYPShjs=;
 b=Vr9628cf2CbdqAo0Ibor/t1v7Ci0lkdV/ATjaBP/iWlwjjHhQdKPNHQqvQE/i4g/Bi
 VUVnJjW5uBzbI8qc4P+Kb6rhnrFkeu2rWuMKHuVRDcscIBSO5sTMkLEZkp2+FwmdRqi5
 F/T+VYTwlMDldQP8IRlSjmmjEJxiPs3YajbLYyOnseLGZkrRWYZFlg9/yHuksAnyF8CO
 W/oZU2sTZXJSgmfEh8kTFTHyXxW4J7mRVIvLQ3uNDd5aR4y9l3rf7g9/QZTitMxRVoog
 qd5G/7aXEdNVcfTSY9Cc2/W36/ly6G7sDjaTWyxdG+Aa4+O1VtGpI+qSExkMI98K/I21
 R5Rw==
X-Gm-Message-State: AB4q+uHDkp1ZzPoUEwG8sZBX4XWeoX8ieth6Ec1uTHUl5rBwaCJZCRti
 bq0K/soYF0rPZOHz5/b8yBlxBSK4Xhp8PTaEe746F4tYkO7/kPWa54m/RNWd08lpOmOGx0zTF5A
 mcECE9/I=
X-Gm-Gg: AZFdTZexlHriFRGBJOxIkC6yO9cZPIeSpwUSytWjP7QeYuEHRi5kQtfrx7ZcH716kFf
 1+7RzDns0SGWDwoD/E44eUha+myHD14p3GPhpYBdzGc8IBCft29GyUQkW5gPhwtXsogCUKIeiEw
 ASaZoxxzmFGfJ8egKYNgwgy2VdXhMAmCRwzmg26aHNMlY6kqQwl6AhCuEWym9Ya6jGHSpV1Hifx
 nhwsN+vyKgJ8wgZc7KGW4CqgTjWKsM7PP8cb2h5MmPWi/ZUXzSgp0I78uwLm1G3WFpPot6O8Eef
 nuY/tdEu3AmsXag4Sin80SMjcxieqbhuOFZeJL2mtQ1lQ1rIZU8J8p/9FeWIqkC0gTiFyexC+LY
 rOq2wTTOsy5tidyj1dAeh0X7VJr/aOEDZcOpPiX6KOLoGjesxvMhtfhGFLwxnu++3Uxk+iOzXYC
 4Mj/lQ87CiiLP6Sdvmva35QSfJjNRSDvhZI783a8UKOOBAZL+h96WtLtLT+pi+0j3z/FB+TRxaQ
 x0tRy+ewSqFuN4f7sbY5SS76OTWJUbFoQrLTQ6nqGFXtvZDxvLphQQGglcel/IyAOga+3U3o1LE
 BvPm+WtxTBa0JhkozbPitPHNPanPzTQ0+BzFor5TfIB8fFdPrbnGOYit
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id
 5a478bee46e88-38b1830dd23mr46654911eec.24.1798882396258; 
 Sat, 02 Jan 2027 01:33:16 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:15 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 05/88] accel/tcg: Fix flags usage in mmu_lookup1,
 atomic_mmu_lookup
Date: Sat,  2 Jan 2027 20:31:36 +1100
Message-ID: <20270102093259.2313570-6-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1336.google.com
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

The INVALID bit should only be auto-cleared when we have
just called tlb_fill, not along the victim_tlb_hit path.

In atomic_mmu_lookup, rename tlb_addr to flags, as that
is what we're actually carrying around.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 36 +++++++++++++++++++++++-------------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 0f4d6188d1..7dace21e6e 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1608,7 +1608,7 @@ static bool mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
     uint64_t tlb_addr = tlb_read_idx(entry, access_type);
     bool maybe_resized = false;
     CPUTLBEntryFull *full;
-    int flags;
+    int flags = TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
 
     /* If the TLB entry is for a different page, reload and try again.  */
     if (!tlb_hit(tlb_addr, addr)) {
@@ -1619,8 +1619,14 @@ static bool mmu_lookup1(CPUState *cpu, MMULookupPageData *data, MemOp memop,
             maybe_resized = true;
             index = tlb_index(cpu, mmu_idx, addr);
             entry = tlb_entry(cpu, mmu_idx, addr);
+            /*
+             * With PAGE_WRITE_INV, we set TLB_INVALID_MASK immediately,
+             * to force the next access through tlb_fill.  We've just
+             * called tlb_fill, so we know that this entry *is* valid.
+             */
+            flags &= ~TLB_INVALID_MASK;
         }
-        tlb_addr = tlb_read_idx(entry, access_type) & ~TLB_INVALID_MASK;
+        tlb_addr = tlb_read_idx(entry, access_type);
     }
 
     full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
@@ -1765,10 +1771,10 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
     MemOp mop = get_memop(oi);
     uintptr_t index;
     CPUTLBEntry *tlbe;
-    vaddr tlb_addr;
     void *hostaddr;
     CPUTLBEntryFull *full;
     bool did_tlb_fill = false;
+    int flags;
 
     tcg_debug_assert(mmu_idx < NB_MMU_MODES);
 
@@ -1779,8 +1785,8 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
     tlbe = tlb_entry(cpu, mmu_idx, addr);
 
     /* Check TLB entry and enforce page permissions.  */
-    tlb_addr = tlb_addr_write(tlbe);
-    if (!tlb_hit(tlb_addr, addr)) {
+    flags = TLB_FLAGS_MASK;
+    if (!tlb_hit(tlb_addr_write(tlbe), addr)) {
         if (!victim_tlb_hit(cpu, mmu_idx, index, MMU_DATA_STORE,
                             addr & TARGET_PAGE_MASK)) {
             tlb_fill_align(cpu, addr, MMU_DATA_STORE, mmu_idx,
@@ -1788,8 +1794,13 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
             did_tlb_fill = true;
             index = tlb_index(cpu, mmu_idx, addr);
             tlbe = tlb_entry(cpu, mmu_idx, addr);
+            /*
+             * With PAGE_WRITE_INV, we set TLB_INVALID_MASK immediately,
+             * to force the next access through tlb_fill.  We've just
+             * called tlb_fill, so we know that this entry *is* valid.
+             */
+            flags &= ~TLB_INVALID_MASK;
         }
-        tlb_addr = tlb_addr_write(tlbe) & ~TLB_INVALID_MASK;
     }
 
     /*
@@ -1827,13 +1838,12 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
 
     /* Finish collecting tlb flags for both read and write. */
     full = &cpu->neg.tlb.d[mmu_idx].fulltlb[index];
-    tlb_addr |= tlbe->addr_read;
-    tlb_addr &= TLB_FLAGS_MASK & ~TLB_FORCE_SLOW;
-    tlb_addr |= full->slow_flags[MMU_DATA_STORE];
-    tlb_addr |= full->slow_flags[MMU_DATA_LOAD];
+    flags &= tlbe->addr_read | tlb_addr_write(tlbe);
+    flags |= full->slow_flags[MMU_DATA_STORE];
+    flags |= full->slow_flags[MMU_DATA_LOAD];
 
     /* Notice an IO access or a needs-MMU-lookup access */
-    if (unlikely(tlb_addr & (TLB_MMIO | TLB_DISCARD_WRITE))) {
+    if (unlikely(flags & (TLB_MMIO | TLB_DISCARD_WRITE))) {
         /* There's really nothing that can be done to
            support this apart from stop-the-world.  */
         goto stop_the_world;
@@ -1841,11 +1851,11 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
 
     hostaddr = (void *)((uintptr_t)addr + tlbe->addend);
 
-    if (unlikely(tlb_addr & TLB_NOTDIRTY)) {
+    if (unlikely(flags & TLB_NOTDIRTY)) {
         notdirty_write(cpu, addr, size, full, retaddr);
     }
 
-    if (unlikely(tlb_addr & TLB_WATCHPOINT)) {
+    if (unlikely(flags & TLB_WATCHPOINT)) {
         int wp_flags = 0;
 
         if (full->slow_flags[MMU_DATA_STORE] & TLB_WATCHPOINT) {
-- 
2.53.0


