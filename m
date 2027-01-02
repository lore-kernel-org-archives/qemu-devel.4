Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C07D606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qwi7IKxr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUZ-0002Yz-PW; Sat, 02 Jan 2027 04:33:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUX-0002YP-Il
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:37 -0500
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUV-000372-MO
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:37 -0500
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-1d6231bbce7so1186518c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882414; x=1799487214;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vDM6VI+qtxTGdgT+fM6aJ+uq8RETnB+V3fW/KJil+Jk=;
 b=qwi7IKxr4JAWp85xOF6lXbMx9D5biM8zHQckR2WCP+bmwZZrwWZz+H37EMwqWYISdE
 kSbVc4Jem79JJKd/07ig15gQ5a3SSQpsitqQtS8iuPWr9t7VxMLCcRlpwy3EN/foteO0
 ZgRM57CJbgc1R/p7cyysGEPRjifebgzGurREY6pvyCgqfLw/Cf3UQw/Dxe+3vpv0dw5O
 HodBgVA5CC6/awT1YxKi3uHASN6ZTTJ5Eng5HLYQSYxFQynA3fTutOw6vCGzVymUZoS3
 cP/kMijohpbTPhx4wdedkoLNz3Pa3SEzuSRxFShDySW8f301Q4G0DFP1HewcSu92bR66
 J4aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882414; x=1799487214;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vDM6VI+qtxTGdgT+fM6aJ+uq8RETnB+V3fW/KJil+Jk=;
 b=wrfVd06xCMiIrZ16GyUisV3H2CmDpr3tR1PZQjDAVZ/cC6Bn8gJsAixth9sL27JS+C
 xem9R2g5gpL/Vm0D99Jv308Ksaf5mK+Ul8hU07dVixXzJcOm7Gbw3CXKPWeRD20P9p8E
 yiMT/4ZwIc1YDLR0mz5DFNbmNzs1ow72p0AyBU50b4A8S2qolZuc3chy7UkDSmiSctJ6
 y6afMY2u8bRBl5KlhnnsPtte7ePz5rltooBdaRzNfUut99IPmnJmaJ7O8FWzveRk48zz
 JMs8ai8yE0c/ADBkmtwmnvQBTTTlSxpk8va6nOkqy60MRx0bJVSK2L0IfH2Be08P9upv
 YTjA==
X-Gm-Message-State: AB4q+uGrjy0nXEa3NkHmSRqCR/u9mE0b1E1NCkn4E6TDCUdF/+EsHBsE
 yY/ZYFks5ybgZig/TGsBZ10aDPd6DYGKC4EFe7W5LSNmw87jO7je/Rm4yrhJUqKjuMfaAeUmRrf
 GZpbi3Cw=
X-Gm-Gg: AZFdTZdZ35DGT7bCYdo0ICYVHodMFYVhlRIruQ1bOHblFWNleidH7c65mHI1H3TpmqJ
 mvLqk6nt3AIANWTv/7/gOYSyGJ8wLz+Zc3DiOIcXos9/81LRtvJGfEecA5USSf1h39ENy/1p6AJ
 JeO9vIa20xtMVY0LepNJUDKyXrlYUtD3CRW3CNaZatK0rDet1ZFisO+ZKJ771JHQTij++QWSNdU
 9fwoCJdv34VIdy0W271Mhbtm9LSMCTfFJ36TMQdShqK6HRy1aibHjMpFD0ghqYQ79bIwrP3B3wY
 9qjkeHKvR8CiVc7MT1noqyEoDQSrn0iIrKP4J5cPlsc53rEHbQULVcPKwyaUUB4+HTWGgcrSZjS
 5oA1b27Gei7aEI71KrMV1+BF5yr6NSfjU2qvMjpzKoVEX4JkrpFwvV/PPtRBVqKTY9PTvlTgefj
 WL/kBBibvipUtx3USyDwVa8SOjmH6NfklDvY4obGqWga7YHWvKZcxMr+hT1bBXGuUMIVrb2pZCq
 wuhjeUbrs0wKsMIZ/DnOZFtrdMzslst1tmu7DPCW3gNi+YTnC7m+d+Ly9tSD27WMlBfXOhiIPrF
 a/HvmwPM8Zc8f9Qmw0biOAEaVDraAKhqGRlGOuc8hEpHfq0lBmnVfRE=
X-Received: by 2002:a05:7022:1281:b0:1b5:d170:5d37 with SMTP id
 a92af1059eb24-1c9b7db284amr47617750c88.14.1798882414019; 
 Sat, 02 Jan 2027 01:33:34 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:33 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 13/88] accel/tcg: Pass TLBLookupOutput to do_ld*_mmio_beN
Date: Sat,  2 Jan 2027 20:31:44 +1100
Message-ID: <20270102093259.2313570-14-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1236;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1236.google.com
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
index 4ad4397be8..4b1f815e1d 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1932,7 +1932,7 @@ static uint64_t int_ld_mmio_beN(CPUState *cpu, CPUTLBEntryFull *full,
     return ret_be;
 }
 
