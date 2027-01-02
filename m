Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842C4606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=sLmwSoWc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUb-0002ZC-9z; Sat, 02 Jan 2027 04:33:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUZ-0002Yy-NB
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:39 -0500
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUX-0003P3-PX
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:39 -0500
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-1e1a25c75d3so2840615c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882416; x=1799487216;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ymLECzkMtx8Ea2EM6QLKMksPxT/9q0bx8qzROqgoyRw=;
 b=sLmwSoWc/EW7KxKCSflwE7ji11APD8r6UJ9+M4oA1NIHkwBFhGjsRDsTYoKl9vwxR1
 vfb43lLmzcG5xNvqz03R7cfWhI//QJwHy4LEVVEDUReMbnp+WY17iQJ6cmCy4FdcZYWb
 Yypm0XkYYpeelXQJuBpz0MwFQ3NRPq+37Wntm09SQlbUMy/5TY+n14WstvVGqGGIoqvs
 GONnKVxWtORnAWjMNvkEgnCft/u6vyrWvIf1eQDjMOQUDQUavrRpn9q5hZRMOBP9OhLe
 s42aEXNcoMp87Bdjmk/cKjMfFq4ETlmv/S8H3cNzLWeWmtG7udoznf7oqF9/LnteprqW
 r36w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882416; x=1799487216;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ymLECzkMtx8Ea2EM6QLKMksPxT/9q0bx8qzROqgoyRw=;
 b=12f7MnpDBP8bnRqNa8hZNq9VFSgWuN6/EkMU/Zy0nfLhu56U0p7RZguH2d4tE6lnp2
 gAEZRniYsFQixhjZWycmViLUVPBC+kewXAdiOusoSDilHwVL6IaLH60bB3gfM24O9c/w
 Tf5MOj+CIPMog3g/YQ3vQO1Pa4QrCkuqNfyLugcdXOeecrFw1rhkueyzo579eqShfhlA
 q7CAcYRIyGEqxS8e9Zar/Z65NVwpwX9Ubd/wLVeRyCfdfo2cj165He8mlF+Y4SlV6F07
 o/fHFdam1IVRPYyKdoPqzVvwVeSM/iio/3w0VAYJGBmLJSdu+pXK4i2SbOpqE5cgSLRE
 nynw==
X-Gm-Message-State: AB4q+uGoakBTwZ+bDXhDOuYpTYL+wcznfW//Q5A6QwXT3R7Dnv+SwLsB
 1YC1b6QIYKBROD9U9JXU3oC09I70kAvGP3uXrgApMZUm0g9zrLKNeJpi2tLTCJUQ0CUxQdFhUxE
 XloWiwXs=
X-Gm-Gg: AZFdTZfUGf7xr8Dc+KbIhgmOT9/H0ITRZWtMcQPJwjdmk7easlw9IKYVjJJi1W9ExA/
 /oGFi/gTeR6iuMs5gDRQUOMrVE4A+sB3NVy/ASbozOp9iBNTuNloFJpE3NhbgYDlhzqh/nJI26x
 ny8B9vBD/APWlLe7Z2ZQFa2w9iyXoJ29RMoDKU6lpTzZzOY/XdOqSVaVp82BHVQ80RlWdoPHJMI
 2iPoEAA8fGqTJbh3RGiyQMK1UFWaw8DDnfIssRYzIzEVdUexyoxu+2GRhN2P2RSvU2TWqzxVqQ2
 5Wid+oogSyJK5AEellIcsRMNkh8Qj2pSmX9w50cL+kSvbR+cSyOiCQ4okGMPvqS7+8ggulXhX7O
 rxX872YMqxXNfmIdwXgRUDWrhGKXXE/1kSuR0JNaDvMZwQq7RgY3YNcK/Fk1t0FKO56Lif2tibb
 x5aTcYqxFh+v0YVgT4z+tem+7U3bbAnC01+gnqRof527IFCmDFCDPHGdvheuknWmSpMT2mQz8yn
 IbP+cyqvmamWDwfm5GEJ9WdWrgwYRjwIjRuMpIZoYdn+qn1ylBm0HbUK5xqI7zZLyNBusOQFA38
 lY+C079zH27O0+FDCg/vNMAvQhFw/ReXV51b/gnSKqZ7/2mEl3Gij3w=
X-Received: by 2002:a05:701a:cb91:20b0:1c6:77d1:15c3 with SMTP id
 a92af1059eb24-1c9b6883ee1mr31346170c88.6.1798882416108; 
 Sat, 02 Jan 2027 01:33:36 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:35 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 14/88] accel/tcg: Pass TLBLookupOutput to do_st*_mmio_leN
Date: Sat,  2 Jan 2027 20:31:45 +1100
Message-ID: <20270102093259.2313570-15-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122f;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x122f.google.com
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
 accel/tcg/cputlb.c | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 4b1f815e1d..a0290ef5b6 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -2451,7 +2451,7 @@ static uint64_t int_st_mmio_leN(CPUState *cpu, CPUTLBEntryFull *full,
     return val_le;
 }
 
