Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62A4606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WuBKpwQp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUs-0002od-Ce; Sat, 02 Jan 2027 04:33:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUq-0002iV-Az
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:56 -0500
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUo-0005lI-P7
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:56 -0500
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1d6231bbce7so1186980c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882433; x=1799487233;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ek0rIMWKkHGO4iBwqPbfzbwqDieiqVDbCCAHgn9vDiY=;
 b=WuBKpwQpibphROQCJvKbYnR4cqZdTjGQQf124XRVB71lf+2k6zh4jaMyH0UvMRl7V2
 8aa4bfR0J9EXwS0ssPlfGtjQiy2EV/j7w8XAyjQ75Dj7CHRjIv47dtMz0WXH7FrHobA5
 6nBYuVEMWQsJm4VTn4cukDpW4/0d1ClPxf/AQmmRwMLQ6hK96BX35mNcLIlMr9D5IOEE
 tnNyZLo6dPJ43YQMU2wLvnkRLnci6yNglbVp+gZwjZCvkAwTB9F1FYDZykDJ+DG/cRBq
 lwUtx2p4ZcEdn6ZA/9+kCTI3RV3fc58spB/21djvf3G8zy2ELT6G6msIe6A7E4rHHJ+X
 ejKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882433; x=1799487233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ek0rIMWKkHGO4iBwqPbfzbwqDieiqVDbCCAHgn9vDiY=;
 b=zXTpR5JZvBRqh38/eMmmZ8A4WRceIy1S/iolht+/BgfuFi4xCNxkVMX5SD1rSY4gBY
 KC3pKTjw5H1SQj3TRUG0IlPUeJ9O5ofeAznTNIyWxKDedWdXr9TTViuFFzVYFOoiB7Je
 WvaHCKttJjqvG/bDShk7F2rcFe/DjsBazdUSvu+2QSbGs24vkLWBH5UncMnSuf0tFODG
 EYs5pigjGbi8N4YsIkUhnf583blWVseF3m2CpaG3EtleVujUd3rct3ukVktPsEWKt7Ao
 2FH8dBo4K1NgP0rweOawwRkjqwysoiP5CDsdHcche0X8jJuKBH/B4xWQy918styMMmQE
 pTqA==
X-Gm-Message-State: AB4q+uGBOrWfVn0F2OWg5r3IqfOZetDxUGVY99UtmKh27zyF/cRM/gx1
 lWr4mC7OEQQgkfiuIQ/Q4p0SmgXYegUj4bfAW5yEzAOq3wyqdGmajQYC0AvSjYVFxf8BYb8ZWRU
 XetP+bXM=
X-Gm-Gg: AZFdTZc4kyWmKo8isol1QZjQ4JVzcOz9bFSthbsTOGh9v6uIYUuifMOiWhujLli3UoM
 ENkp5dDtYmg9FLbwymgJ/xPiPx87OINoKBPkSTz0ja1Edsog7sXvHdIBEHvNsQakF4R1QFZ7FCD
 2P4A6kMFXdrR8+WC0QMLNlrH5szgaDJeOGk9aFJkLcxXOnu8/zqk9FbM4orIkp/o8eH0GlayG/R
 5jpWqkfepYoe8YNeXWAmGQGgG3+oCbzwmdhtVia/mJSHLW97OyFV/KZzik1oTn3wBycCQD7qDiP
 hFiImGUawhZ5MXfhlKma7VoH5M+9UqtnXctUvwTUgdma+3RJQ9w0c7zSFAhgP9+YDM66cbFS1kH
 /7F4ToCCsz7ADxKbBYi8gIrXlpJDlbfnuzCCoju2NVcY8DJXrxHYcqk09laakxrsjlrDiQJZ0JA
 RzYJc94u10Q7lqmgcDqsH1F+cZATy7DRtvVMl/aYEvElXQFDCeQRpyWa6QbSmfuaWjx1wrUbXwz
 Vu319eceTXTa5cn01gOTySuUuu/gvF84uc6rITVKNYdplFRasd9BpSlLgsmM2bbCdIEEqdCO51r
 mS6m2DD8Spm1WBdZxvqUHgwwVi9Pv12AWWzig6DlwdDFD8xrPAtan6s=
X-Received: by 2002:a05:701a:cc8b:20b0:1b6:2db5:7882 with SMTP id
 a92af1059eb24-1c9b74152abmr34498886c88.9.1798882433212; 
 Sat, 02 Jan 2027 01:33:53 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:52 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 22/88] accel/tcg: Split out tlbfast_mmu_flush_locked
Date: Sat,  2 Jan 2027 20:31:53 +1100
Message-ID: <20270102093259.2313570-23-richard.henderson@linaro.com>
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

Use it in tlb_mmu_init, where the interval tree is already zeroed.
Move interval tree freeing to tlb_flush_one_mmuidx_locked.
Remove tlb_mmu_flush_locked.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 1e2a69f2ff..096bb2d132 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -275,7 +275,7 @@ static CPUTLBEntryFull *itree_lookup_addr(CPUTLBDesc *desc, vaddr addr)
     return itree_lookup_range(desc, addr, addr);
 }
 
-static void tlb_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
+static void tlbfast_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
 {
     desc->n_used_entries = 0;
     desc->large_page_addr = -1;
@@ -287,8 +287,6 @@ static void tlb_mmu_flush_locked(CPUTLBDesc *desc, CPUTLBDescFast *fast)
     for (size_t i = 0, n = CPU_VTLB_SIZE; i < n; ++i) {
         desc->vtable[i] = EMPTY_FASTTLB;
     }
-    interval_tree_free_nodes(&desc->iroot, offsetof(CPUTLBEntryFull, itree));
-    memset(&desc->froot, 0, sizeof(desc->froot));
 }
 
 static void tlb_flush_one_mmuidx_locked(CPUState *cpu, int mmu_idx,
@@ -298,7 +296,10 @@ static void tlb_flush_one_mmuidx_locked(CPUState *cpu, int mmu_idx,
     CPUTLBDescFast *fast = cpu_tlb_fast(cpu, mmu_idx);
 
     tlb_mmu_resize_locked(desc, fast, now);
-    tlb_mmu_flush_locked(desc, fast);
+    tlbfast_mmu_flush_locked(desc, fast);
+
+    interval_tree_free_nodes(&desc->iroot, offsetof(CPUTLBEntryFull, itree));
+    memset(&desc->froot, 0, sizeof(desc->froot));
 }
 
 static void tlb_mmu_init(CPUTLBDesc *desc, CPUTLBDescFast *fast, int64_t now)
@@ -310,9 +311,9 @@ static void tlb_mmu_init(CPUTLBDesc *desc, CPUTLBDescFast *fast, int64_t now)
     fast->mask = (n_entries - 1) << CPU_TLB_ENTRY_BITS;
     fast->table = g_new(CPUTLBEntry, n_entries);
     desc->fulltlb = g_new(CPUTLBEntryFull, n_entries);
+    tlbfast_mmu_flush_locked(desc, fast);
     memset(&desc->iroot, 0, sizeof(desc->iroot));
     memset(&desc->froot, 0, sizeof(desc->froot));
-    tlb_mmu_flush_locked(desc, fast);
 }
 
 static inline void tlb_n_used_entries_inc(CPUState *cpu, uintptr_t mmu_idx)
-- 
2.53.0


