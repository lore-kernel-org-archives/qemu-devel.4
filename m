Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BC2606A684
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EVKsFCri
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvaK-0002F1-DG; Sat, 02 Jan 2027 04:39:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZK-0008PY-3W
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:37 -0500
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZI-0003VM-8o
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:33 -0500
Received: by mail-dy1-x1333.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so17295733eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882708; x=1799487508;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CbzPYhcQOEx7xvPTbnGGTxqzqZ3G0fc3Y97Nfx96qg8=;
 b=EVKsFCri70aNKWewj6wHjkJte5ybtI9E5Hhs/25AamnwlyQxapb7o9LdpGKQNx/EhZ
 huk1FTLqniTIyT2UK65r7P3UthZ7pz+w1s3mr0baMJhPeCiRiSLa//5oFkcAg9CIkcbD
 9SBKLyiweeYlvrrYGe5tfX/ihWAtdm9CiqTY6BManPMCEHLnQ/lvvoMK2+FO9mAmZg3z
 RS3ESqY/jdBnlhhwagrLEJGL7Rd8RDqkpfKcUaAMivELFJUDt2FhdXUdQ/BAZN2Uq2ep
 kwlhgggHR24Cfzaex21tQZGgb/QGjAh/wlanLQf3ItrsKSIcex6K8lDvoYHAbe3uKM3U
 5G3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882708; x=1799487508;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CbzPYhcQOEx7xvPTbnGGTxqzqZ3G0fc3Y97Nfx96qg8=;
 b=0VlJT3dgp6AMO5E5Tzz3AvWs4h88YFrpXlPrbfiornE2EqrLcv3HP9CRkwpJftQscd
 YFSRYQObdukgZDBpvJVWiHs7LyOJNWvAx3vw/TYTK8vPZioCImhCYuNg97e5YZKsy5wq
 Ih1VGC6hzrJnX7YGrnwkmqSQr3cevVyiibmfHOMwVKfjnuU5Md9kQq8xzCs+pbS45/B6
 IJjTp+44P/aNRDoEqOYBdrpBHuexO3ru5k9nT+RyHRMyYTZpEhRRSaGSAvnvasfQKESh
 O+4Xlul+h++17BqTtg5R2ky5gd7A2/4/aubnixMrOTRbe7UXaCfYt5MuwzxE85nAwmKg
 /rgQ==
X-Gm-Message-State: AB4q+uHagkyRCfY+NEa53O68H5mIoBf5SnGc7wOPMmdsltAMTYZTlR3l
 Gy0OToEfYzKij/SotrWh4WfbIHk8u+DSy8Y5+6bCrrcrUgzy+UCnbkEcvEzMNwg5MkYW4RVqCyj
 RrYYEQ+4=
X-Gm-Gg: AZFdTZdJEmrArMb30AQtcDQXqO75gQ0cIj/nQTM7pRZHigJMLeZoyWct2MvRaRp/+2O
 rp3UE5WYDkNkRH+YBidRRmoS4qWgNq2ShWQRg1wGVB2wJbmFegeJWHBx/lqpxYrXFSFC2LHLW3v
 z8qrl2px5Uqa8suVEi9EFn5c7kRhtXolkk8qMkc0IyDsRJs3feymLj43yuwMvEHkXVKvz7m9Eh1
 3OQaJ/wtmV7ZIwfSM9NGn4tF1/YmeNBholwmXmJoH9L8mjVfNRhYzEDi4tWq16AXY7D1sD7g67g
 a2g4JCnMV0lHTFaoDlsxjdjZ91JQbNZURAlI3ggtBwUXWHiCMFx1t9uzRUVJxonqVt8aFxGdTxB
 rj+Kr5Xad3nueQ92WIR9AhQvZKb3QrnTPXIyZEXtGj92bOcLsgFWhQtcE1goKBhPrXZ4YI4JEP0
 G9c2M4BxdEblbQC5g4xfwywOA0Z+vLhgkV4mlT8xeqT7+c7lJ7a3+NaMk2j1FSTb+vGXmSvtcJV
 tZVMpHj0LARpRrFRNoUUL6MjbijnHlXMXTCq31QmEa5lf1ePiaGmnnV5BoW+id+Ov6AtfDrq49M
 YfCCC0O6OIapbDvP6kzpvex4lffdg7LaIxx4YfDjULrGUfa5rRkPebfMg+Bn3rgpqJwQ6QQde0z
 f
