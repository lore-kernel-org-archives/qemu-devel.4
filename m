Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036A6606A685
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HwMBPvjY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvag-00030t-Tl; Sat, 02 Jan 2027 04:39:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZ7-0008BM-3P
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:28 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZ5-0001yv-Ao
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:20 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38abd922fc3so14881633eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882698; x=1799487498;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q8Q0GIvVh6Dwv8B7o8E6PW53Tf4nAUVT8dnMC7yDnxY=;
 b=HwMBPvjYXcBAEwH8FcpRK09PzSrIQ8vDHkRMp6EJC5xI0bNrosOKzieSokw3hpbF3S
 7LQVf1lpTxOsScn8c1z+VzGE8Vg3BrD/MV+8LJkort+nvwgC15un+mlF8FnyAVHNHFPx
 HoPWUi7GrbNF4fAMwxr0uceXN6jYWs2S5ww3GL3mGNsg1WgLEnYQxA3IZsdIg3SazOPc
 wJryfw/PMirw9WrVnEaEC4M7PHbpBTuCdSbOFxeKB3kC/XnleSqeEJRdefbVjPUv5Xba
 f0E4aAbhpiL/eDgbV+7rh/rwg3PdiYU44v2R+r+gAnucvn5cg3aKLw8GgdyogCxW7VYG
 /6Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882698; x=1799487498;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=q8Q0GIvVh6Dwv8B7o8E6PW53Tf4nAUVT8dnMC7yDnxY=;
 b=lB6XELW2pDtFh9yB2mVgDwAiNnXWokJQ0HQ9RyoGnSE0AoyIbvqzBjhSJN40lH3Qif
 PIRgXJUDFpXQPAsLdaYtUj61rtWcrcEB5SZzjE7JjQf/VGTUG4dX5IvvuWA0+iRwaI8R
 aTbDWFJVKSu7O6ERkBEX7No0tjaxgAtmMTNtSneKuxQlJtFeBFarztDRK0X//vQpyA1D
 I6FzXMpkQKQ71rZBWfyLAhXNL1DeOjLhGbT2JK+2ngE5vOm0w3O4FzMVVhrU+GL3xc3C
 XNTHLHgICGQFDVJuXBvIuLrcHz/ETY8636ZRSmrEDQy+Z7eFLpEEbOT2NHzTe/dW6Ude
 RWxA==
X-Gm-Message-State: AB4q+uG4kvuF3Z/j0GTOE9rclD10OdEuu9FQMJrvzkTZ83f7thq0s2/a
 620sYRpY7R4nu1/fgAZtHyTJR8+cNRzFSTqYrABV0+EkWa+YLj5SaPw3Ig83ke4X47/YbFvqlqL
 6/41t5W8=
X-Gm-Gg: AZFdTZdlHvPf114mlzGAefmSzynypSV8ia72IVFm1US2KvmEplOnFktBnBD/Ju3pkEs
 QHAdTjav3t4E5CG45Ej/cXPPse52syVJaghCusAMYqzQjTkijT4H2iGs6WbM3Lzq5FDB2MUiC5v
 KtocBNh6AdIJ9BFyr3ihxHYrV+tt3si86aSdkxJCggnMS0eGIuBSbUmXbsvtTEszukWvG9rBIIt
 bDTEBYRNttJpCaEscp7/qFkxCs0+rQ48RlkvPlHS20ezVS9fqacgYAV/NZH4ifljzyECkYgpvWS
 4iR0jaDMIw77Sa2sZQHReGlwYy17bgjTOLSflyI43A24JhQk8GexcSw/hCiVINYNwIIpc6yPg28
 rr8snovU4UHODyRiNe82hMb/CpNAWay/2ajJDcWWLTTqUhG13geQSKa4/Y8RVd2CLtZbatUekSV
 /roblOevBO0JXjYaesZMQwqLAeH5nfx2BQRvQTVPzD4aD8CQEFxAT5g/M1MHgQD8G9tBNEhHaLd
 yHI1Eptcb3Lre2VSEXk3YPouA8Ih8k735zIO4CNQU0T35eCogIrzRYEwISsIYdy5QLOSK1TVRxs
 uo+nLkNvQHhZ9MmQPHUeA7wqXIAczUaSYSMEKQu5MByqqE47kOxRkUGfpG2Gb32OWsc0I8ug/uI
 C
