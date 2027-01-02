Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E65606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iqDWNjLY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUe-0002cY-1E; Sat, 02 Jan 2027 04:33:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUb-0002ZR-PW
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:41 -0500
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUa-0003lZ-1j
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:41 -0500
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1d6231bbce7so1186613c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882418; x=1799487218;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EwMGWnDSmAwBXIixo/YgFezHKU25cU3ZYXKtCsHKrPs=;
 b=iqDWNjLYBg56SzE/Vpv7HpqmW7l2YtICLsF/gOTVRM2YfM+Li4odnOe5hTlugPLWs4
 xfx4sv0dU3Alr9Q7AFVJhMAeIHQppQ6W2nEFwb6trxRNPQC68rTgLYm6aczsPnJ50M2K
 cVzrqMCRtV8i9EIQ/FpMdSuyQsYo3EEssyKEs/YfA7A1nyQ9wozi3gWrwO3rUWvOtC7m
 xONEnaeOvbFSfKgYqaQtQoam9g4S/D7tSkyfbkYaOI+0Cv0UyWrKS2ODz6cL+DJJf250
 tC6EoCILp4NoD83lDQ7tTEqpJw7ZtxLOOT8oYfxQCovhRkmzzYcUqEuMNIoeIszfJ/Uf
 lYTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882418; x=1799487218;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=EwMGWnDSmAwBXIixo/YgFezHKU25cU3ZYXKtCsHKrPs=;
 b=LkmzPJ3gxOYYyoGY26/zZfaoNgHqCFN2VED7p2NeuHSF3NQiEc5ypvchEWV+XFbDXp
 +7F4WsASFO3W3UoY1crS20upWoZrUmmMzOcF9S1zBsSi1ojF1YmdFBMSOzkcJm+2I3Pd
 NS87cfNOXk1Blsg1bpM0c4KQXW0PyDaV581XC+SeXsWmHWIAIMhtXvGKpX/bsAXlKQJm
 jYhRkS51cK5+C+ZDH+LMhDXAU+rf1+ki7j/8P7X9uqvhfVtWDUv+KzLbZ+1660+7P83K
 s2Xg+EyvBR6GQOmobR1eWkpOAgVu+fEF29Ra3MlJnbUXRSvTRgACCIEogpalK9dHdUrO
 MIDg==
X-Gm-Message-State: AB4q+uG4m7vHadfEp4M/1Hjeg8MVk6sO4FzN9MuT5zWIxDre9YWNV8lV
 tokmX4b5CPcFzofUcDWpv9+8ywMZVyjTcccXreoqzpAPkALflpFGwef7Y9FYLSPt0DbMkPMfoxy
 KiEi/z/s=
X-Gm-Gg: AZFdTZcHdFiujP621CrNITl/yXG8MryebXfv9O3ZJz/iyqQUV0iupdwHP+qFCu5xQte
 HOofYG8IqsiSY4P7rEd7ZKj9N899eUFPL+HpNy05hIlzvyZuuP6s24sMTSfZ31f/OuspovsQzct
 rbxXAm4nTT29+qYEpOBa6nJTtfvq0n5pu0nEtBDG5OfxidC1AVC4w93d0AJEUN92eBrs4qCSGA5
 NEuo92dSKT2Fv5AHpfKcVY/Cy7zj8yF/IqYe082r4U+KLUIIN9H+oDYwUk6dyfCHQdu96TIpIu3
 RaeJlZOxH90JGl57mUrviT5JHm2SKGgqu+Sf6pzIQq7x8daaXE0H5aZ9Q5nfnlp+3Qw4KB1X21/
 XbP8FrUcGqyY7ITfo7UO/Ca30zmUrzu3xxU/l86ElNFbvlOSl5sr4Kw08uyes0hC2yyR3LVcyO0
 hkBrpc1stmCods+okkQz/810B8CZ7vGFYn0a74oEJ/ebztgLlPI4v7TN/180PoLV8bW8RVAdr1V
 zdjlBhP/9uwOw9PIpx5I2RmH6SdSoaf0I1zUmxqm2uQkGd7TTupzKLM/7Zn6bcZKNcek/Rhcf37
 PxOE93QB9CVcyX2JncqPNJz4bmjhJkYJynhP1FDCCCihn8NCuF3qYx/y
X-Received: by 2002:a05:701b:4586:20b0:1b2:6cba:7f48 with SMTP id
 a92af1059eb24-1c9b94df411mr32659555c88.31.1798882418253; 
 Sat, 02 Jan 2027 01:33:38 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:37 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 15/88] accel/tcg: Adjust io_prepare api
