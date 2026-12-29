Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47146606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=ocqR6sir
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifsG-0005iF-P7; Tue, 29 Dec 2026 17:40:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifs6-0005N1-UB
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:40:49 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifs3-0006XZ-9t
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:40:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798584041; bh=c61+H21LSGV3Sy7jd5/xAYU3Q8ueeQIXrWu3DRSa4+s=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=ocqR6sirUFSmlaWmlVgvKwIcBvncFJMba59fdAkTkzeBANf0r+xuClzBdcXHM4YN4
 314muAZUQfPIE365Sa8ZRymI6s0nW//NpE4jaMxgzPL5gzC7yICTR9RqoIbNNIbZyE
 LVIwobrR/kbvyO4pB/w0MTe51lcotEL+z4krgsIc=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:40:41 +0100 (CET)
X-EA-Auth: Wmjf1SFambBWC6QgT3UCWbk9fRDbIyPiC7ctFA/8Gzdp6Zw+2fVAPWsK6VofZ1wwCtIWN5lBe2Ik9Ao0TuTIwCoQFIwmhQLz
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 145/159] hw/dma/soc_dma: use own AddressSpace for DMA
Date: Tue, 29 Dec 2026 23:39:38 +0100
Message-ID: <20261229223945.22596-6-philmd@mailo.com>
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

Replace global address_space_memory with a private address space,
created from memory region passed in parameter, from omap_dma, which
originally comes from hw/arm/omap1.c.

Since none of the devices involved are qdev (no realize/unrealize step),
we never free this address space since there is no deinit step
implemented.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Message-ID: <20261216231232.85017-16-pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/dma/soc_dma.h |  4 +++-
 hw/dma/omap_dma.c        | 17 ++++++++++-------
 hw/dma/soc_dma.c         | 14 ++++++++------
 3 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/include/hw/dma/soc_dma.h b/include/hw/dma/soc_dma.h
index fdae7a29c2e0..dcb9b5c23af2 100644
--- a/include/hw/dma/soc_dma.h
+++ b/include/hw/dma/soc_dma.h
@@ -22,6 +22,7 @@
 #define HW_SOC_DMA_H
 
 #include "exec/hwaddr.h"
+#include "system/memory.h"
 
 struct soc_dma_s;
 struct soc_dma_ch_s;
@@ -72,6 +73,7 @@ struct soc_dma_s {
     soc_dma_transfer_t setup_fn;
     /* Set by soc_dma_init() for use by the DMA module.  */
     struct soc_dma_ch_s *ch;
+    AddressSpace as;
 };
 
 /* Call to activate or stop a DMA channel.  */
@@ -87,7 +89,7 @@ void soc_dma_ch_update(struct soc_dma_ch_s *ch);
 
 /* The SoC should call this when the DMA module is being reset.  */
 void soc_dma_reset(struct soc_dma_s *s);
-struct soc_dma_s *soc_dma_init(int n);
+struct soc_dma_s *soc_dma_init(int n, MemoryRegion *memory);
 
 void soc_dma_port_add_mem(struct soc_dma_s *dma,
                           hwaddr virt_base, size_t size);
diff --git a/hw/dma/omap_dma.c b/hw/dma/omap_dma.c
index 16575e73b78a..e157772fe878 100644
--- a/hw/dma/omap_dma.c
+++ b/hw/dma/omap_dma.c
@@ -23,7 +23,6 @@
 #include "hw/arm/omap.h"
 #include "hw/core/irq.h"
 #include "hw/dma/soc_dma.h"
