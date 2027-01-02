Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF52606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cVfqLQC9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZk-0000bE-Mf; Sat, 02 Jan 2027 04:39:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYt-0007vg-VK
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:08 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYs-0008VH-8Y
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:07 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-386bd881d39so701241eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882685; x=1799487485;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YTWHjxKHmp8a4udPvl2Dpndg3KmypTmmQjxrHkc8/KI=;
 b=cVfqLQC9eSFzDuzHj6I4WB3y7U1OjOBtwVc6oIdvROm1Bq3R5zoCa2FxxoXybTTXK6
 AlBSMkYdwqEhNgNmzZ+ee/+lYqAFO/3Yt7pJEZJSwFdqlNlhQTBVrcKxAc+8OmNz1nwS
 Asn6LGRVNsbyJqz/8vYplOcsSiK1LupxWew+juQzLb47KdiEcUTyIp4ZiEM1OzDYPWor
 JwKrWSHYNAJS0lHfEELq8d0ICgjIoLMNmduPMKBHRyBI9IG540XMiV6n1f1p7SkTbv5L
 VAMuOQrBWipqMMytOtJVDvC0vzE4Lm4LrkCyNO5kQITaJWHSy4k85nkO8YadkVQJokl9
 fiuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882685; x=1799487485;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YTWHjxKHmp8a4udPvl2Dpndg3KmypTmmQjxrHkc8/KI=;
 b=0iDtNnUZkwQ+CItsxy0HP+HTERBrmHoNUFRwKxu6XvgEAHucTxkFnp+9dDtb/ZM5ED
 OSW6zQ+84gCy3xMJBOTcHGnLap3KvHsIg9uEuPzxa/SUIT1saASblqnPeYdjgV6DGnpd
 BGn7oI9ziiNWRLixLn/BLu/d8iGuA9BMYliyWCxjjqR8PRpgSNpWMeiCeDeJsZD+9DKq
 h6IzXFc98RBEELVdykST3ALFT3VVggMLYTrm15gRQYFEwxcLdYDli+Zis+BXIjSadhXZ
 QcW3d1pPGOUUSNC9YeDzX9LMitcwyf71FpkTP35BITtIgpchJ8cON3yjD8fGtT4R48C1
 pgpg==
X-Gm-Message-State: AB4q+uHGRQtFDteL6+02ZDzDVd/g8WIBtnKwYxZ7fe25BenEo08R82Xh
 KspFm1B+nWbOtHcZhP8Jjsdg2opGqO10wYggKbygz1dWY5ntzj5jpgE232P8zh8wZZvJYEjmBil
 1ILHLNNw=
X-Gm-Gg: AZFdTZcVlHTLlpTfenHk4CqaznQoOH7y0PBSOdmbjy2/Dry1p7DxeqMhwAH8JU6O8Q+
 5E9KvMKuqeVsfX+xetNQZx0LlRqxXdI+2XKFevvGuDqu/9t5zK5/hD72iCIWERqtCvON5+6NXGO
 ANB0VB/iHp2HursxREs8ksMNU7x7mss0HRZvhRMyxT52Qgxk8FSJAdYeUotMVxj+dVOqz1GzfDy
 0x/JxjCPV0XmoPB23f0Yp2A1TffNHiIGim1ydZoatpHZIqfVRhlfBONod6BrqGT1jGQlOI8mDLM
 +5utuBv/LfpTgokwcgxybkjjyxCLMoBkcFOmjewavH9Qxhj2r/M4LfoNrtogCVXVbzZDkS1N/lu
 3fA33HI/Oh1H+B+Jh8RDI5QcL5gXrRU0zThm+jG1iNwjJjYfl2SivyBrIS4wHP10OzZU5BGR9vw
 GGi+Brsqx6hIB2iSYLN/AvlUNxpwDzIM749ZDcb2vcJaRDIaQnIHnioYK/OvS/j2sWL0rkT9I6z
 /tdcx07qAkgj5ZxALl/nYm6mTibYYQjWTkAlNxbAf899UIqQk90ismXqCEd2MICiOo5fp1xPFJx
 5BOezsgo9KoY25X7uDUpFjQDAMquvgT9Gzk/pu0GDt92aqoSI8CcdrimwFeugEcNmVHe80NMB1Q
 c
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id
 5a478bee46e88-38b278d04fbmr51650107eec.22.1798882684726; 
 Sat, 02 Jan 2027 01:38:04 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:04 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 54/88] target/m68k: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:25 +1100
