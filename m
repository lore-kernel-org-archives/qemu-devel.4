Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CA9606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=A6siFnDk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUE-0002SS-Ta; Sat, 02 Jan 2027 04:33:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvU7-0002Ql-MP
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:12 -0500
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvU6-0000Lw-2D
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:11 -0500
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-1b589050416so6949232c88.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882387; x=1799487187;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CnfSuxyhSed1oFXnJRAcxajzE3ClGcbjS+EHFliIh9g=;
 b=A6siFnDkS9DmUtj1UmXHP/cGnEOtcko407QEmqXtuQ5htP9AO+fEnHOc9RzX/m8Q9O
 dBTgVwx1vxdmskbIkqHvFutuE997QnuQl5JjNNz9XLjKrMX5HXzlr8+NWzt80Lu6vs5F
 prCf2Z/iLS70FO2s3V+V4VAyxI9/bsyS3BCnghOPCbBLSOHkMJL5XF266JPKktWlCro+
 6OODqP1BGhrQCsMgU1fvcdjg/s95tiD5XWmy/1RTvYlOdcWvpl5oHJRNmAvx71fll+zS
 otlL33CcejQbhD/d7/5i8n7P1qobANVBUvLq72X1eJPUoHmdHMR3U7MKrBRQ6sUVz8zN
 fVzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882387; x=1799487187;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CnfSuxyhSed1oFXnJRAcxajzE3ClGcbjS+EHFliIh9g=;
 b=ARvvuQyg3jM0ZBbkoGClX1i2zhHiEosIxoneqgUnrlM6pWdBblja2oCC0OlbBTtd0O
 k8noKUVBXagTTlsGT6aCRmbhjWP3W+xiCOTIOxPCNna6bIO6S7oyCK+2pyjC6hT2Rk0v
 0pX5/60Y+VZ2qD1jG7UpAGT3rQwA/dFonbYcjA3Hz6QfpFY5D5uO+BG2u/E/R0WvmD7s
 LMrLXnH3EAFNgtryT4mHxKJQnvIsOmoiq2ZLUcA7qJbEBu/nIbnkwmL6gpNVwl6te7in
 BIpxsIHH1ef5nu8To1xjNbeZjYA/3l9sImJk/uENHl8XgpQjfh7K8ubxAcplbCq/CuVA
 s/Pg==
X-Gm-Message-State: AB4q+uFbfZeVwORel7p+4TGUWkFAyAlnHdcoaeu81dWiQe/gwJSXaXVe
 lnVCwrHqsBJCtBUPHoRdyF3MUQ3PpJsrhWHDoR59S1Q6+64V0bhYJFJNGDsF4fdmrhSsZb+fcs2
 yU0hIzfM=
X-Gm-Gg: AZFdTZcLslCp+qax2YKDWu4Oztxw9Omyznk29NVF3e3UibJS4xRNSdlOouvu2lz6VkQ
 zDCJjYolCsnamy1TOtxuwptqSN5COupEfsNmRENCqLTJgV1VE1TubhCYaeX1GdponlLEq/Sn/h6
 t0NWuZsWnbmTdYm6MhTde0rtVPSJJXXi+OFVv1S+ACudHME34i3rdF9Epn239DG+Txj8Z5A/fbT
 5VgHebiHBI2vhaUsNW28B0ZYIIRJVgKms3GAMX5qp9AYXaQAbdH4y+PiTNAdEPmzbyRR7h/bPML
 TNlwYm2lAN3OZQAewvqQBknMmCsbABs5uPe1tCuNjwyaseiSPSXJjXai1JaXRUhrj2I1YRI5AtJ
 hHpb94xKLp+6XMFwAP+gFqmGcu6O2nnEqSNg/SPeP4DsR5RR/nvRMF1BeNSIl0EgiPzOFR9zrLR
 d+emyutw6xrhx8q/baQ35NEbGCjI0y1B2WxrNM84sDvCsY3DsZNe8biFGsnqc9cFPAa1ZITYsob
 xiE8Cum4ao8Q6tUI7xqXAwTmzKbqTRwGdk133EjGVA2cZKCinbVDzMPdhv86IE9K5sb84PmIyG+
 0Q/yTYlqcAE7CP7SO6oF7+tT8vbZP5wSseUgzcn6wvXMwzeHlKiXBEg=
X-Received: by 2002:a05:7023:a4d:20b0:1c4:2ae0:8f05 with SMTP id
 a92af1059eb24-1c9b6d54afamr31423653c88.14.1798882387342; 
 Sat, 02 Jan 2027 01:33:07 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:07 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Murat Seker <m.seker@aol.com>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 01/88] accel/tcg: Skip clean MMU modes when resetting TLB
 dirty flags
Date: Sat,  2 Jan 2027 20:31:32 +1100
Message-ID: <20270102093259.2313570-2-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1236;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1236.google.com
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

From: Murat Seker <m.seker@aol.com>

tlb_reset_dirty() scans every MMU mode, including modes whose TLBs
contain no entries. These scans waste work while holding the TLB lock.

Use the dirty MMU bitmap to scan only modes that may contain entries.
A clear bit indicates an empty TLB, so skipping those modes preserves
the dirty flag reset behavior and reduces time spent under the lock.

Signed-off-by: Murat Seker <m.seker@aol.com>
Message-ID: <20261123031714.13166-1-m.seker@aol.com>
Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 10e846b673..58e62b1194 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -881,10 +881,13 @@ static inline void copy_tlb_helper_locked(CPUTLBEntry *d, const CPUTLBEntry *s)
  */
 void tlb_reset_dirty(CPUState *cpu, uintptr_t start, uintptr_t length)
 {
-    int mmu_idx;
-
     qemu_spin_lock(&cpu->neg.tlb.c.lock);
-    for (mmu_idx = 0; mmu_idx < NB_MMU_MODES; mmu_idx++) {
+    /*
+     * An mmu_idx that is clean in c.dirty has been flushed and holds no
+     * entries, so only the dirty ones need scanning.
+     */
+    for (MMUIdxMap work = cpu->neg.tlb.c.dirty; work != 0; work &= work - 1) {
+        int mmu_idx = ctz32(work);
         CPUTLBDesc *desc = &cpu->neg.tlb.d[mmu_idx];
         CPUTLBDescFast *fast = cpu_tlb_fast(cpu, mmu_idx);
         unsigned int n = tlb_n_entries(fast);
-- 
2.53.0


