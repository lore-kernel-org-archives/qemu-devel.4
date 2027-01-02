Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8876E606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EdaKA/lG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvao-0003au-Vf; Sat, 02 Jan 2027 04:40:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZE-0008M9-3F
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:33 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZ9-0002d4-KJ
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:25 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38abd922fc3so14881685eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882702; x=1799487502;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TPwCYEV/Ue4lnRSXXxf+b1Ob2pWiQiiCZtqZV5Mkn/I=;
 b=EdaKA/lGVR4A1TPIqUNMllNplXsSL+kjW0HxNPXhcbMo54BUgppYPU1/Jbp/R/S01F
 dMUx/E/iYujqgUwZx2wAhDJOJgABNvXeZByq952U9UJp4o8IgPTSqXKBhGvfBEOPSbxx
 7C9EmSfpYzBisdgyowp2ToLLrJj60HrzbJPVpxrfA4h9OEGIlheQNlNoC7x2RUFNr3Nh
 JW9MSPOurhXeA924ZUHklyc+uRvWocl1JgAewHV8UQ8R+oXbWDQ0lRY3V89NKyOW066e
 m7wRt3461d5mPnkZILRoR1FYddSuBIZ/5WBtd0oxSQbQ9PtOWgec0ritxrnwUnLwj75F
 KKRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882702; x=1799487502;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TPwCYEV/Ue4lnRSXXxf+b1Ob2pWiQiiCZtqZV5Mkn/I=;
 b=tmHV7S+ynvTAAODTNbe9jP/wFK24g8Q705AMQtnk6OQQk9ybdyqWoQnABM6Q3M/3+j
 vYV1qFvKUoMIpeG1XNKa1WkCVXcOaXBQX6WMVFcEs4vZB9lFxkVDdIfoL2p/lQq91kIj
 1RzLd22xfOw2w0KGFvJVqO69nMXbuRZPYcyHEU9h3gYFejZIfMlwGJjYBTmA4DNTfn3/
 gNFeNSIsShOiQDObhFJK7Fl7HgaEoJjBmCV/Ukj7kuiZO3ixZLXNZQLRl/56B0t7MD9z
 aAY22AV2fETt7hhKRmEC5lYulvm1yZ82nCl3WZkx1diuSnxgFeUsGfTQq+zzQ9iGI1E4
 XV9Q==
X-Gm-Message-State: AB4q+uGvWCNSjtX29ZykvxOHYwNHwsBKuzAxDUuy2GL8ZjjDyTGqK2O8
 x3TI1ekBXRkU+9xoinOv8lpPbk6/wguDH/WHdBnFF0i6ZEX1ki/duvdRks5VWNUCbgHytf6Y+WX
 hMiy3LUw=
X-Gm-Gg: AZFdTZctBeZH1ftRKdW4O5Z1adSMF5hyYozMA1ntmCKqdCMGWc6plKGvCy+rKTkM5eb
 T/QbbNhqsQyHFUZp+rGhXJWqZel0FReump7+zvgLEYs3THUM1HrVbFqSmDfl+oByw89C/LCFXAf
 2C/XxhvREKtwAyJuv/cy1I374nFSq3ZpjwwwnPbPscvzT/nnRHmrkSxfPA3UepCGJHgR5ehf3mv
 V7M/2N8cDEQxk2lUdT+LKOFCLIyOdmHutzJznCjiSuNXICtma4vAwB0954UXLwYQy7H649YLT1V
 6xiparrZvC/Upk8LKD/e0j1xGOrRcxIYgv0eGu4W5tqtt2XLPH7TCpASdFICwkL71GHXtI6Ik4U
 FSYNzXThsE8yOvE+3GBZ55HqKu34kWl4nIp25X1fARNABGirWBvU/sM4k/DjBNSk7kG200kKntw
 WEjqo2QyekXPaMER8wVrqh3JKUSbNEwSpu7WSRL6ZwONj4IE98qxN2q5q9aRqPF/ogNRNRX2Q05
 gcGAcOxofCMH+Z5GJ43+oKQ3aVoN7ikiWWSObVt08twqP5sSsCbeT4pK3Yp3TI1y9ZXANzka3Lv
 ZOWsregzZa4ZxA1HzXaws1/OTRBR6Qjpse8vaWmVKGW6JBnTw6l3NlU=
