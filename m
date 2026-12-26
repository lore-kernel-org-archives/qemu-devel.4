Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A7BF606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=mJJYuOCy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTu5-0002wW-5f; Sat, 26 Dec 2026 10:41:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTu2-0002sC-FF; Sat, 26 Dec 2026 10:41:50 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTu0-0000Ly-J0; Sat, 26 Dec 2026 10:41:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798299551; bh=ltYyyGuLVcygQ+rns5ecsd10hMTE9eujYNVOLCEWGDc=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=mJJYuOCyXGjhe8Gknze60erPVwD8nyHOnItBJun/1oH9bq+7moPSVvXfcRGb3tJbu
 igSFz9K/kxUA7UZydO4bI7HHHTl+QFj/4ieRMv0OJUp3RO1oomUji2PHuUm1sY/4FT
 uBGg86WHmtftWdSxAKtz8mFkJpDwPwQ9vVNsiCD7Kh/ET3jtpSaa3GXkADTHAso9SK
 UHgq+LLhHIUF25ZNb36cAHJnotjy32sbYpqm2NjpWA5SXwGnvu9A5yKOuT62up3weu
 X74ywx51fLlNzXixc8J6gqs5qd9C2K3J5d/1Lxsoa3U03VJvwr4hmIgXEJbB6FchvT
 MxDplbjYlcOJA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 3E9B81F63B6;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: from gandalf.tls.msk.ru (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 3C3884802B0;
 Sat, 26 Dec 2026 18:39:11 +0300 (MSK)
Received: by gandalf.tls.msk.ru (Postfix, from userid 1000)
 id 9E44F107AD1; Sat, 26 Dec 2026 18:39:10 +0300 (MSK)
From: Michael Tokarev <mjt@tls.msk.ru>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Xudong Zhang <boxzxd@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, Michael Tokarev <mjt@tls.msk.ru>
Subject: [Stable-11.1.5 62/97] hw/intc/arm_gicv3: enforce Non-secure WI on
 GICD_INMIR and GICR_INMIR0
Date: Sat, 26 Dec 2026 18:38:10 +0300
Message-ID: <20261226153849.1140905-6-mjt@tls.msk.ru>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
References: <qemu-stable-11.1.5-20261226183742@cover.tls.msk.ru>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Xudong Zhang <boxzxd@gmail.com>

When GICD_CTLR.DS == 0, Non-secure writes to GICD_INMIR<n> and GICR_INMIR0
cleared Secure Group 0 / Secure Group 1 NMI bits instead of treating them as
WI. Mask Non-secure writes by Group 1 Non-secure bits per Arm IHI 0069H.b
§12.9.18 and §12.11.17.

Cc: qemu-stable@nongnu.org
Fixes: 44ed1e4b9a4d ("hw/intc/arm_gicv3: Implement GICD_INMIR")
Fixes: 7c79d98d2e4d ("hw/intc/arm_gicv3_redist: Implement GICR_INMIR0")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5094
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
Message-id: 20261203111104.3402089-1-boxzxd@gmail.com
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
(cherry picked from commit 49c20bb1d9113029c57b8b7924425ed79e0616d4)
Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>

diff --git a/hw/intc/arm_gicv3_dist.c b/hw/intc/arm_gicv3_dist.c
index a7d10ed9493..daf3836c0c7 100644
--- a/hw/intc/arm_gicv3_dist.c
+++ b/hw/intc/arm_gicv3_dist.c
@@ -103,12 +103,15 @@ static void gicd_write_bitmap_reg(GICv3State *s, MemTxAttrs attrs,
      * of its group.
      */
     int irq = offset * 8;
+    uint32_t mask;
+    uint32_t *ptr;
 
     if (irq < GIC_INTERNAL || irq >= s->num_irq) {
         return;
     }
-    val &= mask_group_and_nsacr(s, attrs, maskfn, irq);
-    *gic_bmp_ptr32(bmp, irq) = val;
+    mask = mask_group_and_nsacr(s, attrs, maskfn, irq);
+    ptr = gic_bmp_ptr32(bmp, irq);
+    *ptr = (*ptr & ~mask) | (val & mask);
     gicv3_update(s, irq, 32);
 }
 
diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
index 90b238fac0b..a35d4362dae 100644
--- a/hw/intc/arm_gicv3_redist.c
+++ b/hw/intc/arm_gicv3_redist.c
@@ -38,9 +38,9 @@ static int gicr_ns_access(GICv3CPUState *cs, int irq)
 static void gicr_write_bitmap_reg(GICv3CPUState *cs, MemTxAttrs attrs,
                                   uint32_t *reg, uint32_t val)
 {
-    /* Helper routine to implement writing to a "set" register */
-    val &= mask_group(cs, attrs);
-    *reg = val;
+    /* Helper routine to implement writing to a read/write bitmap register */
+    uint32_t mask = mask_group(cs, attrs);
+    *reg = (*reg & ~mask) | (val & mask);
     gicv3_redist_update(cs);
 }
 
-- 
2.47.3


