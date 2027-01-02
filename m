Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC585606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:39:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EmRRkEhC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvYy-0007z3-AX; Sat, 02 Jan 2027 04:38:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYm-0007Zp-01
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:00 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYj-0007J8-Tn
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:37:59 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so21709509eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882676; x=1799487476;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o24RRdla4m+dK08J+EHzOG78ziu1VRNHKaDJ30LTWig=;
 b=EmRRkEhCcdw84VSFbFepjap04nnzXjWuKVr5x+0Gp114O6VwR6Er5PSstubnat5txI
 cqYDLjYmCV1stV2wXjxzgVdA07CzLTmjvbSrbakiTXANAGlh2eBstwE4MDzQ5wk9tVnd
 iX8lqe2bmhL7nG4bbhSmDmXVIw0aetHNak7x7GpqkMFFrlzXSz1aQyB1yDFAoCXA6wbL
 Il9x4UydFSI+Ht/InbmJZZDVE+JqTkb1bRTjJ10oP0ZguyyHYdNmxdxlxFI928gyQ4EM
 0Yy1v5YH98CKRqO+O1iLCz53nTXq3uf9hKJm/hmHFm7aBy/RfYurDOvXibWWRGBgB69e
 sa/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882676; x=1799487476;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=o24RRdla4m+dK08J+EHzOG78ziu1VRNHKaDJ30LTWig=;
 b=xxcS9tloAvi6rDzC6LbAzqBi1JyBhhtJsAG74Tzo4KxE+qTpKsYj1+TIqvsFmiCufB
 Bq8ht5IYzp/3rHArPFrrjEE9jjuTIRonP9KS9eAZvNXW4lc6nqFVq7q94d8X/lg4uWVx
 oD3tnaUgaj/7DQO+f+qLOCj25nOANrsC8UXZy0+MyHGgdS0XjtmerMvdsghB9JNSEQma
 msEhnKRgBuW5XUligcqJ2W7pKlgf43YQsqQDnjrBS5zLeqk0yxw4lnW1ds475y69cIAs
 SlX+J6FPs9SEU+rVkCNKppXYZotJzEkAVjVU+42sQPrLoH1ybCZk4SDu/mHXi1ZWZ53Y
 ejFw==
X-Gm-Message-State: AB4q+uGGp3KFzw+0egCq01gAUTiB8BZ9wnEUtacU3e13wputMkAyJHfX
 bTO3rYIa3wqDtQccjhCQNKSe9sytvj6siRd+5o5HFugRx3swK567Ka77wedQU1VL2K1qdhtHEmQ
 ep2C6888=
X-Gm-Gg: AZFdTZcBE4SLWw4HDKidazErgJbfnYg+OkMZM2dOSU6U6V8WniKj7thgKUjECvVoKT5
 uJuSmuBEcT1Crrss6YCuQ6HTDZDJ6NoH44nSxJ34widJWGRvKaEtxSgas4ss3qCNThU5uz8yXyr
 7hKkToOM5AinPUI7UhVDhgwGNZpQ6JNm2u2TTJHRkjnLh5LavvyEolB6gobHSrW7pBkKx1BHiAA
 xuDbUkqTWKc2dRVDuuGqcVCviWP8KDoc/oz6AUnBJkrlQdHnGf6sRvfZWOvZPZ34qy06237wGp7
 tdM0bWIcktxGiXpSkx3HLF3R+Nctc+m2AAUXeFSvTaiGwZf21IZBRoAateOIIbCFPgvomxSF15s
 QjgQkSaigYPj3OyXJVuGNbQhbuemjMFKva1EqLE8Ptlh0lpzAz644Fz6u/LYYy7xqU42Sn9gLz5
 R/Sc4PWbgYRI6U0ZBlWudNlrKgkkfyWg1A8Sl8DhPGIkr3Bok2IvhLFEUW3ApdjRJtol72nyeho
 3axQtstAj/8YatZcwSN8Vsrd122Ck6jVsK5OaAFbxxuErSrbf86pHDAShuOdcJQnUzj28Lq4M/w
 GQ7oBdkrg9bth90dt2h4EN+WsoDYGhgN9y7NNOj/cwdqo+x9T+5paUlQXLokdvY/kEyDF/JGV/s
 9
