Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 655D9606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Y+T0Nd7v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZj-0000Lx-8L; Sat, 02 Jan 2027 04:38:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZ3-0008Ac-55
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:18 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZ1-0001Ni-2W
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:16 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38abd922fc3so14881592eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882693; x=1799487493;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KEvjbA4fXgEp1Fc7fUaxLz5jm38ENOm3OGvmYEJOPH8=;
 b=Y+T0Nd7vjKooHDMbyvvEFahsqa6QAshZVlLKmDohICoX5T3FgmMMGqyCDqQ9Jqdjc+
 3USofz2EFLwohgp7feYRFn1pm4qKmQ7bWwDtyvlddzFrNSyEBv2b1Z2LCoPR3lsD6kzq
 4APFOiTJh96LQzn4vld1s076iYvCAlnjSVB1NB4bGZzon3WaY8lTPJeUMoQAsQgUQ9Rv
 BnuaQpLfLm1qH4RDGC6wgAPgzm1o5GTlJX9Rg5KG+TEWnXPExivg6KORyHbsASjXyTQe
 cRvXb94dcd4U8Gn+SRabVwrMQDm69MyHb/+9AxDj5k/aSeaAUfSkrQ9hy7KCUQ5TxYQb
 5VsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882693; x=1799487493;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=KEvjbA4fXgEp1Fc7fUaxLz5jm38ENOm3OGvmYEJOPH8=;
 b=hRp7r6wI5We2ntYhbbBbP3494zYSIUviibWX8qtqvt+0a6zrdNbYRuHZ0KvdRydMOe
 xLX/RCYHQekPyiG6KgtNBF4z5olFeCnTHttcR9QsAeUBSTm7FBWS5e+q+Z79N2+lJHOq
 hTlVVxwZE/hgA3J86yy2wiv8dXc0Em5tsPAoSSDivG/ng/tX5OGjHzvG8Ph+gCR+5x/D
 KHVfnrGn6C5Yj9GnTCHQ+o6g+1kLO0u5IOa+5Sr8t5HgtcaNjMrZ8iH/y7iUYtHuOgtx
 o5VHfQXsdmqnln+pRD2T7yYXKiILW6wllzQ8BKf8LKFrCPjv/cSnu3k2vKiryf3x89kH
 FFeA==
X-Gm-Message-State: AB4q+uHUCeXoBWXFfd5K/SCkzKq2be2Kg0iow2cbKv1wM4cHsU3KOQEH
 Xs9RDaeTihiM/pKrN8nNOdoua3To9nHSKZbutGevLycKwT9FR4YU1yzDHHGrH7XtVCy4QeUK5rB
 5oP5I2dM=
X-Gm-Gg: AZFdTZeuJAHUWnumwiayYeMVTgTeewxryYj9LWlnPDNkXpSmgEwxgIyd3SXModnaHsL
 BWpCuC9eO39BsU2wM5R41GmElf1X/37/FEXOHKJJw9odzA0A2moTGZRGgVx/nPE3aPOXlPJ/HVq
 nBJeBrrgHEpR1VMlfC62lHjcrnj8CkxoD14JxQbGocQsxS7w15AmSHAfMkaB9DEsx7pF0Otx7hA
 O7Dy9BpNf366h3kakyjjeTOifc2UWlLwO1t26GMTDhOuZ4KJINI8+q2/oT1L7maGj2N6m280zRL
 PhA6Hm8HBhhlbhke7B26EIfhU94w8wzjq6e9oQQncyuQn53n+OZp99biYrUcsQi7fGZJ9eChHuC
 9ozYPEj3YRNzFhqYwpRv3IaKWdKHWPYbthk+vv4XvFS9+jyQNRoVWUJb8Ri9Upv1eTXWo6Cu8rx
 d3bl7zX/KOskQdT1Z91K/S3W2fYQE6xIfrsbDpaNjRmrsEhoLfzQeLmNw0+0txoCs22Rdi+P2Ki
 mufZv4D2XNVKb6WVR1OTUZzfW6HZksXZgnP/1aD+wGU9av1kpcQDEw0FTtFEqvoAmrg+kpjzbPs
 1xZWubacZy4jxEEWdQmPudUVqO144TGQxI06crUwFz5FJ/B4shrYBok=
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id
 5a478bee46e88-38b27845c59mr49295085eec.10.1798882693364; 
 Sat, 02 Jan 2027 01:38:13 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:13 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 58/88] target/openrisc: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:29 +1100
