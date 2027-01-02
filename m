Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0520F606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ShPngREc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZL-0008CH-W3; Sat, 02 Jan 2027 04:38:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYs-0007pr-Cq
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:08 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYq-0008B6-I1
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:06 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so17295400eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882683; x=1799487483;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TP0swIdfe9BMcsJgB0eGQpUqwWCP+VgRTIo68pp5lqU=;
 b=ShPngREcgn5BgcHSl+nimkPydOkgrgwIC+Ex/e0YqBJlP4ZIzaYeen1UpiqmjapEmu
 DCC5r1jkVLGSMNhNY2yJw1Y0JUZ55eLpWTy/ot5pS3axRrq/XaT8i/F6BVRXYrkVamsD
 hv82beEKdgtI8WBZUt7dFBAgbD0sIRJwgKJdrwDrBvQsNveEnEi2Beq0Pn0+R+bW4etR
 oseX9gPftQC88opIEl4MP9cZ4c1f/MpiWPmI3TmrEW4IQ4z4h42KmoG0uKoIcLMSevhu
 ICpZq/VDyJB42/Dd9Ca8wfT0qtDmbHzOGKo5SAkm/jvM4yW2wflvNfCNTabPPuCrZc9i
 pHwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882683; x=1799487483;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TP0swIdfe9BMcsJgB0eGQpUqwWCP+VgRTIo68pp5lqU=;
 b=VUKZitukiebOIwNW8LqMDqIAd9vpNhmslNX1xEGUFmNTqDob9OtcTfEuH+Zx0DFX59
 5UjA3qNw2jUaNeXASZC5adSUqvNF0T2ZBbU+FTwivUz7asVB18rMZrBlmKCtmxM/YcjD
 5HJBR/QiHxO2qInAVzHC01jC5N3QefOW4jaknUotiRSMqNaK8YeP8FSrJZO5P6IU9sgn
 iMVA6Z29yYg9MYJqdRft/MOhbaluhFXt+Mr7VIdD8vTh+kH9jWMtbfvORQJNh9BLiL3U
 DJ9JZ6mXyw4I2RLTJcCLKfjUXbrMWSFvQW4Xd3BevM7LG4K4hBiYiug+6dPRlKx5hKDH
 FPtg==
X-Gm-Message-State: AB4q+uG3sOpBWwQlNWj0HJhRIUS8CyAsctHIGfUztg1oZb6gheCcwfbx
 Z/l4LGcM75wV18+vqj2naZ/i4dOY4Ujwe/KzXoK9YGD7ui9tmpsw5kMUDKkVGI5mVD+FJZlzu3O
 t8FNcRa8=
X-Gm-Gg: AZFdTZcxrD7dzccZ3I+Xsz1R3/WulI1kI5u3YpdfTDDwTCJ8Cb5rOYGB4ADOBb5vdCs
 iQ5xEwCoV91EtgwSZlyF+QER+1IFFgZBDPR/3Y6eewqg7sIFbfTePpS73X6t/EiGWAXHcI6UgZj
 5EcWB3qv3bXSuIHNe9MQLN21mCP8lahns6KBDWyjdsI1RugrwtPtAmaE/qDFBlIKhRhWJFyTWnM
 FJxk0Rcc0EC0ZptzRX+1VueZ5cLO3kxuoxSqmpJDSvYH0OOWB1i2MQnVLTTUJSZDk25WzSTCTDf
 PhO6uycWLOi8jHI11zTHvEhrylOUWurZ78k+dFgFUDUtfaEiipa6c3TeeycgBbETljhIKfvPJI6
 2vfRd+atuo2bHRLMoTNYFE69fyszcuXWAgnltxlfo1HzsEnI1ht2Y0fHDz8GKe8bRRbmZCACEkK
 TCqN700b068tKI8F0FK+qvftafHUvwR7xt1j1dWW57ffif0fta5eMnpD8rDWNs84cE3D/B5o45b
 Rp/QhIPsEV56sgRZjzV9kIbdr/7HUoabT7WO86ThRIinxBgFOMTeIxU0LV6QFQ6tjVkcrRVwTcQ
 iswaK0C0mWZ6SODXaX4vPkHENGEKE+0r98I42WZbdenDP47PddbgmbBsXNRCErG/T89utBmMzQf
 /