Date: Sat,  2 Jan 2027 20:31:46 +1100
Message-ID: <20270102093259.2313570-16-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122d;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x122d.google.com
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

Pass TLBLookupOutput instead of CPUTLBEntryFull.
Return MemoryRegion instead of MemoryRegionSection.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 31 +++++++++----------------------
 1 file changed, 9 insertions(+), 22 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index a0290ef5b6..2f8c650a69 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1352,22 +1352,17 @@ static void tlb_lookup_nofail(CPUState *cpu, TLBLookupOutput *o,
     tcg_debug_assert(ok);
 }
 
-static MemoryRegionSection *
-io_prepare(hwaddr *out_offset, CPUState *cpu, CPUTLBEntryFull *full,
-           vaddr addr, uintptr_t retaddr)
+static MemoryRegion *io_prepare(hwaddr *out_offset, CPUState *cpu,
+                                TLBLookupOutput *o, vaddr addr,
+                                uintptr_t retaddr)
 {
-    MemoryRegionSection *section;
-    hwaddr mr_offset;
-
-    section = full->section;
-    mr_offset = full->xlat_offset + addr;
     cpu->mem_io_pc = retaddr;
     if (!cpu->neg.can_do_io) {
         cpu_io_recompile(cpu, retaddr);
     }
 
-    *out_offset = mr_offset;
-    return section;
+    *out_offset = o->full->xlat_offset + addr;
+    return o->full->section->mr;
 }
 
 static void io_failed(CPUState *cpu, CPUTLBEntryFull *full, vaddr addr,
@@ -1936,14 +1931,12 @@ static uint64_t do_ld_mmio_beN(CPUState *cpu, TLBLookupOutput *o,
                                uint64_t ret_be, vaddr addr, int size,
                                int mmu_idx, MMUAccessType type, uintptr_t ra)
 {
-    MemoryRegionSection *section;
     MemoryRegion *mr;
     hwaddr mr_offset;
 
     tcg_debug_assert(size > 0 && size <= 8);
 
-    section = io_prepare(&mr_offset, cpu, o->full, addr, ra);
-    mr = section->mr;
+    mr = io_prepare(&mr_offset, cpu, o, addr, ra);
 
     BQL_LOCK_GUARD();
     return int_ld_mmio_beN(cpu, o->full, ret_be, addr, size, mmu_idx,
@@ -1954,15 +1947,13 @@ static Int128 do_ld16_mmio_beN(CPUState *cpu, TLBLookupOutput *o,
                                uint64_t ret_be, vaddr addr, int size,
                                int mmu_idx, uintptr_t ra)
 {
-    MemoryRegionSection *section;
     MemoryRegion *mr;
     hwaddr mr_offset;
     uint64_t a, b;
 
     tcg_debug_assert(size > 8 && size <= 16);
 
-    section = io_prepare(&mr_offset, cpu, o->full, addr, ra);
-    mr = section->mr;
+    mr = io_prepare(&mr_offset, cpu, o, addr, ra);
 
     BQL_LOCK_GUARD();
     a = int_ld_mmio_beN(cpu, o->full, ret_be, addr, size - 8, mmu_idx,
@@ -2455,14 +2446,12 @@ static uint64_t do_st_mmio_leN(CPUState *cpu, TLBLookupOutput *o,
                                uint64_t val_le, vaddr addr, int size,
                                int mmu_idx, uintptr_t ra)
 {
-    MemoryRegionSection *section;
     hwaddr mr_offset;
     MemoryRegion *mr;
 
     tcg_debug_assert(size > 0 && size <= 8);
 
-    section = io_prepare(&mr_offset, cpu, o->full, addr, ra);
-    mr = section->mr;
+    mr = io_prepare(&mr_offset, cpu, o, addr, ra);
 
     BQL_LOCK_GUARD();
     return int_st_mmio_leN(cpu, o->full, val_le, addr, size, mmu_idx,
@@ -2473,14 +2462,12 @@ static uint64_t do_st16_mmio_leN(CPUState *cpu, TLBLookupOutput *o,
                                  Int128 val_le, vaddr addr, int size,
                                  int mmu_idx, uintptr_t ra)
 {
-    MemoryRegionSection *section;
     MemoryRegion *mr;
     hwaddr mr_offset;
 
     tcg_debug_assert(size > 8 && size <= 16);
 
-    section = io_prepare(&mr_offset, cpu, o->full, addr, ra);
-    mr = section->mr;
+    mr = io_prepare(&mr_offset, cpu, o, addr, ra);
 
     BQL_LOCK_GUARD();
     int_st_mmio_leN(cpu, o->full, int128_getlo(val_le), addr, 8,
-- 
2.53.0