-static uint64_t do_st_mmio_leN(CPUState *cpu, CPUTLBEntryFull *full,
+static uint64_t do_st_mmio_leN(CPUState *cpu, TLBLookupOutput *o,
                                uint64_t val_le, vaddr addr, int size,
                                int mmu_idx, uintptr_t ra)
 {
@@ -2461,15 +2461,15 @@ static uint64_t do_st_mmio_leN(CPUState *cpu, CPUTLBEntryFull *full,
 
     tcg_debug_assert(size > 0 && size <= 8);
 
-    section = io_prepare(&mr_offset, cpu, full, addr, ra);
+    section = io_prepare(&mr_offset, cpu, o->full, addr, ra);
     mr = section->mr;
 
     BQL_LOCK_GUARD();
-    return int_st_mmio_leN(cpu, full, val_le, addr, size, mmu_idx,
+    return int_st_mmio_leN(cpu, o->full, val_le, addr, size, mmu_idx,
                            ra, mr, mr_offset);
 }
 
-static uint64_t do_st16_mmio_leN(CPUState *cpu, CPUTLBEntryFull *full,
+static uint64_t do_st16_mmio_leN(CPUState *cpu, TLBLookupOutput *o,
                                  Int128 val_le, vaddr addr, int size,
                                  int mmu_idx, uintptr_t ra)
 {
@@ -2479,13 +2479,13 @@ static uint64_t do_st16_mmio_leN(CPUState *cpu, CPUTLBEntryFull *full,
 
     tcg_debug_assert(size > 8 && size <= 16);
 
-    section = io_prepare(&mr_offset, cpu, full, addr, ra);
+    section = io_prepare(&mr_offset, cpu, o->full, addr, ra);
     mr = section->mr;
 
     BQL_LOCK_GUARD();
-    int_st_mmio_leN(cpu, full, int128_getlo(val_le), addr, 8,
+    int_st_mmio_leN(cpu, o->full, int128_getlo(val_le), addr, 8,
                     mmu_idx, ra, mr, mr_offset);
-    return int_st_mmio_leN(cpu, full, int128_gethi(val_le), addr + 8,
+    return int_st_mmio_leN(cpu, o->full, int128_gethi(val_le), addr + 8,
                            size - 8, mmu_idx, ra, mr, mr_offset + 8);
 }
 
@@ -2500,7 +2500,7 @@ static uint64_t do_st_leN(CPUState *cpu, MMULookupPageData *p,
     unsigned tmp, half_size;
 
     if (unlikely(p->o.flags & TLB_MMIO)) {
-        return do_st_mmio_leN(cpu, p->o.full, val_le, p->addr,
+        return do_st_mmio_leN(cpu, &p->o, val_le, p->addr,
                               p->size, mmu_idx, ra);
     } else if (unlikely(p->o.flags & TLB_DISCARD_WRITE)) {
         return val_le >> (p->size * 8);
@@ -2548,7 +2548,7 @@ static uint64_t do_st16_leN(CPUState *cpu, MMULookupPageData *p,
     MemOp atom;
 
     if (unlikely(p->o.flags & TLB_MMIO)) {
-        return do_st16_mmio_leN(cpu, p->o.full, val_le, p->addr,
+        return do_st16_mmio_leN(cpu, &p->o, val_le, p->addr,
                                 size, mmu_idx, ra);
     } else if (unlikely(p->o.flags & TLB_DISCARD_WRITE)) {
         return int128_gethi(val_le) >> ((size - 8) * 8);
@@ -2593,7 +2593,7 @@ static void do_st_1(CPUState *cpu, MMULookupPageData *p, uint8_t val,
                     int mmu_idx, uintptr_t ra)
 {
     if (unlikely(p->o.flags & TLB_MMIO)) {
-        do_st_mmio_leN(cpu, p->o.full, val, p->addr, 1, mmu_idx, ra);
+        do_st_mmio_leN(cpu, &p->o, val, p->addr, 1, mmu_idx, ra);
     } else if (unlikely(p->o.flags & TLB_DISCARD_WRITE)) {
         /* nothing */
     } else {
@@ -2608,7 +2608,7 @@ static void do_st_2(CPUState *cpu, MMULookupPageData *p, uint16_t val,
         if ((memop & MO_BSWAP) != MO_LE) {
             val = bswap16(val);
         }
-        do_st_mmio_leN(cpu, p->o.full, val, p->addr, 2, mmu_idx, ra);
+        do_st_mmio_leN(cpu, &p->o, val, p->addr, 2, mmu_idx, ra);
     } else if (unlikely(p->o.flags & TLB_DISCARD_WRITE)) {
         /* nothing */
     } else {
@@ -2627,7 +2627,7 @@ static void do_st_4(CPUState *cpu, MMULookupPageData *p, uint32_t val,
         if ((memop & MO_BSWAP) != MO_LE) {
             val = bswap32(val);
         }
-        do_st_mmio_leN(cpu, p->o.full, val, p->addr, 4, mmu_idx, ra);
+        do_st_mmio_leN(cpu, &p->o, val, p->addr, 4, mmu_idx, ra);
     } else if (unlikely(p->o.flags & TLB_DISCARD_WRITE)) {
         /* nothing */
     } else {
@@ -2646,7 +2646,7 @@ static void do_st_8(CPUState *cpu, MMULookupPageData *p, uint64_t val,
         if ((memop & MO_BSWAP) != MO_LE) {
             val = bswap64(val);
         }
-        do_st_mmio_leN(cpu, p->o.full, val, p->addr, 8, mmu_idx, ra);
+        do_st_mmio_leN(cpu, &p->o, val, p->addr, 8, mmu_idx, ra);
     } else if (unlikely(p->o.flags & TLB_DISCARD_WRITE)) {
         /* nothing */
     } else {
@@ -2751,7 +2751,7 @@ static void do_st16_mmu(CPUState *cpu, vaddr addr, Int128 val,
             if ((l.memop & MO_BSWAP) != MO_LE) {
                 val = bswap128(val);
             }
-            do_st16_mmio_leN(cpu, l.page[0].o.full, val, addr,
+            do_st16_mmio_leN(cpu, &l.page[0].o, val, addr,
                              16, l.mmu_idx, ra);
         } else if (unlikely(l.page[0].o.flags & TLB_DISCARD_WRITE)) {
             /* nothing */
-- 
2.53.0