X-Received: by 2002:a05:7300:7256:b0:387:4e5c:397d with SMTP id
 5a478bee46e88-38b2787b77dmr50429403eec.11.1798882708283; 
 Sat, 02 Jan 2027 01:38:28 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:28 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 65/88] target/tricore: Drop stub get_physical_address
Date: Sat,  2 Jan 2027 20:32:36 +1100
Message-ID: <20270102093259.2313570-66-richard.henderson@linaro.com>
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

Drop the pretense at address translation.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/tricore/helper.c | 73 +++++------------------------------------
 1 file changed, 9 insertions(+), 64 deletions(-)

diff --git a/target/tricore/helper.c b/target/tricore/helper.c
index 9cc80b14c8..a9537ce201 100644
--- a/target/tricore/helper.c
+++ b/target/tricore/helper.c
@@ -27,83 +27,28 @@
 #include "fpu/softfloat-helpers.h"
 #include "qemu/qemu-print.h"
 
-enum {
-    TLBRET_DIRTY = -4,
-    TLBRET_INVALID = -3,
-    TLBRET_NOMATCH = -2,
-    TLBRET_BADADDR = -1,
-    TLBRET_MATCH = 0
-};
-
-static int get_physical_address(CPUTriCoreState *env, hwaddr *physical,
-                                int *prot, vaddr address,
-                                MMUAccessType access_type, int mmu_idx)
-{
-    int ret = TLBRET_MATCH;
-
-    *physical = address & 0xFFFFFFFF;
-    *prot = PAGE_READ | PAGE_WRITE | PAGE_EXEC;
-
-    return ret;
-}
-
 bool tricore_cpu_translate_for_debug(CPUState *cs, vaddr addr,
                                      TranslateForDebugResult *result)
 {
-    TriCoreCPU *cpu = TRICORE_CPU(cs);
-    hwaddr phys_addr;
-    int prot;
-    int mmu_idx = cpu_mmu_index(cs, false);
-
-    if (get_physical_address(&cpu->env, &phys_addr, &prot, addr,
-                             MMU_DATA_LOAD, mmu_idx)) {
-        return false;
-    }
-
+    /* Return the identity map */
     *result = (TranslateForDebugResult) {
-        .physaddr = phys_addr,
-        .lg_page_size = TARGET_PAGE_BITS,
+        .physaddr = addr,
+        .lg_page_size = 32,
         .attrs.debug = 1,
     };
     return true;
 }
 
-/* TODO: Add exception support */
-static void raise_mmu_exception(CPUTriCoreState *env, vaddr address,
-                                int rw, int tlb_error)
-{
-}
-
 bool tricore_cpu_tlb_fill(CPUState *cs, vaddr address, int size,
                           MMUAccessType rw, int mmu_idx,
                           bool probe, uintptr_t retaddr)
 {
-    CPUTriCoreState *env = cpu_env(cs);
-    hwaddr physical;
-    int prot;
-    int ret = 0;
-
-    rw &= 1;
-    ret = get_physical_address(env, &physical, &prot,
-                               address, rw, mmu_idx);
-
-    qemu_log_mask(CPU_LOG_MMU, "%s address=0x%" VADDR_PRIx " ret %d physical "
-                  HWADDR_FMT_plx " prot %d\n",
-                  __func__, address, ret, physical, prot);
-
-    if (ret == TLBRET_MATCH) {
-        tlb_set_page(cs, address & TARGET_PAGE_MASK,
-                     physical & TARGET_PAGE_MASK, prot | PAGE_EXEC,
-                     mmu_idx, TARGET_PAGE_SIZE);
-        return true;
-    } else {
-        assert(ret < 0);
-        if (probe) {
-            return false;
-        }
-        raise_mmu_exception(env, address, rw, ret);
-        cpu_loop_exit_restore(cs, retaddr);
-    }
+    /* Install the identity map */
+    tlb_set_page(cs, address & TARGET_PAGE_MASK,
+                 address & TARGET_PAGE_MASK,
+                 PAGE_READ | PAGE_WRITE | PAGE_EXEC,
+                 mmu_idx, TARGET_PAGE_SIZE);
+    return true;
 }
 
 void fpu_set_state(CPUTriCoreState *env)
-- 
2.53.0


