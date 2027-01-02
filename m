Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C18606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aCG1gHb5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvZj-0000Np-Bp; Sat, 02 Jan 2027 04:38:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZP-0008Sy-BM
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:41 -0500
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvZN-0004PR-F5
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:38:39 -0500
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1bd2ee5cfbdso15161511c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882715; x=1799487515;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jtmuiTFKaRAH1c78ur3qDpfF7fKkmlWJyyOGySMQ6Pw=;
 b=aCG1gHb5LGyPKUooSMBj9AMiwXhLTbQ7NvL22ev2gqe3sW/o5JuqKZljpvdqp+HZrd
 8Z6fzQqHUSQN2sog6qDvZGIj9GJR1IQ20aOC3g6pHz3JhRzxrcNjmbAstdxq1HLcEq6U
 3JihkbV/pbE7varHdncO/LN1S3N9XLT93NFIJNn19KhjRbFX4yKCIssB9QvZ6b6nbnp8
 Tz/+BN1vIPV1ow/1rTdKQkbyUVs+2aHvj9McB8YWCEpjhYrUHPdZH202OzsiyKwxQFGn
 6ID+PbB3RQfKMs8NjtT1QXh6l0MsT+FVD4jac5T64RGhqR63s7pmN9M4dGcc9AVzkakX
 DyYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882715; x=1799487515;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jtmuiTFKaRAH1c78ur3qDpfF7fKkmlWJyyOGySMQ6Pw=;
 b=m6fXYMpcd9yTMv+rt+c60g59GXtf09pFi92obQfMjIkOq0syPAu2Fklo6zGhNvcoJ+
 WaPCIR0d3ZmVWrPTiPX6dERukyyejf+9Cp4CEqnQPWlf9MVZB3pwOq5TSLbhVV4Z2JJi
 Y5uFy+ZDQHyLAPLoz4L+roXG9SsRyzVwXmKLlW0z6NXMvGuB5CPGbDt9DUN2/atOUOWT
 5pJ9jhzujGrJ1gXQ7GPgDHpzZx+edT7hj/SHj+nicYwktCwe3srJAVzbihwxd+wza6TG
 mw6d+xDl3QauAy0/b/Tnlm8E/2SnCo44HKgwCa8ZBc2WXYuJAjxuzecE0diDHA+AruDz
 TA0A==
X-Gm-Message-State: AB4q+uE3wloa2KEMF+5CRq7Ivf2hIK8nGO5wpfyO40nsga5TkTHQrl/g
 IKT26qz3/LkdcNLnkehU5fVV+XWwbYjQyTws0n6RKiJnDPGXFabq5785+YdYfNNGxegAtjlGc8h
 EBZF0myI=
X-Gm-Gg: AZFdTZcRzCfHNg38GMAKJMLbXDSW4gln7cDuJWP5TsTujP+I1/vtMwAavQnU8OTMQQy
 u8RwAqXdgi/COBcKmSEaYTMUnrUmfbW3bUczpd+BtV/nLVu6F5dy/ZwFyGdLSwt/ds1g+qMgqrN
 T0TNrMrYvynUMc+2T03TDuylCXiuB6IRnb68uY15JR946iMtSv6y0XXix3P4629LppnxGIMwrNS
 jbIu//N505SvHvmBXBI70xr8q3FlZrrv/WSi61dU78V3+/V80ZAb1Hx0JLY/IM+784TAvlkOmP/
 /bC+ivO83qEWFkG4aYpKGgi0yGuljjcSpX8jnhDpyIrtn5GBxBIDLaVyGZg4Hpx+W683KuzCwou
 4E2d7KCjtBkHxqcwLS218vQzyf5u9JkSpp0CZ6UG7+v4p1C5Opbgvn2w8Y6AJRZ7b59L46ecrFO
 B7qBVgAK0R3rO9EsQh01yrIIMT5a5SLaMI7W1eCuAuahXGA+F5yd1Kb5aKFX55kwdGL+NhB+MJ/
 YlObR+DM0q0OOawEKfhtFN0Byi+yJW2y+MdSajQUY0KIVXYBa1G5WbdQ9kreTpekx7QH72vexf5
 hGDDvVDCrY9Fty4p9pmFeGYDT1Fas8YHXDp7a7Fkn1BnzT9ckn/1X4GZ
X-Received: by 2002:a05:7300:2302:b0:38a:c804:4572 with SMTP id
 5a478bee46e88-38b278d06ddmr50967262eec.10.1798882714598; 
 Sat, 02 Jan 2027 01:38:34 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d1d542840sm86998274eec.20.2027.01.02.01.38.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:38:34 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 68/88] accel/tcg: Drop TCGCPUOps.tlb_fill
Date: Sat,  2 Jan 2027 20:32:39 +1100
Message-ID: <20270102093259.2313570-69-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1230;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1230.google.com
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

Now that all targets have been converted to tlb_fill_align,
remove the tlb_fill hook.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/accel/tcg/cpu-ops.h | 10 ----------
 accel/tcg/cputlb.c          | 19 ++++---------------
 2 files changed, 4 insertions(+), 25 deletions(-)

diff --git a/include/accel/tcg/cpu-ops.h b/include/accel/tcg/cpu-ops.h
index 7e84fdaab1..421d4c5002 100644
--- a/include/accel/tcg/cpu-ops.h
+++ b/include/accel/tcg/cpu-ops.h
@@ -234,16 +234,6 @@ struct TCGCPUOps {
     bool (*tlb_fill_align)(CPUState *cpu, CPUTLBEntryFull *out, vaddr addr,
                            MMUAccessType access_type, int mmu_idx,
                            MemOp memop, int size, bool probe, uintptr_t ra);
-    /**
-     * @tlb_fill: Handle a softmmu tlb miss
-     *
-     * If the access is valid, call tlb_set_page and return true;
-     * if the access is invalid and probe is true, return false;
-     * otherwise raise an exception and do not return.
-     */
-    bool (*tlb_fill)(CPUState *cpu, vaddr address, int size,
-                     MMUAccessType access_type, int mmu_idx,
-                     bool probe, uintptr_t retaddr);
     /**
      * @pointer_wrap:
      *
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index eb71ff6ced..2cdf66f106 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -972,23 +972,12 @@ static bool tlb_fill_align(CPUState *cpu, vaddr addr, MMUAccessType type,
                            int mmu_idx, MemOp memop, int size,
                            bool probe, uintptr_t ra)
 {
-    const TCGCPUOps *ops = cpu->cc->tcg_ops;
     CPUTLBEntryFull full;
 
-    if (ops->tlb_fill_align) {
-        if (ops->tlb_fill_align(cpu, &full, addr, type, mmu_idx,
-                                memop, size, probe, ra)) {
-            tlb_set_page_full(cpu, mmu_idx, &full);
-            return true;
-        }
-    } else {
-        /* Legacy behaviour is alignment before paging. */
-        if (addr & ((1u << memop_alignment_bits(memop)) - 1)) {
-            ops->do_unaligned_access(cpu, addr, type, mmu_idx, ra);
-        }
-        if (ops->tlb_fill(cpu, addr, size, type, mmu_idx, probe, ra)) {
-            return true;
-        }
+    if (cpu->cc->tcg_ops->tlb_fill_align(cpu, &full, addr, type, mmu_idx,
+                                         memop, size, probe, ra)) {
+        tlb_set_page_full(cpu, mmu_idx, &full);
+        return true;
     }
     assert(probe);
     return false;
-- 
2.53.0


