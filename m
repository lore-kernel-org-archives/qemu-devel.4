Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370E1606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rKQS0Sgs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvaA-0001sN-Cn; Sat, 02 Jan 2027 04:39:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYq-0007oV-D0
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:06 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvYo-0007qT-Gb
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:04 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38aa699ce1cso15909525eec.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882681; x=1799487481;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dIPjHExmDc3AsRUkGttanVjEU9qEmu0GycwszDc0tWc=;
 b=rKQS0Sgs1kFNYqh46exa0xXraS1aOZtYXBaKiEMwDy8U6uxoN7Mb64Mp17sdfxRhdd
 MsiiC0MMDcszRFsOVrggkNdq68iAJaRML7sbx5vQMQm8HBVyKIBmb9YOFrsAwrS09O9C
 hCwaxRFNfSg6bkue3D6BpNOgx7jVbPrnXpLW+g8TkRw2Hvv9Bl6g+8H2zIxau8YVNr5q
 m4zmo+hy/mUgULyK4hSiJFgkRDJ2Ic9+LDn83pU7YTjiuCHPl7RU63cJpG047n7qvq9L
 /VO5UKlfdq1Eel2ILq09PxwXTJrzmMwvKqEmEJyPGT7aU0pb2TIntyBQfBckw9TjutdB
 COdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882681; x=1799487481;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dIPjHExmDc3AsRUkGttanVjEU9qEmu0GycwszDc0tWc=;
 b=0WSZrytB9P30nx//yXHxGLgA5bREkG0lfL/lep9aHv7jp/ocZnTe/Wo6cot2dLNPKy
 Y3Cf7pzIKiS7rQ2KMvVfp0qt84C2CEf6mo9n3HPQmGwWYhziurZ88rOxHbaVJKcOh71L
 2dGbKPrcfR/O5MlB04LBQsPtkOsJHa9auoQlIN+0aAmbp6MQoTcxsgMfXxqvOUkEMmx0
 eawcKXpKcOrXEOJXZ2T7q0jDEKe77QMP+82ZQgUcpvrd8Va6YLht60c1HbH6leToMi4v
 Aa4IlAZ6w2/RWil079eUZnBBmDeevtWUlDvQWjOPm6miIKOIgJejOPQ0mEM/IKN1qdhS
 Pmeg==
X-Gm-Message-State: AB4q+uHzUUVTaGNpgH5jICqjHnx/m83lO+4MJAkYMyFoF/5tB4Hg6Za2
 JNjWLxMLSue3fH37o7/mMJ3d0eOo2GFWKP34gtwDaws2xVkW74GImS6qRACGpcSzC+lsvCuFs8N
 aIK7MZ2E=
X-Gm-Gg: AZFdTZfrFhMcA2+OScYUhR3ukdIeJOmtk9vs58vMogt4vJS3KYAzoPrThFzzLrozYqP
 JYbTBa4q1sjozzOeleq/bOHTaDQxiN6/Wlva133FiYdX1fnEx3i1tRu2qf5RR1sz10dBZsrwxBW
 +iOq8cU7qW0GLv5pIVm7hmtrwoSxd1r+Zst964JZXH8VEvQDK65vWcsG/4GHW2VWkIjwS+9nBvu
 D98AetzRLSKVeioECOIDBJrp4hQoflFOoSKKk7BVZQf1pX6w4vp1gWYJ4x3EhJ6+tM9b9cwk4nQ
 +sJzNMEYzn+u8aNbk9ZRVrtGAZCUsshCzqZfhZ59oI1p5oWdWTUJKurLUkndd6FEyfYiMM67wMC
 uv5kBT+tM75c/QJCpcJHnLXq8S6WLcUy0LouXseaPCSGfAzbAixsMgZDZDGCoFmYvqPReSk6g39
 ZedaCiTrF81La29AiCpT/q3XmAiot1G2IpYz/S7M7G4KVrg7DzZjGtbf4Aszi64NAfSroJWqUjU
 KKuK+cNmBrGamd4XCvg85Qp6ojIhaV6mjUJzC8lJ5GfKwtCd/8DiDdgJBA3nCFu+rbnea4VQhwG
 +MVMQThEnQPlQVXbvG1fgBH3jUq0KxQAeFdX88xD7ubgnB+YOmdd/pQ=
X-Received: by 2002:a05:7300:3b0c:b0:38d:24ee:5965 with SMTP id
 5a478bee46e88-38d24ee70a8mr37293553eec.19.1798882680493; 
 Sat, 02 Jan 2027 01:38:00 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.37.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:00 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 52/88] target/i386: Convert to TCGCPUOps.tlb_fill_align
