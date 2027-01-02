Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD37606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Uxf57I1D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvaB-00028L-O3; Sat, 02 Jan 2027 04:39:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYy-000845-NM
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:16 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYw-0000m4-Tx
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:12 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38aa42d64daso15700666eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882689; x=1799487489;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZQOC36MMlniqNt4YcNBsH5scPY7lB47XSxpvoPdcXAo=;
 b=Uxf57I1D9GT8GVujLWswxX7cPj70aEx1B5Wf2TtGAUpIKbX4s9Sdpg+x+wSNFCwD2o
 RXTX20UPG3iGpVuET1JqzKLZs4grKihYvDizoLJPfiwlftprxTqU8+uKIDSItkEz8O1s
 jqCzRXCP6e4QmZbn74Ep0Rflb6MfY7+dbKhIZ8YaNfyr1Dn66kTsPwdW3vEUyvdCV9EL
 6rX0a+BevijD6iNLMxhJke0yn9Z4GQh4072lSQUYQvbOQVkhpUPxCXKvAP+QH0ijn3vR
 ueceBaJZyDd0eDC6SM/C+EebRlhUioUixKKGzO0EPShynzWW7s242U+P52iFZ4WRDwEK
 pInA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882689; x=1799487489;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZQOC36MMlniqNt4YcNBsH5scPY7lB47XSxpvoPdcXAo=;
 b=dDmsmqoIITmZirfYiWV0R+ja3aoSVt4H5a/dr2pOmKkx8LNS+X2oIyUG6WfYHw45KA
 CmjvcPPy95xS+KTz/EFH7G84bTUHLRfrR/9+RVolNCE5wMQS4zpwh5V/mKcZ4p7Tp78u
 vb4CSuhgh8g84iXIc11E4p3N8T+qMLyKXYWebWDrFKCWycFRtk2o1QBhkosngsrRgUjY
 AAGkr/VZPWzq9UKO5Q4tYkVCzssy3Em5rAQLWWPCtMR3qqsgXo3nSOGg6a7qWv8Sp67i
 QWSjAojpN72eAiOjT5JeRRAniGEdNyyCoMajr/DZEavxgC1rWXft473FxszSddhl/1XQ
 X9Kw==
X-Gm-Message-State: AB4q+uGV+g6WsKYKyP3kDz40t8599nPpQ/+nb+8q+26oiZT8LQSJ08Z4
 3k15mXjy5J80CpSXjsi/Uu9boolI1lJgLjVcttjDW0ZxvP9s5QnZs0nrFgUCwcl8jDVC31RKKFz
 h/3TvZos=
X-Gm-Gg: AZFdTZcmLU1N42AUpYhyBc8YjGCzfzC0UljC+/H4x2Qv9MDMgxREpQuNW+KqUjgdI+K
 E9ykSEw93VbPRtSBKeS1bVzRzMMxuJnZVnbN/8kBKxTVZpVPOCoIRmksE1tzDx8sQzdgzgpfM2n
 c8mSWoyAC7jIzLkihWIQeZ7KhKVuR0sp9w7j470JcTuVoIM/S4sJrtSPoSDHjSPjW9beZglnqwP
 Nt9+1YzHH/9rahc0050bzSk6wGr/64i7S2RRA2K9bD4drI6QzE8xPEF1KKcUnl6OimAMTdJdGQy
 uKkvmi0scOHZB5MF1t8WRDu34/jhJ6JnfuV8dtyih66/JO0pz9ovD9cyFFk9dRS8c4mLpiZgHtF
 g2yx0WvJIXKsGxgmoBfaA1RBe5AxRhMjMK+F++j1YqCn6zgQRkPvbdoJm0gb4YG+y/U06xZ1VHM
 l5GmSjREIPqsI5ad93A3xMFXXYpdt45fmL4iYKisTVk8WLuXI2KDVjIsF66raL1NmdA2kOvzJC7
 MTmk6+xYnYbXKi5lor6KuWBa0+Fs1AS8NqyUqTiEFL6qNNTowF4ZkFFP422OwYBSRPYJb7RAhyP
 /O3z41sTK4HQepGDbfbh+p8KWML3WXqn4BNaASEzeNF5f+gjEsM6x1s=
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-38b182d1fc9mr48979549eec.6.1798882689185; 
 Sat, 02 Jan 2027 01:38:09 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:08 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 56/88] target/microblaze: Convert to
 TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:27 +1100
