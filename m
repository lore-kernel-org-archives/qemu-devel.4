Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE30606A684
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 09:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AjkRqRmg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjvcy-0008Dj-Pf; Sat, 02 Jan 2027 04:42:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvco-00084l-Ha
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:11 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjvcm-0007ax-Ow
 for qemu-devel@nongnu.org; Sat, 02 Jan 2027 04:42:10 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so21714090eec.0
 for <qemu-devel@nongnu.org>; Sat, 02 Jan 2027 01:42:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798882926; x=1799487726;
 darn=nongnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NMhdjdZFzqwXrqAg0nfb7fF/mYwvxoXPmXzC7vDYXYA=;
 b=AjkRqRmg+AcBLd0BTJsi5fL5HeqKxS8R++TzIkf1+HgCLHIzMtTt2zn3CcbVYultBo
 ofZ42VfkqyvAr4wJQjevdF2z4oUiFtx8/I6vavLyJVkxJpfWunxdocIr+o8qpddhxcWG
 rA6evLmrP901PCeS6IGK2JQMk2M1zKEI5GQE3wDTtTreuZj5LRCKCul5F5x0IbOwyhNb
 TQWePie3lIcn0EHz67WW6RFXoHL1sKKW1HPOZYfukl0NQFcA25LdQErgCZxlTO+sMFCM
 fE0BNrThNuW/DGOlQ9neoJbIQJhozlAyHjVVBEf8aejdcOIqajOjRG6SMWPpuuFKQ+LS
 4EaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798882926; x=1799487726;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NMhdjdZFzqwXrqAg0nfb7fF/mYwvxoXPmXzC7vDYXYA=;
 b=jjEnT9orXyvtZhmUPPw2Me/peji77BpPOeotebJUu87bKlQM8/C9M9WRjLXu0iWaTx
 dmAhunUHs81LANmx5ihFa9lyeifbPcTW7pRFDKurmSkyCuztFxEqsdL0oWrafbx3BX8s
 0USsCf8whAoizDDNcCU3+GPo5Rt5NJ2/nJldQ2Cd++HgeIFYdWjTCN+3+zsjzoiEBpsO
 MxFgWdbPxlJ2UQSvgh+fleVtTRZqrRaIa4YzJrEqlS4IeGTAGr0NU5Dt3KUQUvEvhIJU
 65p6KCThiwVtbfR5vBiWKOCwS0lzbv8qhR0hTiC0HjjTGzQvA+h60PAyISoJC3po/pFp
 gscA==
X-Gm-Message-State: AB4q+uE+yU2tWm5MkQd+9+GU2PJGalcavVFnUzNQfAMV+ZY/AHqgTgdS
 aFtb7JtttrgeVYeSoLSNVEZlSrscB1ccVgUPeG0M8t66ArCTsiFbEWMcekt3V9Yt7xq9BfD7vl/
 9TyjrED0=
X-Gm-Gg: AZFdTZcWFSjEqcvYXiLcxvA7sWyRyzb1deFJIYDydOHPz7hJc3gyAdqVaEgj9MF86IY
 o71TcCwx1hy0fC6I/Gz/jAJSJ8m5uIfDBKWFod9aeuReEpkb3wTEo6TGQGBvO9tKrcXF94hlud5
 lB7ur1CO9OhMf8U+l09gA2ig4I6Qnw7Er0e+gj05lSGAoSeMPuABEt9Aysi2gk8wlw3DZiaJVv8
 2aRz+qnAf08o1OYFIOW4EzRMqRiCqJMl1dlFmBOsBA2cacrDtXKw8rSxqmqEtJG1ZzN/QQiT/73
 s8x8VTFJYjNEvNnxZLpjb+0X47ucHfihWz1AlUaqZ7vx9zsD0yXSDFlM3xnXbLgWP0KvH+jOfWl
 lFMMJpT0Xo0c4NShg10mZ6gBF1SC18Q/iN9rqb46vFO4i+yqQ8AUOLGy/w0RIciZ8HmkkaRxrW1
 y9e4926yQlzdMGq8qLwd0KB+CKVrkeuvbpWhqlKSapXZpXZuGTaW3AQgvYPTB5zrafh7p3NfqLv
 jmC0q4dSHegYRY0Q1i1jE5jyQsAxq+DHV+262Zupt1WCtV2nAaVkiQK4UgKrELVZkqjq5AodM9w
 Z8716GCi7zMh8NDZqx7cbYPXkDXx2diNfYiXqjQ2f2332xn8idq6WfU=
X-Received: by 2002:a05:693c:2d92:b0:38d:67fe:f53f with SMTP id
 5a478bee46e88-38d67fef864mr19222340eec.25.1798882926353; 
 Sat, 02 Jan 2027 01:42:06 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm112030427eec.16.2027.01.02.01.42.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 02 Jan 2027 01:42:06 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH v4 81/88] target/arm: Provide exact page bounds from
 get_phys_addr_lpae
Date: Sat,  2 Jan 2027 20:32:52 +1100
Message-ID: <20270102093259.2313570-82-richard.henderson@linaro.com>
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
 target/arm/ptw.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index 4deb974b9e..8916d4997e 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -1963,7 +1963,7 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
     int32_t stride;
     int addrsize, inputsize, outputsize;
     uint64_t tcr = regime_tcr(env, mmu_idx);
-    int ap, prot;
+    int ap, prot, lg_page_size;
     uint32_t el = regime_el(mmu_idx);
     uint64_t descaddrmask;
     bool aarch64 = arm_el_is_aa64(env, el);
@@ -2247,21 +2247,6 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
         goto next_level;
     }
 
-    /*
-     * Block entry at level 1 or 2, or page entry at level 3.
-     * These are basically the same thing, although the number
-     * of bits we pull in from the vaddr varies. Note that although
-     * descaddrmask masks enough of the low bits of the descriptor
-     * to give a correct page or table address, the address field
-     * in a block descriptor is smaller; so we need to explicitly
-     * clear the lower bits here before ORing in the low vaddr bits.
-     *
-     * Afterward, descaddr is the final physical address.
-     */
-    page_size = (1ULL << ((stride * (4 - level)) + 3));
-    descaddr &= ~(hwaddr)(page_size - 1);
-    descaddr |= (address & (page_size - 1));
-
     if (likely(!ptw->in_debug)) {
         /* Check descriptor AF bit */
         if (!(descriptor & (1 << 10)) && !param.ha) {
@@ -2552,8 +2537,23 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
         result->cacheattrs.shareability = extract32(attrs, 8, 2);
     }
 
-    result->f.phys_addr = descaddr;
-    result->f.lg_page_size = ctz64(page_size);
+    /*
+     * Block entry at level 1 or 2, or page entry at level 3.
+     * These are basically the same thing, although the number
+     * of bits we pull in from the vaddr varies. Note that although
+     * descaddrmask masks enough of the low bits of the descriptor
+     * to give a correct page or table address, the address field
+     * in a block descriptor is smaller; so we need to explicitly
+     * clear the lower bits here.
+     * Afterward, descaddr is the final physical address.
+     */
+    lg_page_size = (stride * (4 - level)) + 3;
+    page_size = 1ULL << lg_page_size;
+
+    result->f.ftree.start = result->f.itree.start = address & ~(page_size - 1);
+    result->f.ftree.last = result->f.itree.last = address | (page_size - 1);
+    result->f.phys_addr = descaddr & ~(page_size - 1);
+    result->f.lg_page_size = lg_page_size;
     return true;
 
  do_translation_fault:
-- 
2.53.0