Message-ID: <20270102093259.2313570-59-richard.henderson@linaro.com>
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
 target/or1k/cpu.h |  7 ++++---
 target/or1k/cpu.c |  2 +-
 target/or1k/mmu.c | 50 +++++++++++++++++++++++++++--------------------
 3 files changed, 34 insertions(+), 25 deletions(-)

diff --git a/target/or1k/cpu.h b/target/or1k/cpu.h
index 50a665eec0..580facf1e9 100644
--- a/target/or1k/cpu.h
+++ b/target/or1k/cpu.h
@@ -301,9 +301,10 @@ int print_insn_or1k(bfd_vma addr, disassemble_info *info);
 bool openrisc_cpu_translate_for_debug(CPUState *cpu, vaddr addr,
                                       TranslateForDebugResult *result);
 
-bool openrisc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                           MMUAccessType access_type, int mmu_idx,
-                           bool probe, uintptr_t retaddr);
+bool openrisc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                 vaddr addr, MMUAccessType access_type,
+                                 int mmu_idx, MemOp memop, int size,
+                                 bool probe, uintptr_t ra);
 
 extern const VMStateDescription vmstate_openrisc_cpu;
 
diff --git a/target/or1k/cpu.c b/target/or1k/cpu.c
index d3c52a8b8a..72a3e23831 100644
--- a/target/or1k/cpu.c
+++ b/target/or1k/cpu.c
@@ -263,7 +263,7 @@ static const TCGCPUOps openrisc_tcg_ops = {
     .mmu_index = openrisc_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = openrisc_cpu_tlb_fill,
+    .tlb_fill_align = openrisc_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
     .cpu_exec_interrupt = openrisc_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/or1k/mmu.c b/target/or1k/mmu.c
index a78e8c8ca2..d7887b2633 100644
--- a/target/or1k/mmu.c
+++ b/target/or1k/mmu.c
@@ -104,39 +104,47 @@ static void raise_mmu_exception(OpenRISCCPU *cpu, vaddr address,
     cpu->env.lock_addr = -1;
 }
 
-bool openrisc_cpu_tlb_fill(CPUState *cs, vaddr addr, int size,
-                           MMUAccessType access_type, int mmu_idx,
-                           bool probe, uintptr_t retaddr)
+bool openrisc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                                 vaddr addr, MMUAccessType access_type,
+                                 int mmu_idx, MemOp memop, int size,
+                                 bool probe, uintptr_t retaddr)
 {
     OpenRISCCPU *cpu = OPENRISC_CPU(cs);
-    int excp = EXCP_DPF;
-    int prot;
-    hwaddr phys_addr;
+
+    /* TODO: alignment faults not currently handled. */
+
+    memset(out, 0, sizeof(*out));
+    out->attrs = MEMTXATTRS_UNSPECIFIED;
 
     if (mmu_idx == MMU_NOMMU_IDX) {
         /* The mmu is disabled; lookups never fail.  */
-        get_phys_nommu(&phys_addr, &prot, addr);
-        excp = 0;
+        out->ftree.last = out->itree.last = UINT32_MAX;
+        out->lg_page_size = 32;
+        out->prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
     } else {
         bool super = mmu_idx == MMU_SUPERVISOR_IDX;
         int need = (access_type == MMU_INST_FETCH ? PAGE_EXEC
                     : access_type == MMU_DATA_STORE ? PAGE_WRITE
                     : PAGE_READ);
-        excp = get_phys_mmu(cpu, &phys_addr, &prot, addr, need, super);
-    }
+        int prot, excp;
 
-    if (likely(excp == 0)) {
-        tlb_set_page(cs, addr & TARGET_PAGE_MASK,
-                     phys_addr & TARGET_PAGE_MASK, prot,
-                     mmu_idx, TARGET_PAGE_SIZE);
-        return true;
-    }
-    if (probe) {
-        return false;
-    }
+        out->ftree.start = out->itree.start = addr & TARGET_PAGE_MASK;
+        out->ftree.last = out->itree.last = addr | ~TARGET_PAGE_MASK;
+        out->lg_page_size = TARGET_PAGE_BITS,
 
-    raise_mmu_exception(cpu, addr, excp);
-    cpu_loop_exit_restore(cs, retaddr);
+        excp = get_phys_mmu(cpu, &out->phys_addr, &prot, out->itree.start,
+                            need, super);
+        out->prot = prot;
+
+        if (unlikely(excp)) {
+            if (probe) {
+                return false;
+            }
+            raise_mmu_exception(cpu, addr, excp);
+            cpu_loop_exit_restore(cs, retaddr);
+        }
+    }
+    return true;
 }
 
 bool openrisc_cpu_translate_for_debug(CPUState *cs, vaddr addr,
-- 
2.53.0


