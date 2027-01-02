Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA40A606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f2C3Cg3i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvUm-0002hW-4q; Sat, 02 Jan 2027 04:33:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUk-0002h2-2v
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:50 -0500
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvUi-0004jn-E3
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:33:49 -0500
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1b7839816d1so14285753c88.1
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882427; x=1799487227;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L5DOJrPWPVOEn7pv0jvLx6vm8XrVafMS369saJOZlpg=;
 b=f2C3Cg3i/AJv99PtU1QUyixGV3VOiTUQ4VYpdGp8hyaRaMGu5kJfbX/fw5JjSE6NZw
 PHtX+sKTCKUD992xJR4A6T+Lww0QEIre6KoEmoNxF9j6zzphjJcPosNjU0XgBQQ7VyNx
 l4Hol9gWYy0n/R4Rmnx6HUsiFlkk+kOM9/z0HdN8sHkoWfD6v2olJH7JL9MsHvIM8j5h
 jk6Fxi0Q5HNS8NLMzk1/Hvp7slKtYZk/bJ3jAy/FL0FN22fbNTfcWTRk4ObzqehlwxZU
 zDKkUwZi1vYmHT4d8SaM76dcLIeWSLShohGKBeLXe5cy4V6lh6jL6a+rKTayOmtOnFy4
 puOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882427; x=1799487227;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L5DOJrPWPVOEn7pv0jvLx6vm8XrVafMS369saJOZlpg=;
 b=HDwelh9Z/9SIlenXvXug7Kxmh/LeTJvGYTtHdgBkHGw/NB2dVBSFs3F4cuuX+5Td9Q
 EWHea3wRKcbB6rLCzGHhOwvMkXt9YtZ+U6PPg3xEjK2qp0XDurkRN28cTjSsdxRgT96j
 xMzCUJS/i0DXQ3rzRbxGRRSe6+v1Z1NYHIAswxyffPMsEHMG3hjwZYbxiHjforVv9Gf6
 z31NCzNfl2LhfiHMcWYu39izOdFkoIdz9Oq4Z9I1zSTLWylg5jGbOWoWWkWnYK85U5TK
 PeixcJsmCvRzebV2YPRc/mCHFCyhb92V2xSKc7XeqazXtsu6s6bD9J94mnYGvtG7XbMU
 NPaQ==
X-Gm-Message-State: AB4q+uGkWuTZmHwREL6Xg1eDoDuOv7kgU0rKJYMhBMOG85h5131Lynzc
 rTVCOUoIt/uSekS3+gtBXduNS85KpMlTGRGr6giS/1NxyiuqoigOzty3nFe0ZLXZMjViytaH2oY
 FfP3gNyg=
X-Gm-Gg: AZFdTZcfX3+9jTIGYSKpi8lDbOJUdogXoxxhSKmc5SiEJexzU1Tw2S4/SPpE+1WZlh/
 i3ztb/MLsAlvVOc0bYTaQYLGLRV/5G8P0eaDoP5k0IhPnyY2O1gtOQ3V6Co6ZP8AnEyKHPHy3By
 UlFGvmLmYD+O3F+o46G6HmyDZiP3fG8kUUQ91yyF9ysF3dHqHZOZpvgNDdasSvW0DkNUDmyE9BZ
 2Jk2VnzmbZN3OQXKG6AYlaRRHyKq1bYLungJ7gVJDE4hjdLE3epehFDDTKkZYChBpU4Sm7NN283
 q7yBN2nVhb59a62GwDe3jQje1+nKYcDecSi7wWEjXynFBXVzDo6VMqWOgcqdBjs8jdXOyF4/Fjw
 7Uz0lc8LTWiHiCS+UGIbuqd2r5RBcpdWOJDkYG785WmZxGj8SzyQvn5dMBZbqJG1toVaRsYRAA6
 S9UiVXvXVxIk1Ms4cfAA7t9as/pVjYYcu71cNRkVxntPFG1Hi0mk9jwyG+eJpJRysRMlbv/2qd+
 2tDwsvWJCHyFRVqQ+y0PY9l+IJw21POT5I+ueUS3mmTpASYQJg4pX8c3yT8lJ+G6vgCzmTpbqeK
 Fxi80Iy+b0VPs2zr8TOBpNHutq2aGofVJZYZQDyE7kS+CXJYXBgt4vBaj4FaucrvDQzHrf4Nmxt
 q