Date: Sat,  2 Jan 2027 20:32:23 +1100
Message-ID: <20270102093259.2313570-53-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1333;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x1333.google.com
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
 target/i386/tcg/helper-tcg.h         |  6 +++---
 target/i386/tcg/system/excp_helper.c | 31 ++++++++++++++++++----------
 target/i386/tcg/tcg-cpu.c            |  2 +-
 3 files changed, 24 insertions(+), 15 deletions(-)

diff --git a/target/i386/tcg/helper-tcg.h b/target/i386/tcg/helper-tcg.h
index 4d543556a9..a9c87b3289 100644
--- a/target/i386/tcg/helper-tcg.h
+++ b/target/i386/tcg/helper-tcg.h
@@ -79,9 +79,9 @@ void x86_cpu_record_sigsegv(CPUState *cs, vaddr addr,
 void x86_cpu_record_sigbus(CPUState *cs, vaddr addr,
                            MMUAccessType access_type, uintptr_t ra);
 #else
-bool x86_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr);
+bool x86_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *out, vaddr addr,
+                            MMUAccessType access_type, int mmu_idx,
+                            MemOp memop, int size, bool probe, uintptr_t ra);
 G_NORETURN void x86_cpu_do_unaligned_access(CPUState *cs, vaddr vaddr,
                                             MMUAccessType access_type,
                                             int mmu_idx, uintptr_t retaddr);
diff --git a/target/i386/tcg/system/excp_helper.c b/target/i386/tcg/system/excp_helper.c
index 44be98a3c9..58a184a636 100644
--- a/target/i386/tcg/system/excp_helper.c
+++ b/target/i386/tcg/system/excp_helper.c
@@ -610,25 +610,34 @@ static bool get_physical_address(CPUX86State *env, vaddr addr,
     return true;
 }
 
-bool x86_cpu_tlb_fill(CPUState *cs, vaddr addr, int size,
-                      MMUAccessType access_type, int mmu_idx,
-                      bool probe, uintptr_t retaddr)
+bool x86_cpu_tlb_fill_align(CPUState *cs, CPUTLBEntryFull *full, vaddr addr,
+                            MMUAccessType access_type, int mmu_idx,
+                            MemOp memop, int size, bool probe,
+                            uintptr_t retaddr)
 {
     CPUX86State *env = cpu_env(cs);
     TranslateResult out;
     TranslateFault err;
 
+    if (addr & ((1 << memop_alignment_bits(memop)) - 1)) {
+        if (probe) {
+            return false;
+        }
+        x86_cpu_do_unaligned_access(cs, addr, access_type, mmu_idx, retaddr);
+    }
+
     if (get_physical_address(env, addr, access_type, mmu_idx, &out, &err,
                              retaddr)) {
-        /*
-         * Even if 4MB pages, we map only one 4KB page in the cache to
-         * avoid filling it too fast.
-         */
+        /* TODO: fill in the result properly for large pages. */
         assert(out.prot & (1 << access_type));
-        tlb_set_page_with_attrs(cs, addr & TARGET_PAGE_MASK,
-                                out.paddr & TARGET_PAGE_MASK,
-                                cpu_get_mem_attrs(env),
-                                out.prot, mmu_idx, out.page_size);
+        *full = (CPUTLBEntryFull){
+            .itree.start = addr,
+            .itree.last = addr,
+            .phys_addr = out.paddr,
+            .prot = out.prot,
+            .lg_page_size = ctz32(out.page_size),
+            .attrs = cpu_get_mem_attrs(env),
+        };
         return true;
     }
 
diff --git a/target/i386/tcg/tcg-cpu.c b/target/i386/tcg/tcg-cpu.c
index 7b8ec88eb9..ef75c35acd 100644
--- a/target/i386/tcg/tcg-cpu.c
+++ b/target/i386/tcg/tcg-cpu.c
@@ -180,7 +180,7 @@ const TCGCPUOps x86_tcg_ops = {
     .record_sigsegv = x86_cpu_record_sigsegv,
     .record_sigbus = x86_cpu_record_sigbus,
 #else
-    .tlb_fill = x86_cpu_tlb_fill,
+    .tlb_fill_align = x86_cpu_tlb_fill_align,
     .pointer_wrap = x86_pointer_wrap,
     .do_interrupt = x86_cpu_do_interrupt,
     .poll_during_halt = x86_cpu_poll_during_halt,
-- 
2.53.0