X-Received: by 2002:a05:7301:5808:b0:38d:356c:ca6 with SMTP id
 5a478bee46e88-38d356c1dfcmr31662727eec.32.1798882697669; 
 Sat, 02 Jan 2027 01:38:17 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:17 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 60/88] target/riscv: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:31 +1100
Message-ID: <20270102093259.2313570-61-richard.henderson@linaro.com>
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
 target/riscv/cpu.h            |  7 ++++---
 target/riscv/tcg/cpu_helper.c | 26 +++++++++++++++++++++-----
 target/riscv/tcg/tcg-cpu.c    |  2 +-
 3 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/target/riscv/cpu.h b/target/riscv/cpu.h
index 5bd375a0c3..40afc48cf1 100644
--- a/target/riscv/cpu.h
+++ b/target/riscv/cpu.h
@@ -675,9 +675,10 @@ bool riscv_env_smode_dbltrp_enabled(const CPURISCVState *env, bool virt);
 G_NORETURN void  riscv_cpu_do_unaligned_access(CPUState *cs, vaddr addr,
                                                MMUAccessType access_type,
                                                int mmu_idx, uintptr_t retaddr);
-bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr);
+bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr addr, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t ra);
 const char *riscv_excp_name(int excp);
 char *riscv_isa_string(RISCVCPU *cpu);
 int riscv_cpu_max_xlen(RISCVCPUClass *mcc);
diff --git a/target/riscv/tcg/cpu_helper.c b/target/riscv/tcg/cpu_helper.c
index fa891a9b9b..d4683d72ab 100644
--- a/target/riscv/tcg/cpu_helper.c
+++ b/target/riscv/tcg/cpu_helper.c
@@ -1771,9 +1771,10 @@ static void pmu_tlb_fill_incr_ctr(RISCVCPU *cpu, MMUAccessType access_type)
     riscv_pmu_incr_ctr(cpu, pmu_event_type);
 }
 
-bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                        MMUAccessType access_type, int mmu_idx,
-                        bool probe, uintptr_t retaddr)
+bool riscv_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr address, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr)
 {
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
@@ -1794,6 +1795,14 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     qemu_log_mask(CPU_LOG_MMU, "%s ad %" VADDR_PRIx " rw %d mmu_idx %d\n",
                   __func__, address, access_type, mmu_idx);
 
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        riscv_cpu_do_unaligned_access(cs, address, access_type,
+                                      mmu_idx, retaddr);
+    }
+
     pmu_tlb_fill_incr_ctr(cpu, access_type);
     if (two_stage_lookup) {
         /* Two stage lookup */
@@ -1885,8 +1894,15 @@ bool riscv_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     }
 
     if (ret == TRANSLATE_SUCCESS) {
-        tlb_set_page(cs, address & ~(tlb_size - 1), pa & ~(tlb_size - 1),
-                     prot, mmu_idx, tlb_size);
+        /* TODO: Fill in large pages and pmp regions exactly. */
+        *out = (CPUTLBEntryFull){
+            .itree.start = address,
+            .itree.last = address,
+            .phys_addr = pa,
+            .prot = prot,
+            .lg_page_size = ctz64(tlb_size),
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+        };
         return true;
     } else if (probe) {
         return false;
diff --git a/target/riscv/tcg/tcg-cpu.c b/target/riscv/tcg/tcg-cpu.c
index dbc1c12686..3e0388ee51 100644
--- a/target/riscv/tcg/tcg-cpu.c
+++ b/target/riscv/tcg/tcg-cpu.c
@@ -301,7 +301,7 @@ const TCGCPUOps riscv_tcg_ops = {
     .mmu_index = riscv_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = riscv_cpu_tlb_fill,
+    .tlb_fill_align = riscv_cpu_tlb_fill_align,
     .pointer_wrap = riscv_pointer_wrap,
     .cpu_exec_enter = riscv_cpu_exec_enter,
     .cpu_exec_interrupt = riscv_cpu_exec_interrupt,
-- 
2.53.0