X-Received: by 2002:a05:701a:cc4f:20b0:166:b307:5855 with SMTP id
 a92af1059eb24-1c9adab7401mr34222351c88.0.1798882426868; 
 Sat, 02 Jan 2027 01:33:46 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f8c886csm132350355c88.10.2027.01.02.01.33.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:33:46 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 19/88] accel/tcg: Rework tlbdesc_flush_vtlb_page_mask_locked
Date: Sat,  2 Jan 2027 20:31:50 +1100
Message-ID: <20270102093259.2313570-20-richard.henderson@linaro.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102093259.2313570-1-richard.henderson@linaro.com>
References: <20270102093259.2313570-1-richard.henderson@linaro.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122d;
 envelope-from=richard.henderson@linaro.com; helo=mail-dl1-x122d.google.com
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

Rename from tlb_flush_vtlb_page_mask_locked.
Pass CPUTLBDesc instead of CPUState and mmu_idx.
Drop tlb_flush_vtlb_page_locked and make callers pass mask.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 accel/tcg/cputlb.c | 23 ++++++-----------------
 1 file changed, 6 insertions(+), 17 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 66f8e37a4f..16d348e04d 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -481,25 +481,14 @@ static inline bool tlb_flush_entry_locked(CPUTLBEntry *tlb_entry, vaddr page)
 }
 
 /* Called with tlb_c.lock held */
-static void tlb_flush_vtlb_page_mask_locked(CPUState *cpu, int mmu_idx,
-                                            vaddr page,
-                                            vaddr mask)
+static void tlbdesc_flush_vtlb_page_mask_locked(CPUTLBDesc *d, vaddr page,
+                                                vaddr mask)
 {
-    CPUTLBDesc *d = &cpu->neg.tlb.d[mmu_idx];
-    int k;
-
-    assert_cpu_is_self_or_stopped(cpu);
-    for (k = 0; k < CPU_VTLB_SIZE; k++) {
+    for (int k = 0; k < CPU_VTLB_SIZE; k++) {
         tlb_flush_entry_mask_locked(&d->vtable[k], page, mask);
     }
 }
 
-static inline void tlb_flush_vtlb_page_locked(CPUState *cpu, int mmu_idx,
-                                              vaddr page)
-{
-    tlb_flush_vtlb_page_mask_locked(cpu, mmu_idx, page, -1);
-}
-
 /* Return true if the entire tlb was flushed. */
 static bool tlb_flush_page_locked(CPUState *cpu, int midx, vaddr page)
 {
@@ -514,7 +503,7 @@ static bool tlb_flush_page_locked(CPUState *cpu, int midx, vaddr page)
     if (tlb_flush_entry_locked(tlb_entry(cpu, midx, page), page)) {
         tlb_n_used_entries_dec(cpu, midx);
     }
-    tlb_flush_vtlb_page_locked(cpu, midx, page);
+    tlbdesc_flush_vtlb_page_mask_locked(&cpu->neg.tlb.d[midx], page, -1);
     return false;
 }
 
@@ -701,7 +690,7 @@ static bool tlb_flush_range_locked(CPUState *cpu, int midx,
         if (tlb_flush_entry_mask_locked(entry, page, mask)) {
             tlb_n_used_entries_dec(cpu, midx);
         }
-        tlb_flush_vtlb_page_mask_locked(cpu, midx, page, mask);
+        tlbdesc_flush_vtlb_page_mask_locked(d, page, mask);
     }
     return false;
 }
@@ -1118,7 +1107,7 @@ void tlb_set_page_full(CPUState *cpu, int mmu_idx,
     tlb->c.dirty |= 1 << mmu_idx;
 
     /* Make sure there's no cached translation for the new page.  */
-    tlb_flush_vtlb_page_locked(cpu, mmu_idx, addr_page);
+    tlbdesc_flush_vtlb_page_mask_locked(desc, addr_page, -1);
 
     /*
      * Only evict the old entry to the victim tlb if it's for a
-- 
2.53.0


