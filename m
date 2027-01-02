Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1BC606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:36:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iiGfu8iA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUH-0002TC-5Y; Sat, 02 Jan 2027 04:33:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvU8-0002R1-Ma
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:13 -0500
Received: from mail-dl1-x1230.google.com ([2607:f8b0:4864:20::1230])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvU7-0000XG-3O
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:12 -0500
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1b546061d58so648930c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882390; x=1799487190;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SeCFUyAXz3IRdomswRCJ3PjdBe7r8vYQDdrzwewzdiA=;
 b=iiGfu8iAny8wtxgbeGdIE8/Eyb3pJmKjDIkEJg5lRbnrh+dL6bACC8W5okiAGO7MZu
 qtq9+qfLhsKKmgoch02VM6yeHzQdaKd6pS2DBBitH35VxGtt301M9DOOg6r5MxBo7/UE
 mVOmg6slluZivGwwxZRq9z/jNFZSInPRYD7PW3D+RIOffQYIRn7Hr9nl8ypNXfIQpREj
 KJqkfBgBSvWJ7h028/ln9qyIIVYGx7ze3Pb3pIuPvcFVoA0Mo5Wj4K7FU/BwhrTL13bb
 UQFfxmR3iG+O4rscaHw6U9xdZUywxTQ1G6yxMpObvSrtWn6fM30kaP8UJ6v8vwXadIu8
 zYHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882390; x=1799487190;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SeCFUyAXz3IRdomswRCJ3PjdBe7r8vYQDdrzwewzdiA=;
 b=ep1JVJ6uCArFr1gvzi8JFcqMHHqtJTV5MtxBLirDGZO5/B1p6Wn5WFcVxAcdjrwB/y
 bIPRN1VULjkkTvTy8GVfwm5uFPDPQmBLeB8MU8OhS5+vjy6BdtS316surUvCEYbytBT4
 71wtmU+v8qPC3VXXMjS3MWwCk49KpIU9NNTy7fadckxjCyji0onDiJ0SV6Cqqtf6CUpb
 9pSIRb7Sa+ZraNx++bH5ylt447HQ5ELZbCM1+sN1mMb6Gs8kVaTwnzomfHTA30mIqHha
 l89yk6xS5I2WVBbTfMQohF/VV2hbSx8vedCe4XKl9U623PGmuQDPP3Tonv4UIYM2cpOI
 wUsQ==
X-Gm-Message-State: AB4q+uHzfQvtYEiLMhVHVKBSaZmf/PTo6pfWTEr8XWKlSpgZWehqZ89U
 pDNe4+CRVykVIHzkQClxAqnrPcPY1NoeB0NLCglYLtznjEYQ10hWLKXRDuszFWHUcS0qJliyogZ
 Q3q/yYsA=
X-Gm-Gg: AZFdTZfVRc2Dk5m/4jRioHVIcVXcy5/sitmxlGiV2R+CkxoO7JHNmIpK3b3zgI3aqNQ
 LJ8snpuWQsnWQVYDe4xnYYHTI4bAQ0LGUGlbYx3jL3QqOsf/TI0W/YvBzcJLrPBv4sAxTFh4Bma
 kqHjdYrxof7uy/sBkdp8bV2zOcUc+uo6/x1ATy4/qjCkuooYN79KmAHkZ+hlTrHGbGhIY0Foo9u
 6jeb2HfcxWpJioaYj8ktqED1+2BU3JqNv3ESVBz/h1vRRU4b0CKD/eS/O+l5CjMLU1Fjb3sYDIc
 lvSH9m1EDPWsc3OwEvZpyo9FJ3AicSh0w4UyqkFCqkTE8GR+BMNExnYGOoVGIP/LFOTvW6vW17k
 W7vUJsjKOJfEkS75VVmuGx1WK2ep7MIjLG9SWF9hgnHqJG4E55aCaE4BXtwic+rU4e6Ey+gV3hz
 3ttQlevkcyucoWyTTWhKgQb/8EOZXB+9wPh4dPW6JN7i47BFnZ4bLhFT4vt7POYVNk05FpGa3ju
 xD8bsIG8dCdNDWGuh7JRX9JkjYSA/FgC51yopHtPsruohH1AGzvj9Oby8G0JtPLXWrMnKW9WumU
 ydwI2NZ9gZwluoVBgRa7LgtvoN3BSX9hkp+esa3yJc0/ul/jZ/ZS8VU=
X-Received: by 2002:a05:701b:270e:b0:1b7:7a35:50b1 with SMTP id
 a92af1059eb24-1c9b94ddfbdmr31523936c88.29.1798882389487; 
 Sat, 02 Jan 2027 01:33:09 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:09 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 02/88] accel/tcg: Skip clean MMU modes when setting TLB
 dirty flags
Date: Sat,  2 Jan 2027 20:31:33 +1100
Message-ID: <20270102093259.2313570-3-richard.henderson@linaro.com>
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

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 58e62b1194..76f719bbec 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -919,19 +919,19 @@ static inline void tlb_set_dirty1_locked(CPUTLBEntry *tlb_entry,
    so that it is no longer dirty */
 static void tlb_set_dirty(CPUState *cpu, vaddr addr)
 {
-    int mmu_idx;
-
     assert_cpu_is_self_or_stopped(cpu);
 
     addr &= TARGET_PAGE_MASK;
     qemu_spin_lock(&cpu->neg.tlb.c.lock);
-    for (mmu_idx = 0; mmu_idx < NB_MMU_MODES; mmu_idx++) {
-        tlb_set_dirty1_locked(tlb_entry(cpu, mmu_idx, addr), addr);
-    }
+    /*
+     * An mmu_idx that is clean in c.dirty has been flushed and holds no
+     * entries, so only the dirty ones need scanning.
+     */
+    for (MMUIdxMap work = cpu->neg.tlb.c.dirty; work != 0; work &= work - 1) {
+        int mmu_idx = ctz32(work);
 
-    for (mmu_idx = 0; mmu_idx < NB_MMU_MODES; mmu_idx++) {
-        int k;
-        for (k = 0; k < CPU_VTLB_SIZE; k++) {
+        tlb_set_dirty1_locked(tlb_entry(cpu, mmu_idx, addr), addr);
+        for (int k = 0; k < CPU_VTLB_SIZE; k++) {
             tlb_set_dirty1_locked(&cpu->neg.tlb.d[mmu_idx].vtable[k], addr);
         }
     }
-- 
2.53.0