-#include "system/physmem.h"
 
 struct omap_dma_channel_s {
     /* transfer data */
@@ -347,13 +346,17 @@ static void omap_dma_transfer_generic(struct soc_dma_ch_s *dma)
     do {
         /* Transfer a single element */
         /* FIXME: check the endianness */
-        if (!ch->constant_fill)
-            physical_memory_read(a->src, value, ch->data_type);
-        else
+        if (!ch->constant_fill) {
+            address_space_read(&dma->dma->as, a->src, MEMTXATTRS_UNSPECIFIED,
+                               value, ch->data_type);
+        } else {
             *(uint32_t *) value = ch->color;
+        }
 
-        if (!ch->transparent_copy || *(uint32_t *) value != ch->color)
-            physical_memory_write(a->dest, value, ch->data_type);
+        if (!ch->transparent_copy || *(uint32_t *) value != ch->color) {
+            address_space_write(&dma->dma->as, a->dest, MEMTXATTRS_UNSPECIFIED,
+                                value, ch->data_type);
+        }
 
         a->src += a->elem_delta[0];
         a->dest += a->elem_delta[1];
@@ -1110,7 +1113,7 @@ struct soc_dma_s *omap_dma_init(hwaddr base, qemu_irq *irqs,
     s->lcd_ch.mpu = mpu;
     s->chans = 9;
 
-    s->dma = soc_dma_init(9);
+    s->dma = soc_dma_init(9, sysmem);
     s->dma->freq = omap_clk_getrate(clk);
     s->dma->transfer_fn = omap_dma_transfer_generic;
     s->dma->setup_fn = omap_dma_transfer_setup;
diff --git a/hw/dma/soc_dma.c b/hw/dma/soc_dma.c
index 4feb22e6ea33..54aaba30b902 100644
--- a/hw/dma/soc_dma.c
+++ b/hw/dma/soc_dma.c
@@ -21,7 +21,6 @@
 #include "qemu/error-report.h"
 #include "qemu/timer.h"
 #include "qemu/log.h"
-#include "system/physmem.h"
 #include "hw/dma/soc_dma.h"
 
 static void transfer_mem2mem(struct soc_dma_ch_s *ch)
@@ -43,7 +42,8 @@ static void transfer_mem2mem(struct soc_dma_ch_s *ch)
     void *srcmem, *dstmem;
     hwaddr xferlen = 0;
 
-    srcmem = physical_memory_map(srcaddr, &srclen, false);
+    srcmem = address_space_map(&ch->dma->as, srcaddr, &srclen, false,
+                               MEMTXATTRS_UNSPECIFIED);
     if (!srcmem) {
         qemu_log_mask(LOG_GUEST_ERROR,
                       "soc_dma mem2mem transfer: could not map source; "
@@ -51,7 +51,8 @@ static void transfer_mem2mem(struct soc_dma_ch_s *ch)
         return;
     }
 
-    dstmem = physical_memory_map(dstaddr, &dstlen, true);
+    dstmem = address_space_map(&ch->dma->as, dstaddr, &dstlen, true,
+                               MEMTXATTRS_UNSPECIFIED);
     if (!dstmem) {
         qemu_log_mask(LOG_GUEST_ERROR,
                       "soc_dma mem2mem transfer: could not map destination; "
@@ -69,9 +70,9 @@ static void transfer_mem2mem(struct soc_dma_ch_s *ch)
 
     memmove(dstmem, srcmem, xferlen);
 
-    physical_memory_unmap(dstmem, dstlen, true, xferlen);
+    address_space_unmap(&ch->dma->as, dstmem, dstlen, true, xferlen);
 unmap_src:
-    physical_memory_unmap(srcmem, srclen, false, xferlen);
+    address_space_unmap(&ch->dma->as, srcmem, srclen, false, xferlen);
 }
 
 struct dma_s {
@@ -222,13 +223,14 @@ void soc_dma_reset(struct soc_dma_s *soc)
 }
 
 /* TODO: take a functional-clock argument */
-struct soc_dma_s *soc_dma_init(int n)
+struct soc_dma_s *soc_dma_init(int n, MemoryRegion *memory)
 {
     int i;
     struct dma_s *s = g_malloc0(sizeof(*s) + n * sizeof(*s->ch));
 
     s->chnum = n;
     s->soc.ch = s->ch;
+    address_space_init(&s->soc.as, memory, "soc-dma");
     for (i = 0; i < n; i ++) {
         s->ch[i].dma = &s->soc;
         s->ch[i].num = i;
-- 
2.55.0