X-Received: by 2002:a05:7300:6ca8:b0:38a:7c33:acb0 with SMTP id
 5a478bee46e88-38b27895efamr46064683eec.6.1798882676245; 
 Sat, 02 Jan 2027 01:37:56 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:37:55 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 50/88] target/avr: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:21 +1100
Message-ID: <20270102093259.2313570-51-richard.henderson@linaro.com>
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/avr/cpu.h    |  6 +++---
 target/avr/cpu.c    |  2 +-
 target/avr/helper.c | 46 ++++++++++++++++++++++++++++++---------------
 3 files changed, 35 insertions(+), 19 deletions(-)

diff --git a/target/avr/cpu.h b/target/avr/cpu.h
index a98fa6cead..4c143e6f45 100644
--- a/target/avr/cpu.h
+++ b/target/avr/cpu.h
@@ -236,9 +236,9 @@ static inline void cpu_set_sreg(CPUAVRState *env, uint8_t sreg)
     env->sregI = (sreg >> 7) & 0x01;
 }
 
-bool avr_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr);
+bool avr_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr addr,
+                            MMUAccessType access_type, int mmu_idx,
+                            MemOp memop, int size, bool probe, uintptr_t ra);
 
 extern const MemoryRegionOps avr_cpu_reg1;
 extern const MemoryRegionOps avr_cpu_reg2;
diff --git a/target/avr/cpu.c b/target/avr/cpu.c
index 833a16a6ae..5920e8cc6c 100644
--- a/target/avr/cpu.c
+++ b/target/avr/cpu.c
@@ -249,7 +249,7 @@ static const TCGCPUOps avr_tcg_ops = {
     .mmu_index = avr_cpu_mmu_index,
     .cpu_exec_interrupt = avr_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
-    .tlb_fill = avr_cpu_tlb_fill,
+    .tlb_fill_align = avr_cpu_tlb_fill_align,
     .do_interrupt = avr_cpu_do_interrupt,
     /*
      * TODO: code and data wrapping are different, but for the most part
diff --git a/target/avr/helper.c b/target/avr/helper.c
index 49bd2f57c9..f10f184da6 100644
--- a/target/avr/helper.c
+++ b/target/avr/helper.c
@@ -120,20 +120,13 @@ bool avr_cpu_translate_for_debug(CPUState *cs, vaddr addr,
     return true;
 }
 
-bool avr_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr)
+bool avr_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr address,
+                            MMUAccessType access_type, int mmu_idx,
+                            MemOp memop, int size, bool probe, uintptr_t ra)
 {
-    int prot;
-    uint32_t paddr;
-
-    address &= TARGET_PAGE_MASK;
-
     if (mmu_idx == MMU_CODE_IDX) {
         /* Access to code in flash. */
-        paddr = OFFSET_CODE + address;
-        prot = PAGE_READ | PAGE_EXEC;
-        if (paddr >= OFFSET_DATA) {
+        if (address >= OFFSET_DATA) {
             /*
              * This should not be possible via any architectural operations.
              * There is certainly not an exception that we can deliver.
@@ -145,13 +138,36 @@ bool avr_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
             error_report("execution left flash memory");
             abort();
         }
+        *out = (CPUTLBEntryFull){
+            .itree.start = 0,
+            .itree.last = OFFSET_DATA - 1,
+            .ftree.start = 0,
+            .ftree.last = OFFSET_DATA - 1,
+            .phys_addr = OFFSET_CODE,
+            .prot = PAGE_READ | PAGE_EXEC,
+            .lg_page_size = ctz32(OFFSET_DATA),
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+        };
     } else {
+        if (address >= 0x10000) {
+            if (probe) {
+                return false;
+            }
+            error_report("access left data memory");
+            abort();
+        }
         /* Access to memory. */
-        paddr = OFFSET_DATA + address;
-        prot = PAGE_READ | PAGE_WRITE;
+        *out = (CPUTLBEntryFull){
+            .itree.start = 0,
+            .itree.last = 0xffff,
+            .ftree.start = 0,
+            .ftree.last = 0xffff,
+            .phys_addr = OFFSET_DATA,
+            .prot = PAGE_READ | PAGE_WRITE,
+            .lg_page_size = 16,
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+        };
     }
-
-    tlb_set_page(cs, address, paddr, prot, mmu_idx, TARGET_PAGE_SIZE);
     return true;
 }
 
-- 
2.53.0


