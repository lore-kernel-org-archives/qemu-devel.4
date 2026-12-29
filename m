Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E76606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=K5yLzULY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifrs-0004ns-9g; Tue, 29 Dec 2026 17:40:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifrk-0004k4-4i
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:40:24 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifrh-000209-5o
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:40:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798584019; bh=bH35kHJOyGUYxTBloBDM/+Yn1Ngxw92lfIK0svFmcS4=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=K5yLzULYdgTYWjMDe9TXynTijHANdbkQ4/hc6JxRkaNKesOnRqrHsM4OsD1eRAsbU
 UvaCbmb6hbgLGjeOPmNMB/nGoNGofEMadKXfg0bMsp6J0RGixprIZTz8KjfzBeGTGM
 glL9MH+BH9e7LrQj87Rddi9gscb52pSHF5H1E0Ew=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:40:19 +0100 (CET)
X-EA-Auth: re+yXw13QdpWBMyvuUDFVAu/7PyA5dhYBR5rs8oLXz3iCg6leUqFJyGZlgawxXGRaHa2/6oMUic9Yrs/KSnv9V7dxSzfBAcs
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 143/159] hw/dma/rc4030: rename the rc4030_dma typedef to
 Rc4030Dma
Date: Tue, 29 Dec 2026 23:39:36 +0100
Message-ID: <20261229223945.22596-4-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

Mostly a patch to satisfy checkpatch which is not happy to see
rc4030_dma ** in next commit. Rename this typedef using the existing
CamelCase convention.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Message-ID: <20261216231232.85017-14-pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/mips/mips.h |  4 ++--
 hw/dma/rc4030.c        | 12 ++++++------
 hw/mips/jazz.c         |  2 +-
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/include/hw/mips/mips.h b/include/hw/mips/mips.h
index 1f3672ba5f54..6b6ad8fb9b00 100644
--- a/include/hw/mips/mips.h
+++ b/include/hw/mips/mips.h
@@ -13,10 +13,10 @@
 PCIBus *bonito_init(qemu_irq *pic);
 
 /* rc4030.c */
-typedef struct rc4030DMAState *rc4030_dma;
+typedef struct rc4030DMAState *Rc4030Dma;
 void rc4030_dma_read(void *dma, uint8_t *buf, int len);
 void rc4030_dma_write(void *dma, uint8_t *buf, int len);
 
-DeviceState *rc4030_init(rc4030_dma **dmas, IOMMUMemoryRegion **dma_mr);
+DeviceState *rc4030_init(Rc4030Dma **dmas, IOMMUMemoryRegion **dma_mr);
 
 #endif
diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
index 3808b7e005c5..a82a269e33b6 100644
--- a/hw/dma/rc4030.c
+++ b/hw/dma/rc4030.c
@@ -633,23 +633,23 @@ struct rc4030DMAState {
 
 void rc4030_dma_read(void *dma, uint8_t *buf, int len)
 {
-    rc4030_dma s = dma;
+    Rc4030Dma s = dma;
     rc4030_do_dma(s->opaque, s->n, buf, len, false);
 }
 
 void rc4030_dma_write(void *dma, uint8_t *buf, int len)
 {
-    rc4030_dma s = dma;
+    Rc4030Dma s = dma;
     rc4030_do_dma(s->opaque, s->n, buf, len, true);
 }
 
-static rc4030_dma *rc4030_allocate_dmas(void *opaque, int n)
+static Rc4030Dma *rc4030_allocate_dmas(void *opaque, int n)
 {
-    rc4030_dma *s;
+    Rc4030Dma *s;
     struct rc4030DMAState *p;
     int i;
 
-    s = g_new0(rc4030_dma, n);
+    s = g_new0(Rc4030Dma, n);
     p = g_new0(struct rc4030DMAState, n);
     for (i = 0; i < n; i++) {
         p->opaque = opaque;
@@ -746,7 +746,7 @@ static void rc4030_register_types(void)
 
 type_init(rc4030_register_types)
 
-DeviceState *rc4030_init(rc4030_dma **dmas, IOMMUMemoryRegion **dma_mr)
+DeviceState *rc4030_init(Rc4030Dma **dmas, IOMMUMemoryRegion **dma_mr)
 {
     DeviceState *dev;
 
diff --git a/hw/mips/jazz.c b/hw/mips/jazz.c
index ea9fa4567f6f..bde5865875c1 100644
--- a/hw/mips/jazz.c
+++ b/hw/mips/jazz.c
@@ -172,7 +172,7 @@ static void mips_jazz_init(MachineState *machine,
     MIPSCPUClass *mcc;
     CPUMIPSState *env;
     qemu_irq *i8259;
-    rc4030_dma *dmas;
+    Rc4030Dma *dmas;
     IOMMUMemoryRegion *rc4030_dma_mr;
     MemoryRegion *isa_mem = g_new(MemoryRegion, 1);
     MemoryRegion *isa_io = g_new(MemoryRegion, 1);
-- 
2.55.0




