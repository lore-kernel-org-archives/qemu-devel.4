Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8FE606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TW1p2gwz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvaQ-0002PV-5A; Sat, 02 Jan 2027 04:39:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZI-0008PR-JD
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:35 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZD-0002vd-Qd
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:30 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38a456f1491so1121790eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882704; x=1799487504;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iWUxzj0mMCW/iCuaWOt4grSvQLuHZqBuclOpAy8RutI=;
 b=TW1p2gwzsQr6glnC+E/wHx4kp9zM444wuaYYWPycT3BC8pPffgV12ddF65lHfGOD6u
 R6JAYkc7IRIiIim0EzsjrkcdA7ZZKfGMMDYlt01oB8NcqdS6+ThIOdOIwB6yw9Mzsbmh
 rN5imFqPu267qMn05ZA+5LN9T0fEwNbXbBDLs5Fx+Qk3BkO+a2mfIPB7RvYvR+SmAezs
 IS+ymJiHvpguKxib//2JN9KQWzOhHrRtbw2lGOn2mTYvfG9gotInB6naGSARvwpIkZA8
 1WwONaOOe2IWz3CQKT5qzUBJzyuXKjdWp635ZECg+Q2YREXHc5AsXEDaXGr4xrUYpHda
 6mFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882704; x=1799487504;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iWUxzj0mMCW/iCuaWOt4grSvQLuHZqBuclOpAy8RutI=;
 b=rKgPlO4UAqAi0/5BC0519abFO3T1uew0SQNHUSNrWfRGhkRLKWXHcxrC5ypvbJPlOF
 OTAW6ZXc7Ptv/LNg2ZJkaC1VqP46Kl7prah0r9sq433VAoob/yCLcM7+u3l2fPgyHqMC
 BzrXXthSPiOnrdy/tqMXeHEncg/kBDW7QMLZaxAa8Nwtnco/1ggs/zfm2glRqRtW/6Vn
 liEBK45vC37V8TcuMscFspYDbdXdl1Qa1Yk0RMkOSZ6I48jydo/+VAZbUMa14eOOAUEe
 VSPm/6AYKA6MVX8fALWnVWa0WJI26ysPtnbkLEBSZ09zgfFj4z7dT1jcbVhwlhqToZVR
 kidw==
X-Gm-Message-State: AB4q+uHVpP5w5fpyobhoWV7YMuz2B6gGNUj/njHRsUk4Uzk7JytlJIzz
 VY9Zlb+iJIhaRR0SzPt828tkvJcNybyewyr83CQs/bU3z7XEaJU2b6OSyoSB60zXWHxZdGsKCmA
 HR89Z5L4=
X-Gm-Gg: AZFdTZcgBFBi+6Jf7QCbo3ScjwMAJhcNR1z81z71Ztr4DpoblXRxVdbyntMoC6O5qN1
 RfzfbmYs4wsWYk9hKfW7Flv53WOE1EF4RSAtWyAS1BCLopVmq8PRfZYPeKSMjgQvqxOK3eo0O0F
 czHLeoE0f0QADFFiJoZ/cgApf5T02iuyaUsexo+gh9cCLjv6+fs6kKq5ulufds3gkWt1AFQF9j7
 2q3AKQMGGP19Nj39immeEZADd/F5g57HTIw4yNVY2zPosn6TLv+Jjp1+CC45KHJ0E+4gl9alqet
 SLLSP/Q7gMgesTmn2G7IGVO16qavoTWSA8SayUQmgk0Kj0NnIHqGea1hqz0PybiRI/3zKOIxmkn
 vWq+aeR2i2hlykcGIPNCt1xtqWL2fEGsTPOO4godtMSe53EcePJYfsLD+oI9/U+AgeC9+QUvvQn
 uCfiishIc+Gnarn3bZgEyjgvo/OyhhTTzUtLPdFsWhH8ylac9UOGhZswTaS2K4rPHlN5w02L3sP
 l4JdBNVEZDTHmVfN3lOmUGLT6wq6bK2JGCs0fZ1r3xLUzZ3PLdOBZLSux9wL76c6ssDFlxOO8TK
 whIqrd5b/nG4Zb9PEArcnmAu9/VkwjQ0hPPDYUVkDyA0dBoljgc+Sbw=