-static uint64_t do_ld_mmio_beN(CPUState *cpu, CPUTLBEntryFull *full,
+static uint64_t do_ld_mmio_beN(CPUState *cpu, TLBLookupOutput *o,
                                uint64_t ret_be, vaddr addr, int size,
                                int mmu_idx, MMUAccessType type, uintptr_t ra)
 {
@@ -1942,15 +1942,15 @@ static uint64_t do_ld_mmio_beN(CPUState *cpu, CPUTLBEntryFull *full,
 
     tcg_debug_assert(size > 0 && size <= 8);
 
-    section = io_prepare(&mr_offset, cpu, full, addr, ra);
+    section = io_prepare(&mr_offset, cpu, o->full, addr, ra);
     mr = section->mr;
 
     BQL_LOCK_GUARD();
-    return int_ld_mmio_beN(cpu, full, ret_be, addr, size, mmu_idx,
+    return int_ld_mmio_beN(cpu, o->full, ret_be, addr, size, mmu_idx,
                            type, ra, mr, mr_offset);
 }
 
-static Int128 do_ld16_mmio_beN(CPUState *cpu, CPUTLBEntryFull *full,
+static Int128 do_ld16_mmio_beN(CPUState *cpu, TLBLookupOutput *o,
                                uint64_t ret_be, vaddr addr, int size,
                                int mmu_idx, uintptr_t ra)
 {
@@ -1961,13 +1961,13 @@ static Int128 do_ld16_mmio_beN(CPUState *cpu, CPUTLBEntryFull *full,
 
     tcg_debug_assert(size > 8 && size <= 16);
 
-    section = io_prepare(&mr_offset, cpu, full, addr, ra);
+    section = io_prepare(&mr_offset, cpu, o->full, addr, ra);
     mr = section->mr;
 
     BQL_LOCK_GUARD();
-    a = int_ld_mmio_beN(cpu, full, ret_be, addr, size - 8, mmu_idx,
+    a = int_ld_mmio_beN(cpu, o->full, ret_be, addr, size - 8, mmu_idx,
                         MMU_DATA_LOAD, ra, mr, mr_offset);
-    b = int_ld_mmio_beN(cpu, full, ret_be, addr + size - 8, 8, mmu_idx,
+    b = int_ld_mmio_beN(cpu, o->full, ret_be, addr + size - 8, 8, mmu_idx,
                         MMU_DATA_LOAD, ra, mr, mr_offset + size - 8);
     return int128_make128(b, a);
 }
@@ -2095,7 +2095,7 @@ static uint64_t do_ld_beN(CPUState *cpu, MMULookupPageData *p,
     unsigned tmp, half_size;
 
     if (unlikely(p->o.flags & TLB_MMIO)) {
-        return do_ld_mmio_beN(cpu, p->o.full, ret_be, p->addr, p->size,
+        return do_ld_mmio_beN(cpu, &p->o, ret_be, p->addr, p->size,
                               mmu_idx, type, ra);
     }
 
@@ -2141,7 +2141,7 @@ static Int128 do_ld16_beN(CPUState *cpu, MMULookupPageData *p,
     MemOp atom;
 
     if (unlikely(p->o.flags & TLB_MMIO)) {
-        return do_ld16_mmio_beN(cpu, p->o.full, a, p->addr,
+        return do_ld16_mmio_beN(cpu, &p->o, a, p->addr,
                                 size, mmu_idx, ra);
     }
 
@@ -2187,7 +2187,7 @@ static uint8_t do_ld_1(CPUState *cpu, MMULookupPageData *p, int mmu_idx,
                        MMUAccessType type, uintptr_t ra)
 {
     if (unlikely(p->o.flags & TLB_MMIO)) {
-        return do_ld_mmio_beN(cpu, p->o.full, 0, p->addr, 1,
+        return do_ld_mmio_beN(cpu, &p->o, 0, p->addr, 1,
                               mmu_idx, type, ra);
     } else {
         return *(uint8_t *)p->o.haddr;
@@ -2200,7 +2200,7 @@ static uint16_t do_ld_2(CPUState *cpu, MMULookupPageData *p, int mmu_idx,
     uint16_t ret;
 
     if (unlikely(p->o.flags & TLB_MMIO)) {
-        ret = do_ld_mmio_beN(cpu, p->o.full, 0, p->addr, 2,
+        ret = do_ld_mmio_beN(cpu, &p->o, 0, p->addr, 2,
                              mmu_idx, type, ra);
         if ((memop & MO_BSWAP) == MO_LE) {
             ret = bswap16(ret);
@@ -2221,7 +2221,7 @@ static uint32_t do_ld_4(CPUState *cpu, MMULookupPageData *p, int mmu_idx,
     uint32_t ret;
 
     if (unlikely(p->o.flags & TLB_MMIO)) {
-        ret = do_ld_mmio_beN(cpu, p->o.full, 0, p->addr, 4,
+        ret = do_ld_mmio_beN(cpu, &p->o, 0, p->addr, 4,
                              mmu_idx, type, ra);
         if ((memop & MO_BSWAP) == MO_LE) {
             ret = bswap32(ret);
@@ -2242,7 +2242,7 @@ static uint64_t do_ld_8(CPUState *cpu, MMULookupPageData *p, int mmu_idx,
     uint64_t ret;
 
     if (unlikely(p->o.flags & TLB_MMIO)) {
-        ret = do_ld_mmio_beN(cpu, p->o.full, 0, p->addr, 8,
+        ret = do_ld_mmio_beN(cpu, &p->o, 0, p->addr, 8,
                              mmu_idx, type, ra);
         if ((memop & MO_BSWAP) == MO_LE) {
             ret = bswap64(ret);
@@ -2350,7 +2350,7 @@ static Int128 do_ld16_mmu(CPUState *cpu, vaddr addr,
     crosspage = mmu_lookup(cpu, addr, oi, ra, MMU_DATA_LOAD, &l);
     if (likely(!crosspage)) {
         if (unlikely(l.page[0].o.flags & TLB_MMIO)) {
-            ret = do_ld16_mmio_beN(cpu, l.page[0].o.full, 0, addr, 16,
+            ret = do_ld16_mmio_beN(cpu, &l.page[0].o, 0, addr, 16,
                                    l.mmu_idx, ra);
             if ((l.memop & MO_BSWAP) == MO_LE) {
                 ret = bswap128(ret);
-- 
2.53.0


