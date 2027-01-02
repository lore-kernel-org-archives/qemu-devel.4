Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC39606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=PimoJxIW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvb8-0004Va-JC; Sat, 02 Jan 2027 04:40:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZL-0008Pm-EB
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:37 -0500
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZI-0003nw-9O
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:35 -0500
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1e1a25c75d3so2843025c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882710; x=1799487510;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=S/LwOflw1aCjmDSQKTNtRuCQ+sDF8AKSDp8neWN78yw=;
 b=PimoJxIWfPgWYKy0HgL4flwoCfUJe9fnRWK4SNjOGfvuVqz+k1MqPL8++iK+XFC8+f
 h5rwVS3XZtogtvhlKELm1bp84nt97L0KWoMIKBLPfMmI7QlDvu/idEYfuuQH8GkJXFA2
 moBeeYmvxvPGfnc8i72/ETCjCI1gtqpt9sDanEoxCpzR0fdZVNcti/wzTC83TFaIDsXI
 G1KaKBNAk2uanIiI0Mb4ciHBm9NQdd0obUXsjrg+U4prlkVsIVDfhrXHEnBF2henfjhb
 gnBG1Hpg7XFOsbyqkG38qM7T8whWMvG4h8GiBSYTbGR+G0TZYNZvJcy8U0fHs5o4Q+Wo
 GeOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882710; x=1799487510;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=S/LwOflw1aCjmDSQKTNtRuCQ+sDF8AKSDp8neWN78yw=;
 b=sqUA0dMYfjmaG2BzY/hzl4oAiwAyxQ2bSeAyEBV38xoN9LMeYfsVAI/aARPmOEN5BB
 b4Uq66qIXgvZ+0ZIeCs4aMl7j7Xpo1s+KPuc7ofBy8TN7eoWFkEyY5GeH03GYOaqqHRH
 9YAbLT6XM9bMyY5o5JzGXdeKKITzzOZU8ezmrVs3+nCLdrbjHEKM9QKkMowx2oWGRJn2
 Xm6W2oMx7V8HjTDXaWvfmIVCI2He/rv9miL7Lj9XbfBI/hmNZgsPWLiArBpV8+2u0NA6
 xDeQTdC6yKQBdBtnVAh4cbLd+WP4Gb+lSi3Rap9fvlnpDkA/pbrKsaPP9TEowVRhrqeC
 XKlA==
X-Gm-Message-State: AB4q+uGjgKS55w8AcAmLBUs2WIB4yGD6zO6Zxe5MRVN7jB1dX/lLNGI+
 QASSLogNVy/A++jpIIqxfDafNz6o9GMQAiJt/htbhB59QLbZ63AdvbSXAGJuG1qZXuA05MeH6FR
 outMgEDs=
X-Gm-Gg: AZFdTZf9a4CtV/zUu1npoUJ+eAyxxvp8FDwiO3a1Pxlt19t04XtgXh5yMjPX3XUcpmO
 6ziHRge4vVSNBO/716mNTVRVqJMQ/OObA34uqWzWTwTw0coldS8XiJAxY3AXIUGTWdJPvChCN0Z
 plFaRxYirx1ezIrXGf+/Ki5zYb3el+/7UO0bSCB2PJG0Z+3c/ln8Sw/S5G8PuCjKnWAzuwlz22p
 O6NOR4bSwSmzdIeIh0are6/kruQvEJi8y+MxQ6bhWi0ul0tmwdk+20ewr0p3esLNJ0lsJ+B4vwm
 VENDYRyJF0p2ij+Ha6xqLQtz22NnwX5Sru3oj/xCmMHuP3IA1xEJTfm7Y+ErNAewazI+Kpj6Hxw
 QXuNYTj2edcWU+n/Ue/8RpFox9QR2gOXgOO3oNzqx5r+D9TwcdHKIHoi3DZznsmtEezl38M7nzQ
 cEGHvKaEBXfyvidpPJ+TZII/46ht6M117DBrVdWijdkVZUHzvJ6OAVewUcrKGjJ5NZDSxS2HTUC
 7RwSBA6J/Nt/AOzWUxotWN0rVLq+K2SiQKv7nOWdGjIoOgZiW2cJnWgyAugZuenmSGN9P15RGAw
 cmPosaGHl/cPw9gprJvQgrkjjwJSQiS5pGOyChL0vC4HcOqUOVE6czA=
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id
 5a478bee46e88-38b18231d6bmr48950315eec.6.1798882710395; 
 Sat, 02 Jan 2027 01:38:30 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:30 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 66/88] target/tricore: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:37 +1100
Message-ID: <20270102093259.2313570-67-richard.henderson@linaro.com>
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/tricore/cpu.h    |  7 ++++---
 target/tricore/cpu.c    |  2 +-
 target/tricore/helper.c | 23 +++++++++++++++--------
 3 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/target/tricore/cpu.h b/target/tricore/cpu.h
index 17e3d1fe80..bf9730c5df 100644
--- a/target/tricore/cpu.h
+++ b/target/tricore/cpu.h
@@ -261,8 +261,9 @@ void tricore_translate_code(CPUState *cs, TranslationBlock *tb,
 #define CPU_RESOLVING_TYPE TYPE_TRICORE_CPU
 
 /* helpers.c */
-bool tricore_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                          MMUAccessType access_type, int mmu_idx,
-                          bool probe, uintptr_t retaddr);
+bool tricore_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                vaddr addr, MMUAccessType access_type,
+                                int mmu_idx, MemOp memop, int size,
+                                bool probe, uintptr_t retaddr);
 
 #endif /* TRICORE_CPU_H */
diff --git a/target/tricore/cpu.c b/target/tricore/cpu.c
index f3eb09f968..1d2466bcf7 100644
--- a/target/tricore/cpu.c
+++ b/target/tricore/cpu.c
@@ -220,7 +220,7 @@ static const TCGCPUOps tricore_tcg_ops = {
     .synchronize_from_tb = tricore_cpu_synchronize_from_tb,
     .restore_state_to_opc = tricore_restore_state_to_opc,
     .mmu_index = tricore_cpu_mmu_index,
-    .tlb_fill = tricore_cpu_tlb_fill,
+    .tlb_fill_align = tricore_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
     .cpu_exec_interrupt = tricore_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/tricore/helper.c b/target/tricore/helper.c
index a9537ce201..cc45debd5e 100644
--- a/target/tricore/helper.c
+++ b/target/tricore/helper.c
@@ -39,15 +39,22 @@ bool tricore_cpu_translate_for_debug(CPUState *cs, vaddr addr,
     return true;
 }
 
-bool tricore_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                          MMUAccessType rw, int mmu_idx,
-                          bool probe, uintptr_t retaddr)
+bool tricore_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                vaddr address, MMUAccessType access_type,
+                                int mmu_idx, MemOp memop, int size,
+                                bool probe, uintptr_t retaddr)
 {
-    /* Install the identity map */
-    tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                 address & TARGET_PAGE_MASK,
-                 PAGE_READ | PAGE_WRITE | PAGE_EXEC,
-                 mmu_idx, TARGET_PAGE_SIZE);
+    /* Return the identity map */
+    *out = (CPUTLBEntryFull){
+        .itree.start = 0,
+        .itree.last = UINT32_MAX,
+        .ftree.start = 0,
+        .ftree.last = UINT32_MAX,
+        .phys_addr = 0,
+        .prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC,
+        .lg_page_size = 32,
+        .attrs = MEMTXATTRS_UNSPECIFIED,
+    };
     return true;
 }
 
-- 
2.53.0