X-Received: by 2002:a05:7300:434b:b0:389:f0ff:7dab with SMTP id
 5a478bee46e88-38b181e9f53mr51247640eec.1.1798882682670; 
 Sat, 02 Jan 2027 01:38:02 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:02 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 53/88] target/loongarch: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:24 +1100
Message-ID: <20270102093259.2313570-54-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1329.google.com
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
 target/loongarch/tcg/tcg_loongarch.h |  7 ++++---
 target/loongarch/tcg/tcg_cpu.c       |  2 +-
 target/loongarch/tcg/tlb_helper.c    | 20 ++++++++++++++------
 3 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/target/loongarch/tcg/tcg_loongarch.h b/target/loongarch/tcg/tcg_loongarch.h
index 969131d5f1..92ae4e12af 100644
--- a/target/loongarch/tcg/tcg_loongarch.h
+++ b/target/loongarch/tcg/tcg_loongarch.h
@@ -12,9 +12,10 @@
 extern const TCGCPUOps loongarch_tcg_ops;
 void loongarch_csr_translate_init(void);
 
-bool loongarch_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                            MMUAccessType access_type, int mmu_idx,
-                            bool probe, uintptr_t retaddr);
+bool loongarch_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                  vaddr addr, MMUAccessType access_type,
+                                  int mmu_idx, MemOp memop, int size,
+                                  bool probe, uintptr_t ra);
 G_NORETURN void loongarch_cpu_do_unaligned_access(CPUState *cs, vaddr vaddr,
                                                   MMUAccessType access_type,
                                                   int mmu_idx,
diff --git a/target/loongarch/tcg/tcg_cpu.c b/target/loongarch/tcg/tcg_cpu.c
index 0be820131c..0bc4d6a966 100644
--- a/target/loongarch/tcg/tcg_cpu.c
+++ b/target/loongarch/tcg/tcg_cpu.c
@@ -269,7 +269,7 @@ const TCGCPUOps loongarch_tcg_ops = {
     .mmu_index = loongarch_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = loongarch_cpu_tlb_fill,
+    .tlb_fill_align = loongarch_cpu_tlb_fill_align,
     .pointer_wrap = loongarch_pointer_wrap,
     .cpu_exec_interrupt = loongarch_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/loongarch/tcg/tlb_helper.c b/target/loongarch/tcg/tlb_helper.c
index de9c22f32c..f7fe0e2eee 100644
--- a/target/loongarch/tcg/tlb_helper.c
+++ b/target/loongarch/tcg/tlb_helper.c
@@ -627,9 +627,10 @@ static void ptw_update_tlb(CPULoongArchState *env, MMUContext *context)
     update_tlb_index(env, context, index);
 }
 
-bool loongarch_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                            MMUAccessType access_type, int mmu_idx,
-                            bool probe, uintptr_t retaddr)
+bool loongarch_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                  vaddr address, MMUAccessType access_type,
+                                  int mmu_idx, MemOp memop, int size,
+                                  bool probe, uintptr_t retaddr)
 {
     CPULoongArchState *env = cpu_env(cs);
     hwaddr physical;
@@ -685,12 +686,19 @@ bool loongarch_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
             prot &= ~PAGE_WRITE;
         }
 
-        tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                     physical & TARGET_PAGE_MASK, prot,
-                     mmu_idx, TARGET_PAGE_SIZE);
         qemu_log_mask(CPU_LOG_MMU,
                       "%s address=%" VADDR_PRIx " physical " HWADDR_FMT_plx
                       " prot %d\n", __func__, address, physical, prot);
+
+        /* TODO: fill in the result properly for huge pages. */
+        *out = (CPUTLBEntryFull){
+            .itree.start = address,
+            .itree.last = address,
+            .phys_addr = physical,
+            .prot = prot,
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+            .lg_page_size = TARGET_PAGE_BITS,
+        };
         return true;
     } else {
         qemu_log_mask(CPU_LOG_MMU,
-- 
2.53.0