Message-ID: <20270102093259.2313570-55-richard.henderson@linaro.com>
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/m68k/cpu.h    |  6 +++---
 target/m68k/cpu.c    |  2 +-
 target/m68k/helper.c | 38 ++++++++++++++++++++++++++++----------
 3 files changed, 32 insertions(+), 14 deletions(-)

diff --git a/target/m68k/cpu.h b/target/m68k/cpu.h
index 5adca8ed49..781006f5a5 100644
--- a/target/m68k/cpu.h
+++ b/target/m68k/cpu.h
@@ -588,10 +588,10 @@ enum {
 #define MMU_KERNEL_IDX 0
 #define MMU_USER_IDX 1
 
-bool m68k_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr);
 #ifndef CONFIG_USER_ONLY
+bool m68k_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr addr,
+                             MMUAccessType access_type, int mmu_idx,
+                             MemOp memop, int size, bool probe, uintptr_t ra);
 void m68k_cpu_transaction_failed(CPUState *cs, hwaddr physaddr, vaddr addr,
                                  unsigned size, MMUAccessType access_type,
                                  int mmu_idx, MemTxAttrs attrs,
diff --git a/target/m68k/cpu.c b/target/m68k/cpu.c
index 13f616d369..fa42284f42 100644
--- a/target/m68k/cpu.c
+++ b/target/m68k/cpu.c
@@ -707,7 +707,7 @@ static const TCGCPUOps m68k_tcg_ops = {
     .mmu_index = m68k_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = m68k_cpu_tlb_fill,
+    .tlb_fill_align = m68k_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
     .cpu_exec_interrupt = m68k_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/m68k/helper.c b/target/m68k/helper.c
index c30854a674..2d6954b201 100644
--- a/target/m68k/helper.c
+++ b/target/m68k/helper.c
@@ -962,9 +962,10 @@ void m68k_set_irq_level(M68kCPU *cpu, int level, uint8_t vector)
     }
 }
 
-bool m68k_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType qemu_access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr)
+bool m68k_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                             vaddr address, MMUAccessType qemu_access_type,
+                             int mmu_idx, MemOp memop, int size,
+                             bool probe, uintptr_t retaddr)
 {
     CPUM68KState *env = cpu_env(cs);
     hwaddr physical;
@@ -974,11 +975,17 @@ bool m68k_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     target_ulong page_size;
 
     if ((env->mmu.tcr & M68K_TCR_ENABLED) == 0) {
-        /* MMU disabled */
-        tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                     address & TARGET_PAGE_MASK,
-                     PAGE_READ | PAGE_WRITE | PAGE_EXEC,
-                     mmu_idx, TARGET_PAGE_SIZE);
+        /* MMU disabled -- set identity map */
+        *out = (CPUTLBEntryFull){
+            .itree.start = 0,
+            .itree.last = UINT32_MAX,
+            .ftree.start = 0,
+            .ftree.last = UINT32_MAX,
+            .phys_addr = 0,
+            .prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC,
+            .lg_page_size = 32,
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+        };
         return true;
     }
 
@@ -997,8 +1004,19 @@ bool m68k_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     ret = get_physical_address(env, &physical, &prot,
                                address, access_type, &page_size);
     if (likely(ret == 0)) {
-        tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                     physical & TARGET_PAGE_MASK, prot, mmu_idx, page_size);
+        vaddr start = address & ~(page_size - 1);
+        vaddr last = address | (page_size - 1);
+
+        *out = (CPUTLBEntryFull){
+            .itree.start = start,
+            .itree.last = last,
+            .ftree.start = start,
+            .ftree.last = last,
+            .phys_addr = physical & ~(page_size - 1),
+            .prot = prot,
+            .lg_page_size = ctz32(page_size),
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+        };
         return true;
     }
 
-- 
2.53.0


