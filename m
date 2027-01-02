Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B487606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IPDT34v1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvam-0003Uq-Bv; Sat, 02 Jan 2027 04:40:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZ6-0008BK-VT
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:26 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZ4-0001pU-3J
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:20 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38abd922fc3so14881614eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882696; x=1799487496;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FvZ6XqDppoKWaMg3hMx3XBcDP2wy6L1pD5y2K0BVkAM=;
 b=IPDT34v1Llaq9LmfyA/gzZkeUtdFVAPHAdiH759YST6mF7oNMSj2RmT658OA6WS+Z3
 wrMlC+jvLbUu2/fq5h+y4BLDF0xlMndJomFU40MfJmRlEqXKU1gA7ZtUYaUx6mjT6Aik
 LlxbKoUmPD/PoqE8Xky6KSY6rpS07BYxCHLg/CS+DXwBvfgW/Ry+F3yM2nswXNPQ7olM
 yRYQRCDzZ6YvEIRLRkUxOSYgIeV9pfiEFDUj/4wCJrYaR/CVudb9QprxjDs3fQVCkALT
 tpy5afHaC8BXSrjsU/6CBgNc77V7/ysLvjv0sYVu3d8cvK5E6cGEz+08gjpgo4N8udCn
 B+dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882696; x=1799487496;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FvZ6XqDppoKWaMg3hMx3XBcDP2wy6L1pD5y2K0BVkAM=;
 b=y3q9bUIv8oWNhPLvxSltdWp8PyF0aEHv9PgwxlYbcBMaWKpfmb+NXQP1whP+ggoaF6
 +zrfdEOH8ut/BHuaSbf65m/CJ9SZSlxWgLarkZse6g6QM/lPKF1iJ7P5dHiwrw3rK6aG
 NifBDnXltnouqApgZ0058X2ClQ6TSV75rf7CxYJTWS9sAh8q0uYJWM9xmVoQOOKxdIkv
 3hzlnvegioPZS2rWziTJ0I/KbvLGtp1gL3zADTwY3dFjAtZLgPkDuy+aPZLWIKVIjnjy
 GZtspIoF3eDAeZmLA8VvwNDwGJLjbHvT8bCqyIQZ5Ol8XWqTzuJTh7+GcuGYZb4GOtAT
 E9AQ==
X-Gm-Message-State: AB4q+uE5B7NmmtvB4dDmRAlO3HaswfMrajadXPO9LV6ilyl5crGJ5yN7
 +8hSBa+XRcHE9xP35rll7zneujiGx/k+Tt1GVaLCA+lXFcFN1zfH8s058NKzUKmu5nbkisOFd51
 rONTBCPo=
X-Gm-Gg: AZFdTZd9mgVqPbGzVEK8abpGGTrQadG3uijVB/ffRkqMIDX4RtXBRQp/lsFW7d5mnhu
 PUCAsizbtAK9CSFhPe82NGFa3U2tHuu5p7edwOcSpqC+hA7OTiKa8H/AwRDcd17+fEEvZR9htGB
 0tQ+VRJ/eb0p2FfvSBdOZyA9r0Gi+8iNnuQExUItmfP46JkrWWJ+BK9V9KOWPRIufsWMd/FgDaS
 2QajG02yRBZXATdFdN0j5qy1BnOlwZ9VL2ST6cCTQjVmxQKSERIsSdUuh+i2pwu9Re6Onecv4KX
 fFHhpDMaBMyT5RIKggmh5NWkcefNZDIN4M51I//5vU6ovdgukfmSw/pg7ThLZEGPvQt7s+SW0tA
 NRRX2x6A2I6CdQsjCu5/f5dulm7Nz2KyvX7703Rr6Id/bFUQgHwfzTaLQgYurUx9fVh2kmIQIhx
 Jgq8rYq+ngGox4pse2T5F9OqUPALQlq8s5FhpGgFrACjNWwCbXmqDxn9NaEJg2NalYabDP8cw12
 bKWI+q0M17zZ6M1LStt8IoPfKTOB0IVCT5vXGm6neZ02AvbNkHvvv2riaAcSki/ATXGxsiYr0wL
 kjjsF8ZV7ftKsROWVOhB6xEuy6QOlrKIysOra0Y800DwW5PmTlWAGFGzFmSEgDSNBmIB0j/dUZD
 5
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id
 5a478bee46e88-38b181e6befmr45286084eec.4.1798882695561; 
 Sat, 02 Jan 2027 01:38:15 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:15 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 59/88] target/ppc: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:30 +1100
