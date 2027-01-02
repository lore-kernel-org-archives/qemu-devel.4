Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCF7606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Nkt4SOkn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvbB-0004Ye-E1; Sat, 02 Jan 2027 04:40:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZM-0008QZ-6r
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:37 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZK-00046z-2D
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:35 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-38abd922fc3so14881803eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882713; x=1799487513;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZGCTLc3pX+REOI5zxjFHZ+EzhdoAyqS99kSh6MryFxQ=;
 b=Nkt4SOknoV+RD9R7PxUMfgGpsXUmw42mucxd2PyyTgiscxnCTb+pdouE5g6eDpkHyT
 o5wj5TOlapgLxUVJdirBFzWa7FboqzZj9ve7ncnnjPq3x3bU90TuvsGsJMR1JWrERIfc
 mxz1dHmJ4ijH3yb1/+VPM/Z/9b8IJhpqOy17qooJjFWwUW6V1S0KRQP33gGXXsYIMXPi
 aDkltAxAYt5Cvb3gS9hPhHA3r6reTd6PNahRQ+nSCa8E4vnl2XDQpLVqHRk4uyOw1rSL
 5uLb7Vw26F+i3UNLbGSOuBb5fFwe8ERgaKKpv6ZgsfH4QJ4cmWEephSfjgUbH0FsZeyO
 cZIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882713; x=1799487513;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ZGCTLc3pX+REOI5zxjFHZ+EzhdoAyqS99kSh6MryFxQ=;
 b=zj38yfvumccXvfwbW3y9VJOmdKXrMa5KRSRXTt7yQHv1clIquQLunbIsGf4/4zuX5w
 YPGFxLOq2zVj/LQ1XIM3c/2tJhXpP3lqoB4McMYcPuDGHfI3rg4O6FAjYwyhYR7D67oJ
 F5L35uR6ngwIkX6MYLOzkd/QlyBiu8vf5TAdr6rrdiOZWX2Qcu6SOO39cTCMTMPAkk3i
 KybUhiekbAl4Oz4rx5rdENi7shWcHkjsV3PeXxBfoomk4hOVhmSu9xTfwF+JY/T5tm5j
 ZT8dzGUUsTOrNCEOpUF8wOybIPtNZFO0+YotmQw2r3BAGiH/IFpap5Cn7RLz/1eq8MKW
 5K8g==
X-Gm-Message-State: AB4q+uGCDIATqOGqtf8EEU8+9u9IdI778M0Mq6jRsL/jymDFNSu+Sgc1
 TDkbC3BFg1kCuVqh/DTkuwaiGT7lV7fE5YUD3VyvnmJOQzO9JtYE+WrcaScKqaWRZYitFuWIryh
 km2br4ig=
X-Gm-Gg: AZFdTZd/LggQLJCPPja65XUJ7/Rlyeh7GjCpy7i+xIe2Q4PjkA8ULOvw5UqjbgUSya3
 prwD2+5FU8FwIHhyJm9/+z3vJUsA0y78I3T7yKsYXoLbf+SeRnm79NRl6X3GlpDOnbzOOvuaUbK
 wOmTU6guFczDMZOE0iTRsFKgPMFlNsMqqQOdPLcTkaTcfF2brGnfw7cm8dl0q2gMr976sFHpf+9
 oIiPI/2gGLhiQ44QZ535NtcZ8NFPTZfIaGNuOLPWZB7fqf7c+MB07bAwHEe2AIECq8itoCQrtHd
 oxL+88S+qcwc1AjoFsuPHaqjal9hq0ehk3b6tYn7TT7q3qrY7qxzHjL8cGtuZL6yhpwjVspc+LK
 Yz+Y/XCRsoMUKY410MFTy4mlsMDBfmy+RLfCfcMY+HuIGtyZbspVvFOdCnwA3N4mHDD5A2vhK0H
 U/COMdm/lk1pbyWFvS3soPI8WTZtXSJjbYaNzwhUGK+b3tEiheIPx82VHRNl1xpWsfOcwcmcwRB
 xMB4WQV5FUlOu+CEK/KZ3C3gfdaGI0LtFZ2Xmosek93M3+UUVFmXIoLIVgpL8z+qA3mNTVRwaSJ
 G/IRz+/5XQ4SbCJaxzt1lRG470DzR5Jdeh43kgJc4jxjBsuCRu3NAsGlrrN9FlpRro10Svgj7++
 M