X-Received: by 2002:a05:7301:9f04:b0:386:9f4c:e07f with SMTP id
 5a478bee46e88-38b1829e054mr50203140eec.14.1798882704052; 
 Sat, 02 Jan 2027 01:38:24 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 63/88] target/sh4: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:34 +1100
Message-ID: <20270102093259.2313570-64-richard.henderson@linaro.com>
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
 target/sh4/cpu.h    |  7 ++++---
 target/sh4/cpu.c    |  2 +-
 target/sh4/helper.c | 28 +++++++++++++++++++++-------
 3 files changed, 26 insertions(+), 11 deletions(-)

diff --git a/target/sh4/cpu.h b/target/sh4/cpu.h
index 94f2f1278b..afe9bd86f2 100644
--- a/target/sh4/cpu.h
+++ b/target/sh4/cpu.h
@@ -272,9 +272,10 @@ void sh4_translate_code(CPUState *cs, TranslationBlock *tb,
 
 #if !defined(CONFIG_USER_ONLY)
 hwaddr superh_cpu_get_phys_addr_debug(CPUState *cpu, vaddr addr);
-bool superh_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                         MMUAccessType access_type, int mmu_idx,
-                         bool probe, uintptr_t retaddr);
+bool superh_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                               vaddr addr, MMUAccessType access_type,
+                               int mmu_idx, MemOp memop, int size,
+                               bool probe, uintptr_t retaddr);
 void superh_cpu_do_interrupt(CPUState *cpu);
 bool superh_cpu_exec_interrupt(CPUState *cpu, int int_req);
 void cpu_sh4_invalidate_tlb(CPUSH4State *s);
diff --git a/target/sh4/cpu.c b/target/sh4/cpu.c
index 91278b7080..577725b804 100644
--- a/target/sh4/cpu.c
+++ b/target/sh4/cpu.c
@@ -309,7 +309,7 @@ static const TCGCPUOps superh_tcg_ops = {
     .mmu_index = sh4_cpu_mmu_index,
 
 #ifndef CONFIG_USER_ONLY
-    .tlb_fill = superh_cpu_tlb_fill,
+    .tlb_fill_align = superh_cpu_tlb_fill_align,
     .pointer_wrap = cpu_pointer_wrap_notreached,
     .cpu_exec_interrupt = superh_cpu_exec_interrupt,
     .cpu_exec_reset = cpu_reset,
diff --git a/target/sh4/helper.c b/target/sh4/helper.c
index 96465dd94f..fc04f92a45 100644
--- a/target/sh4/helper.c
+++ b/target/sh4/helper.c
@@ -779,22 +779,36 @@ bool superh_cpu_exec_interrupt(CPUState *cs, int interrupt_request)
     return false;
 }
 
-bool superh_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                         MMUAccessType access_type, int mmu_idx,
-                         bool probe, uintptr_t retaddr)
+bool superh_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out,
+                               vaddr address, MMUAccessType access_type,
+                               int mmu_idx, MemOp memop, int size,
+                               bool probe, uintptr_t retaddr)
 {
     CPUSH4State *env = cpu_env(cs);
     int ret;
-
     hwaddr physical;
     int prot;
 
+    if (address & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        superh_cpu_do_unaligned_access(cs, address, access_type,
+                                       mmu_idx, retaddr);
+    }
+
     ret = get_physical_address(env, &physical, &prot, address, access_type);
 
     if (ret == MMU_OK) {
-        address &= TARGET_PAGE_MASK;
-        physical &= TARGET_PAGE_MASK;
-        tlb_set_page(cs, address, physical, prot, mmu_idx, TARGET_PAGE_SIZE);
+        /* TODO: represent non-translated regions and tlb entries exactly. */
+        *out = (CPUTLBEntryFull){
+            .itree.start = address,
+            .itree.last = address,
+            .phys_addr = physical,
+            .prot = prot,
+            .lg_page_size = TARGET_PAGE_BITS,
+            .attrs = MEMTXATTRS_UNSPECIFIED,
+        };
         return true;
     }
     if (probe) {
-- 
2.53.0


