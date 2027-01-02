Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245FD606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:33:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TRqsotVa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUJ-0002TH-5C; Sat, 02 Jan 2027 04:33:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUA-0002RQ-Vj
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:16 -0500
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvU9-0000j9-BQ
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:14 -0500
Received: by mail-dl1-x1229.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so12365607c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882392; x=1799487192;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Vneh2uZqjn5zHdgVUaN5Rg53DLsiIUFHp997cZEK7v8=;
 b=TRqsotVa80b/Tmu5Fg/RwU7vTE71PgeiX/zq90aNZWeb1NtbL8m20g9HSEIGVHqK7T
 16lfmgA3TXCboPrCBfcPqXJb9TqVIvYWsp2YY0SFdlmdg7fbkrOnmgF+VNdDc4MKAwii
 UR2TjdEscRuVyuHka4n1OYprOhqk3kA2+aL3mzixkU10Da6zg0JnoD0d1nBQN6etzQFs
 PeOXCsvDEJ4ehitX5WwwpFo6tCZiMC04gGp7l6lNJEFXouG3H07xWb5qLuqzqvR+EuYZ
 QLMq+nKDK0443KDdLO4gVags4b2ezhlpAvPPhjWEkQXinwHIjZXkysuGPWclv39RakJU
 4wiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882392; x=1799487192;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vneh2uZqjn5zHdgVUaN5Rg53DLsiIUFHp997cZEK7v8=;
 b=e18pK9okREAeiNdQECxQTFvlyJ+WCXN90GFuiBcrxYlmb0JHyctdQ3ReAub3hcVrMy
 DxGyVCBtnWf1XKwhXq36NFoTL3SHDMwskavZJucmDOMbg2cR5H+d4jMEn0l6OqqY/sh/
 Y5TX+4R0srOpU8HOlpE69Ln0v6dY5t3nQ7ODlYft4Xy+q28c/XBseLpY11Bfrnu0VEnp
 THTMlncAOO57HhtRq1jzMBVfHB8pvGNciHzDXj8nEzowcxg5jqq5iLccIqXOc0ELDQV4
 MphKcjh64d/HnQZagLz4+XBI+C/qxfvgEsDV+Yrp/q1jHUhjUWIes+VIhMonQ5khmwx6
 em2g==
X-Gm-Message-State: AB4q+uGMDZt5EB1s7XRNanw+P9NbzeUcClPyb0lLmrYXMR1O4b051aHA
 LNOykWxNgFC7Oij2E+ixG9itnTod0/MQJI+YvZExlMxL4cdG/yQ1al/7s1Z/rkGDi2jCNRENKgi
 r23rNhMo=
X-Gm-Gg: AZFdTZfPKZSezVMB1kp+TdPJo1XeX+GgSKKKfQc962K3jWiJgW84wt19evP+0GIKBY6
 J8cz5SIWHbTIj5FNJefQVerxyA3Un+tfPy8U8jCKMueSx8cQEY0HHDWbfVgd7YLjKvTEg/bQu3U
 bOLKzDvIcZAAdml1YKeV9663HskTn/N6KAbNLqvul7wAZjNj05xf2G3e/M13BV3f83bJEH87IIi
 2qSihRBk//WBfXdO/tx3FXN3qrLJPIb9+s+tPa9nyaPUgDa6BM9hpmEvaSihU7FZoFc6NtB1b0e
 UA8BS6kcCerVgMWV6yzlCveRAtUzPw9zeksn7o1wewnE/MIM0S5aB+S24pdhHc12p1SM7XQFCrT
 i8diG2vw29XSEI4XCEJdjE0/+9i/KcCjttPboIXXQtasiStrIOIKBzUm3ni846L5F6QCuVWu0gV
 pUIbis8qDzmuhg0nRiOTi3Nb+ool1FRvDJdx5QS+t0Rg7tmyVKWebJ6+XhJZ92yY/B3EHMIPfSB
 c8Bud0ZrGEmpiI9WTvj8Mjx5dv+thPO0MkvHBLxSTRp9lD/qtDJcykfsnL6wN2JZ3TVfN9tvnex
 xYXsRMpw6Gud7gCF6J5JLjA4ZpXO0zNKHlBph8wWthm56XdXDdCddB4=
X-Received: by 2002:a05:7023:a4b:20b0:1bc:fe0f:9699 with SMTP id
 a92af1059eb24-1c9b98bd903mr32904746c88.23.1798882391725; 
 Sat, 02 Jan 2027 01:33:11 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:11 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 03/88] accel/tcg: Skip clean MMU modes when flushing tlb
 entries
Date: Sat,  2 Jan 2027 20:31:34 +1100
Message-ID: <20270102093259.2313570-4-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1229;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x1229.google.com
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
 accel/tcg/cputlb.c | 24 +++++++++++++-----------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 76f719bbec..0f4d6188d1 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -501,16 +501,17 @@ static void tlb_flush_page_by_mmuidx_async_0(CPUState *cpu,
                                              vaddr addr,
                                              MMUIdxMap idxmap)
 {
-    int mmu_idx;
     bool flush_all = false;
 
     assert_cpu_is_self_or_stopped(cpu);
 
     qemu_spin_lock(&cpu->neg.tlb.c.lock);
-    for (mmu_idx = 0; mmu_idx < NB_MMU_MODES; mmu_idx++) {
-        if ((idxmap >> mmu_idx) & 1) {
-            flush_all |= tlb_flush_page_locked(cpu, mmu_idx, addr);
-        }
+    /*
+     * An mmu_idx that is clean in c.dirty has been flushed and holds no
+     * entries, so only the dirty ones need scanning.
+     */
+    for (MMUIdxMap w = idxmap & cpu->neg.tlb.c.dirty; w != 0; w &= w - 1) {
+        flush_all |= tlb_flush_page_locked(cpu, ctz32(w), addr);
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 
@@ -686,16 +687,17 @@ static void tlb_flush_range_by_mmuidx_async_0(CPUState *cpu,
                                               TLBFlushRangeData d)
 {
     bool flush_all = false;
-    int mmu_idx;
 
     assert_cpu_is_self_or_stopped(cpu);
 
     qemu_spin_lock(&cpu->neg.tlb.c.lock);
-    for (mmu_idx = 0; mmu_idx < NB_MMU_MODES; mmu_idx++) {
-        if ((d.idxmap >> mmu_idx) & 1) {
-            flush_all |= tlb_flush_range_locked(cpu, mmu_idx, d.addr,
-                                                d.len, d.bits);
-        }
+    /*
+     * An mmu_idx that is clean in c.dirty has been flushed and holds no
+     * entries, so only the dirty ones need scanning.
+     */
+    for (MMUIdxMap w = d.idxmap & cpu->neg.tlb.c.dirty; w != 0; w &= w - 1) {
+        flush_all |= tlb_flush_range_locked(cpu, ctz32(w), d.addr,
+                                            d.len, d.bits);
     }
     qemu_spin_unlock(&cpu->neg.tlb.c.lock);
 
-- 
2.53.0