X-Received: by 2002:a05:7300:238f:b0:386:b526:251e with SMTP id
 5a478bee46e88-38b27845c59mr49295926eec.10.1798882712474; 
 Sat, 02 Jan 2027 01:38:32 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:32 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 67/88] target/xtensa: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:38 +1100
Message-ID: <20270102093259.2313570-68-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1332.google.com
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
 target/xtensa/cpu.h    |  7 ++++---
 target/xtensa/cpu.c    |  2 +-
 target/xtensa/helper.c | 32 ++++++++++++++++++++++++--------
 3 files changed, 29 insertions(+), 12 deletions(-)

diff --git a/target/xtensa/cpu.h b/target/xtensa/cpu.h
index 3440c27862..6ede1445de 100644
--- a/target/xtensa/cpu.h
+++ b/target/xtensa/cpu.h
@@ -583,9 +583,10 @@ struct XtensaCPUClass {
 };
 
 #ifndef CONFIG_USER_ONLY
-bool xtensa_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                         MMUAccessType access_type, int mmu_idx,
-                         bool probe, uintptr_t retaddr);
+bool xtensa_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                               vaddr addr, MMUAccessType access_type,
+                               int mmu_idx, MemOp memop, int size,
+                               bool probe, uintptr_t retaddr);
 void xtensa_cpu_do_interrupt(CPUState *cpu);
 bool xtensa_cpu_exec_interrupt(CPUState *cpu, int interrupt_request);
 void xtensa_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr, vaddr addr,
diff --git a/target/xtensa/cpu.c b/target/xtensa/cpu.c
index d3c0966c19..c93ade9e12 100644
--- a/target/xtensa/cpu.c
+++ b/target/xtensa/cpu.c
@@ -345,7 +345,7 @@ static const TCGCPUOps xtensa_tcg_ops = {
     .mmu_index = xtensa_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = xtensa_cpu_tlb_fill,
+    .tlb_fill_align = xtensa_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_uint32,
     .cpu_exec_interrupt = xtensa_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index 5a0e865514..1b564d6b05 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -264,15 +264,26 @@ void xtensa_cpu_do_unaligned_access(CPUState *cs,
                                   addr);
 }
 
-bool xtensa_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                         MMUAccessType access_type, int mmu_idx,
-                         bool probe, uintptr_t retaddr)
+bool xtensa_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                               vaddr address, MMUAccessType access_type,
+                               int mmu_idx, MemOp memop, int size,
+                               bool probe, uintptr_t retaddr)
 {
     CPUXtensaState *env = cpu_env(cs);
     uint32_t paddr;
     uint32_t page_size;
     unsigned access;
-    int ret = xtensa_get_physical_addr(env, true, address, access_type,
+    int ret;
+
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        xtensa_cpu_do_unaligned_access(cs, address, access_type,
+                                       mmu_idx, retaddr);
+    }
+
+    ret = xtensa_get_physical_addr(env, true, address, access_type,
                                        mmu_idx, &paddr, &page_size, &access);
 
     qemu_log_mask(CPU_LOG_MMU, "%s(%08" VADDR_PRIx
@@ -280,10 +291,15 @@ bool xtensa_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                   __func__, address, access_type, mmu_idx, paddr, ret);
 
     if (ret == 0) {
-        tlb_set_page(cs,
-                     address & TARGET_PAGE_MASK,
-                     paddr & TARGET_PAGE_MASK,
-                     access, mmu_idx, page_size);
+        /* TODO: fill in the result properly for regions. */
+        *out = (CPUTLBEntryFull){
+            .itree.start = address,
+            .itree.last = address,
+            .phys_addr = paddr,
+            .prot = access,
+            .lg_page_size = ctz32(page_size),
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+        };
         return true;
     } else if (probe) {
         return false;
-- 
2.53.0


