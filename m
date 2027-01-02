Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 027DE606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ioCXdMXQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZp-0000zw-Fl; Sat, 02 Jan 2027 04:39:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZ1-00086h-V3
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:16 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYy-00013d-Sy
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:15 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so21710088eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882691; x=1799487491;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xTKAtFV3IelfZCz5E/MqnI909wojSDWDYsib1qmuUNQ=;
 b=ioCXdMXQ+1rgO7VqH04N34bI7mZilYx0WuyeqBagHrMmYYWwa17+u0e0IqSH/4vBIq
 qu0cdR/ulbVR8OmrsAuoiaZQMVV8AjNECzLt9w69larc1Z2hVO/LaKVSPBDiEFgyUJdc
 PzZsofuXQsd91FMzTluL20t7bm5rxVB4SxA8/M0+3z3ZJiNpe3rknUM6HEarLPEZtS7B
 YnhEG2q5eLNqoRbQdgG8mZ9x/UI2zB4S3kJgU7iYAJRbLgjz3/PZd8HTmdPr/NgvwSGj
 Q1fTwK61e6J4bNF7wCFlUI2haF3r0JALovrsyBin/iWgK3tpOOd/wsW8kZmtVE4uEOyf
 8J2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882691; x=1799487491;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xTKAtFV3IelfZCz5E/MqnI909wojSDWDYsib1qmuUNQ=;
 b=0yobCUcurZ8KWgGVw+KCQG+vZRZd76/Dfa1kemFkk+rGiE3nF5Iqz+UgNnzI8Ezy9Z
 7Qh1zyPCQgSL/PmnjY6fxD4401aFgxjTHNnR1bDmjUrKv5dsixrgLHxqSLnPJpdDDCVI
 ni8FrrOmPb0hgFWgnOuXzwwJwTnDrT6PUfWhBGZ/h25+hwRM38/XGmtAAtInAjQ3ZvC6
 ksnb6yNu4msQfGFTsmMz/63kHUFt8wPmmQDMV7HcZqpWw/k/YwuZd//48JaiGf7etETD
 teGqnUgr+94L9gCwEQa3UEdlw2V95m7utC+BZKhLCdeRIj7wGMKseLwXbUwvKIx7vHoM
 eDsg==
X-Gm-Message-State: AB4q+uHyfWw90MbwGGtEsPwyEX5dJxKIyZlcERzJq+im73RZxZ9Ua32I
 DaPc719VOBtqy+m7NXTU89JxU6piny8o63aM09cNOHbG12CQCTnwlHkQJbYb0Ii9BhzIgdra2DV
 Zn2yN9tY=
X-Gm-Gg: AZFdTZcB9/oqnq/Z5PPTTGbxCrvCB0iGe0sakYbrkTYCxHH05amjJRe83jn6+epP6vU
 3w2rV5fPv1J8w0d8u/yppsOP9sVLB7hrZ7oE1mS2WzFhGd2jeFUxW3fOcIG05u1mwxtJme6M1CG
 Ty24YqFio8SYa6he596EBxs3e9Yy7qvmi+73ir2fj+dIeckqhkXp5yYJ/Qg/bHG1z8FUKpwONDT
 dYdgDkIOT50qJZjGrnT25clHNSwQtzTv7pwq+Bv2MVZuyNZ//h3ZPQWuIgkTJ5Ny0COl3baI2as
 Dpcu+CsXwILQvK1yYwdxXp4NMWjBCC3oW52+RdNJ1SCCvYEO9Gi9+FP8K9Jbb1SWUfJV5lTImCW
 hex3nS4UyGNZwsAgh4EN9q+n4qHYYksxSFfUvYQJ7u9KULRxBhDUti29VUcZtYsUfgB6BlUEXVW
 JNLLGodbNEwGCSdhsVi3QcZnt7XizGNyWIQyKWxDJjUOYcEnzRTQCfxLQYtf5tHbyRmXewKKQAl
 LnbsKXSDdc9LeGrmQzKUT6Jg12/F2sb7BwHvImfzgQ5uM30zduZNDOVBIgizNfR9M/N6Q6X9Efd
 uOYiQfza0N+Q0kb0YFVfbl01G36WFXZmyRsgT352JwrSqA0btRcAv7c=
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id
 5a478bee46e88-38b2796e5c4mr49225507eec.28.1798882691276; 
 Sat, 02 Jan 2027 01:38:11 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:11 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 57/88] target/mips: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:28 +1100