X-Received: by 2002:a05:7300:3b0c:b0:38d:24ee:5965 with SMTP id
 5a478bee46e88-38d24ee70a8mr37294487eec.19.1798882701911; 
 Sat, 02 Jan 2027 01:38:21 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:21 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 62/88] target/s390x: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:33 +1100
Message-ID: <20270102093259.2313570-63-richard.henderson@linaro.com>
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
 target/s390x/s390x-internal.h  |  7 ++++---
 target/s390x/cpu.c             |  4 ++--
 target/s390x/tcg/excp_helper.c | 27 ++++++++++++++++++++++-----
 3 files changed, 28 insertions(+), 10 deletions(-)

diff --git a/target/s390x/s390x-internal.h b/target/s390x/s390x-internal.h
index 1dfd4317d2..63344074ec 100644
--- a/target/s390x/s390x-internal.h
+++ b/target/s390x/s390x-internal.h
@@ -275,9 +275,10 @@ void s390_cpu_record_sigsegv(CPUState *cs, vaddr address,
 void s390_cpu_record_sigbus(CPUState *cs, vaddr address,
                             MMUAccessType access_type, uintptr_t retaddr);
 #else
-bool s390_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr);
+bool s390x_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr addr, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr);
 G_NORETURN void s390x_cpu_do_unaligned_access(CPUState *cs, vaddr addr,
                                               MMUAccessType access_type, int mmu_idx,
                                               uintptr_t retaddr);
diff --git a/target/s390x/cpu.c b/target/s390x/cpu.c
index f339baa775..ffa8b0d945 100644
--- a/target/s390x/cpu.c
+++ b/target/s390x/cpu.c
@@ -326,7 +326,7 @@ static TCGTBCPUState s390x_get_tb_cpu_state(CPUState *cs)
          * Instructions must be at even addresses.
          * This needs to be checked before address translation.
          */
-        env->int_pgm_ilen = 2; /* see s390_cpu_tlb_fill() */
+        env->int_pgm_ilen = 2; /* see s390x_cpu_tlb_fill_align() */
         tcg_s390_program_interrupt(env, PGM_SPECIFICATION, 0);
     }
 
@@ -381,7 +381,7 @@ static const TCGCPUOps s390_tcg_ops = {
     .record_sigsegv = s390_cpu_record_sigsegv,
     .record_sigbus = s390_cpu_record_sigbus,
 #else
-    .tlb_fill = s390_cpu_tlb_fill,
+    .tlb_fill_align = s390x_cpu_tlb_fill_align,
     .pointer_wrap = s390_pointer_wrap,
     .cpu_exec_interrupt = s390_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/s390x/tcg/excp_helper.c b/target/s390x/tcg/excp_helper.c
index 83fe65e1f8..8295ecfa39 100644
--- a/target/s390x/tcg/excp_helper.c
+++ b/target/s390x/tcg/excp_helper.c
@@ -145,9 +145,10 @@ static inline uint64_t cpu_mmu_idx_to_asc(int mmu_idx)
     }
 }
 
-bool s390_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr)
+bool s390x_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                              vaddr address, MMUAccessType access_type,
+                              int mmu_idx, MemOp memop, int size,
+                              bool probe, uintptr_t retaddr)
 {
     CPUS390XState *env = cpu_env(cs);
     vaddr vaddr;
@@ -158,6 +159,14 @@ bool s390_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
     qemu_log_mask(CPU_LOG_MMU, "%s: addr 0x%" VADDR_PRIx " rw %d mmu_idx %d\n",
                   __func__, address, access_type, mmu_idx);
 
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        s390x_cpu_do_unaligned_access(cs, address, access_type,
+                                      mmu_idx, retaddr);
+    }
+
     vaddr = address;
 
     if (mmu_idx < MMU_REAL_IDX) {
@@ -184,8 +193,16 @@ bool s390_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         qemu_log_mask(CPU_LOG_MMU,
                       "%s: set tlb %" PRIx64 " -> %" PRIx64 " (%x)\n",
                       __func__, (uint64_t)vaddr, (uint64_t)raddr, prot);
-        tlb_set_page(cs, address & TARGET_PAGE_MASK, raddr, prot,
-                     mmu_idx, TARGET_PAGE_SIZE);
+
+        /* TODO: fill in the result properly for large pages. */
+        *out = (CPUTLBEntryFull){
+            .itree.start = address,
+            .itree.last = address,
+            .phys_addr = raddr,
+            .prot = prot,
+            .lg_page_size = TARGET_PAGE_BITS,
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+        };
         return true;
     }
     if (probe) {
-- 
2.53.0