Message-ID: <20270102093259.2313570-60-richard.henderson@linaro.com>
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
 target/ppc/internal.h   |  7 ++++---
 target/ppc/cpu_init.c   |  2 +-
 target/ppc/mmu_helper.c | 25 ++++++++++++++++++++-----
 3 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/target/ppc/internal.h b/target/ppc/internal.h
index 8ba12eb63d..f3fb7bf288 100644
--- a/target/ppc/internal.h
+++ b/target/ppc/internal.h
@@ -297,9 +297,10 @@ void ppc_cpu_record_sigsegv(CPUState *cs, vaddr addr,
                             MMUAccessType access_type,
                             bool maperr, uintptr_t ra);
 #else
-bool ppc_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr);
+bool ppc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                            vaddr addr, MMUAccessType access_type,
+                            int mmu_idx, MemOp memop, int size,
+                            bool probe, uintptr_t ra);
 G_NORETURN void ppc_cpu_do_unaligned_access(CPUState *cs, vaddr addr,
                                             MMUAccessType access_type, int mmu_idx,
                                             uintptr_t retaddr);
diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
index 89ecd11221..63a25ac918 100644
--- a/target/ppc/cpu_init.c
+++ b/target/ppc/cpu_init.c
@@ -7545,7 +7545,7 @@ static const TCGCPUOps ppc_tcg_ops = {
 #ifdef CONFIG_USER_ONLY
   .record_sigsegv = ppc_cpu_record_sigsegv,
 #else
-  .tlb_fill = ppc_cpu_tlb_fill,
+  .tlb_fill_align = ppc_cpu_tlb_fill_align,
   .pointer_wrap = ppc_pointer_wrap,
   .cpu_exec_interrupt = ppc_cpu_exec_interrupt,
   .cpu_exec_reset = cpu_reset,
diff --git a/target/ppc/mmu_helper.c b/target/ppc/mmu_helper.c
index 5a3e3a7bea..bf54fd7787 100644
--- a/target/ppc/mmu_helper.c
+++ b/target/ppc/mmu_helper.c
@@ -1358,18 +1358,33 @@ void HELPER(check_tlb_flush_global)(CPUPPCState *env)
 }
 
 
-bool ppc_cpu_tlb_fill(CPUState *cs, vaddr eaddr, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr)
+bool ppc_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                            vaddr eaddr, MMUAccessType access_type,
+                            int mmu_idx, MemOp memop, int size,
+                            bool probe, uintptr_t retaddr)
 {
     PowerPCCPU *cpu = POWERPC_CPU(cs);
     hwaddr raddr;
     int page_size, prot;
 
+    if (eaddr & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        ppc_cpu_do_unaligned_access(cs, eaddr, access_type, mmu_idx, retaddr);
+    }
+
     if (ppc_xlate(cpu, eaddr, access_type, &raddr,
                   &page_size, &prot, mmu_idx, !probe)) {
-        tlb_set_page(cs, eaddr & TARGET_PAGE_MASK, raddr & TARGET_PAGE_MASK,
-                     prot, mmu_idx, 1UL << page_size);
+        /* TODO: fill in the result properly for large pages. */
+        *out = (CPUTLBEntryFull){
+            .itree.start = eaddr,
+            .itree.last = eaddr,
+            .phys_addr = raddr,
+            .prot = prot,
+            .lg_page_size = page_size,
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+        };
         return true;
     }
     if (probe) {
-- 
2.53.0