Message-ID: <20270102093259.2313570-58-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132a.google.com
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
 target/mips/tcg/tcg-internal.h      |  6 +++---
 target/mips/cpu.c                   |  2 +-
 target/mips/tcg/system/tlb_helper.c | 32 +++++++++++++++++++++--------
 3 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/target/mips/tcg/tcg-internal.h b/target/mips/tcg/tcg-internal.h
index e055040b09..17d0416b59 100644
--- a/target/mips/tcg/tcg-internal.h
+++ b/target/mips/tcg/tcg-internal.h
@@ -61,9 +61,9 @@ void mips_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr,
                                     MemTxResult response, uintptr_t retaddr);
 void cpu_mips_tlb_flush(CPUMIPSState *env);
 
-bool mips_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr);
+bool mips_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr address,
+                             MMUAccessType access_type, int mmu_idx,
+                             MemOp memop, int size, bool probe, uintptr_t ra);
 
 void mips_semihosting(CPUMIPSState *env);
 
diff --git a/target/mips/cpu.c b/target/mips/cpu.c
index 534e6c13d2..8406f9d9d0 100644
--- a/target/mips/cpu.c
+++ b/target/mips/cpu.c
@@ -716,7 +716,7 @@ static const TCGCPUOps mips_tcg_ops = {
     .mmu_index = mips_cpu_mmu_index,
 
 #if !defined(CONFIG_USER_ONLY)
-    .tlb_fill = mips_cpu_tlb_fill,
+    .tlb_fill_align = mips_cpu_tlb_fill_align,
     .pointer_wrap = mips_pointer_wrap,
     .cpu_exec_interrupt = mips_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/mips/tcg/system/tlb_helper.c b/target/mips/tcg/system/tlb_helper.c
index 976226a548..c4d8ece43b 100644
--- a/target/mips/tcg/system/tlb_helper.c
+++ b/target/mips/tcg/system/tlb_helper.c
@@ -907,15 +907,31 @@ refill:
 }
 #endif
 
-bool mips_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                       MMUAccessType access_type, int mmu_idx,
-                       bool probe, uintptr_t retaddr)
+bool mips_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr address,
+                             MMUAccessType access_type, int mmu_idx,
+                             MemOp memop, int size,
+                             bool probe, uintptr_t retaddr)
 {
     CPUMIPSState *env = cpu_env(cs);
     hwaddr physical;
     int prot;
     int ret = TLBRET_BADADDR;
 
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        mips_cpu_do_unaligned_access(cs, address, access_type,
+                                     mmu_idx, retaddr);
+    }
+
+    /* TODO: fill in the result properly for huge pages. */
+    memset(out, 0, sizeof(*out));
+    out->itree.start = address;
+    out->itree.last = address;
+    out->lg_page_size = TARGET_PAGE_BITS;
+    out->attrs = MEMTXATTRS_UNSPECIFIED;
+
     /* data access */
     /* XXX: put correct access by using cpu_restore_state() correctly */
     ret = get_physical_address(env, &physical, &prot, address,
@@ -933,9 +949,8 @@ bool mips_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
         break;
     }
     if (ret == TLBRET_MATCH) {
-        tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                     physical & TARGET_PAGE_MASK, prot,
-                     mmu_idx, TARGET_PAGE_SIZE);
+        out->phys_addr = physical;
+        out->prot = prot;
         return true;
     }
 #if !defined(TARGET_MIPS64)
@@ -951,9 +966,8 @@ bool mips_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
             ret = get_physical_address(env, &physical, &prot, address,
                                        access_type, mmu_idx);
             if (ret == TLBRET_MATCH) {
-                tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                             physical & TARGET_PAGE_MASK, prot,
-                             mmu_idx, TARGET_PAGE_SIZE);
+                out->phys_addr = physical;
+                out->prot = prot;
                 return true;
             }
         }
-- 
2.53.0