Message-ID: <20270102093259.2313570-57-richard.henderson@linaro.com>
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
 target/microblaze/cpu.h    |  7 +++----
 target/microblaze/cpu.c    |  2 +-
 target/microblaze/helper.c | 36 ++++++++++++++++++++++++------------
 3 files changed, 28 insertions(+), 17 deletions(-)

diff --git a/target/microblaze/cpu.h b/target/microblaze/cpu.h
index fc2783693e..f714fd3b13 100644
--- a/target/microblaze/cpu.h
+++ b/target/microblaze/cpu.h
@@ -415,10 +415,9 @@ void mb_translate_code(CPUState *cs, TranslationBlock *tb,
 QEMU_BUILD_BUG_ON(MSR_TB_MASK & IFLAGS_TB_MASK);
 
 #if !defined(CONFIG_USER_ONLY)
-bool mb_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                     MMUAccessType access_type, int mmu_idx,
-                     bool probe, uintptr_t retaddr);
-
+bool mb_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr address,
+                            MMUAccessType access_type, int mmu_idx,
+                           MemOp memop, int size, bool probe, uintptr_t ra);
 void mb_cpu_transaction_failed(CPUState *cs, hwaddr physaddr, vaddr addr,
                                unsigned size, MMUAccessType access_type,
                                int mmu_idx, MemTxAttrs attrs,
diff --git a/target/microblaze/cpu.c b/target/microblaze/cpu.c
index 2a26bd6b33..5e96cc2553 100644
--- a/target/microblaze/cpu.c
+++ b/target/microblaze/cpu.c
@@ -459,7 +459,7 @@ static const TCGCPUOps mb_tcg_ops = {
     .mmu_index = mb_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = mb_cpu_tlb_fill,
+    .tlb_fill_align = mb_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
     .cpu_exec_interrupt = mb_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/microblaze/helper.c b/target/microblaze/helper.c
index 05a90f5ecb..624fb9df61 100644
--- a/target/microblaze/helper.c
+++ b/target/microblaze/helper.c
@@ -85,25 +85,33 @@ static bool mb_cpu_access_is_secure(MicroBlazeCPU *cpu,
     }
 }
 
-bool mb_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                     MMUAccessType access_type, int mmu_idx,
-                     bool probe, uintptr_t retaddr)
+bool mb_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr address,
+                           MMUAccessType access_type, int mmu_idx,
+                           MemOp memop, int size,
+                           bool probe, uintptr_t retaddr)
 {
     MicroBlazeCPU *cpu = MICROBLAZE_CPU(cs);
     CPUMBState *env = &cpu->env;
     MicroBlazeMMULookup lu;
     unsigned int hit;
-    int prot;
-    MemTxAttrs attrs = {};
 
-    attrs.secure = mb_cpu_access_is_secure(cpu, access_type);
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        mb_cpu_do_unaligned_access(cs, address, access_type, mmu_idx, retaddr);
+    }
+
+    memset(out, 0, sizeof(*out));
+    out->attrs.secure = mb_cpu_access_is_secure(cpu, access_type);
 
     if (mmu_idx == MMU_NOMMU_IDX) {
         /* MMU disabled or not available.  */
-        address &= TARGET_PAGE_MASK;
-        prot = PAGE_RWX;
-        tlb_set_page_with_attrs(cs, address, address, attrs, prot, mmu_idx,
-                                TARGET_PAGE_SIZE);
+        out->ftree.start = out->itree.start = 0;
+        out->ftree.last = out->itree.last = -1;
+        out->phys_addr = 0;
+        out->prot = PAGE_RWX;
+        out->lg_page_size = 64;
         return true;
     }
 
@@ -114,8 +122,12 @@ bool mb_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
 
         qemu_log_mask(CPU_LOG_MMU, "MMU map mmu=%d v=%x p=%x prot=%x\n",
                       mmu_idx, vaddr, paddr, lu.prot);
-        tlb_set_page_with_attrs(cs, vaddr, paddr, attrs, lu.prot, mmu_idx,
-                                TARGET_PAGE_SIZE);
+
+        out->ftree.start = out->itree.start = vaddr;
+        out->ftree.last = out->itree.last = vaddr + TARGET_PAGE_SIZE - 1;
+        out->phys_addr = paddr;
+        out->prot = lu.prot;
+        out->lg_page_size = TARGET_PAGE_BITS;
         return true;
     }
 
-- 
2.53.0


