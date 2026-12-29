Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14218606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=BWAmFnyt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifCx-0007Ms-0v; Tue, 29 Dec 2026 16:58:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifCe-00079q-By
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:57:58 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifCa-0008Fq-QH
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:57:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798581470; bh=OeAneqWTKHmftyh4NIr2dTxufgc5eY5PI31bxZYo5NU=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=BWAmFnytc6FLbQmb6MpJD4FbGtH/foS0pQIOie0MutA5V5InTkxSLooF6WUxzVQzq
 iOnoV/c8Awwf8I9inXX44NxTQpc+GWw9SfJBn/tAEMGQwjtosLFoLr9NgV9DUc2o9E
 Th8CZG37xqpqEco/N+KmgjEh9kVxuQp8RhXYQpe4=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:57:50 +0100 (CET)
X-EA-Auth: ipHgYYddCLgBioKd+dPR6KLscsTVQZpVOVYzHocl1LYvVHgtRCr76JNAScQBzx/dOO8NQUMxdX0d80s9MVC/S/DQYIeeHw2p
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 128/159] hw/dma/k230_gsdma: use own AddressSpace for DMA
Date: Tue, 29 Dec 2026 22:56:19 +0100
Message-ID: <20261229215622.10048-9-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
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
created from system memory.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Message-ID: <20261216231232.85017-2-pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/dma/k230_gsdma.h |  1 +
 hw/dma/k230_gsdma.c         | 29 ++++++++++++++++++++---------
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/include/hw/dma/k230_gsdma.h b/include/hw/dma/k230_gsdma.h
index 629cce29f825..c6f90dfff637 100644
--- a/include/hw/dma/k230_gsdma.h
+++ b/include/hw/dma/k230_gsdma.h
@@ -115,6 +115,7 @@ struct K230GSDMAState {
     SysBusDevice parent_obj;
 
     MemoryRegion iomem;
+    AddressSpace dma_as;
     qemu_irq irq;
     qemu_irq handshake_out[K230_GSDMA_NUM_GPIOS_OUT];
 
diff --git a/hw/dma/k230_gsdma.c b/hw/dma/k230_gsdma.c
index bd6db9e64d29..27e0f464945c 100644
--- a/hw/dma/k230_gsdma.c
+++ b/hw/dma/k230_gsdma.c
@@ -30,9 +30,10 @@ static bool k230_gsdma_decomp_enabled(K230GSDMAState *s)
     return !!(s->channels[0].cfg & K230_GSDMA_CH0_CFG_DECOMP_CTRL_EN);
 }
 
-static bool k230_gsdma_read_sdma_llt(hwaddr addr, K230GSDMALLT *llt)
+static bool k230_gsdma_read_sdma_llt(K230GSDMAState *s, hwaddr addr,
+                                     K230GSDMALLT *llt)
 {
-    bool ok = address_space_read(&address_space_memory, addr,
+    bool ok = address_space_read(&s->dma_as, addr,
                                  MEMTXATTRS_UNSPECIFIED, llt,
                                  sizeof(*llt)) == MEMTX_OK;
 
@@ -87,7 +88,8 @@ static void k230_gsdma_convert_endian(uint8_t *buf, uint32_t len, uint32_t cfg)
     }
 }
 
-static bool k230_gsdma_transfer_llt(K230GSDMAChannel *c, const K230GSDMALLT *llt)
+static bool k230_gsdma_transfer_llt(K230GSDMAState *s, K230GSDMAChannel *c,
+                                    const K230GSDMALLT *llt)
 {
     uint32_t llt_cfg = le32_to_cpu(llt->cfg);
     hwaddr src = le32_to_cpu(llt->src_addr);
@@ -125,7 +127,7 @@ static bool k230_gsdma_transfer_llt(K230GSDMAChannel *c, const K230GSDMALLT *llt
                 for (j = 0; j < chunk; j++) {
                     buf[j] = fill[j % fill_len];
                 }
-            } else if (address_space_read(&address_space_memory, line_src,
+            } else if (address_space_read(&s->dma_as, line_src,
                                           MEMTXATTRS_UNSPECIFIED, buf,
                                           chunk) != MEMTX_OK) {
                 return false;
@@ -133,7 +135,7 @@ static bool k230_gsdma_transfer_llt(K230GSDMAChannel *c, const K230GSDMALLT *llt
 
             k230_gsdma_convert_endian(buf, chunk, c->cfg);
 
-            if (address_space_write(&address_space_memory, line_dst,
+            if (address_space_write(&s->dma_as, line_dst,
                                     MEMTXATTRS_UNSPECIFIED, buf,
                                     chunk) != MEMTX_OK) {
                 return false;
@@ -191,7 +193,7 @@ static void k230_gsdma_run_sdma(K230GSDMAState *s, unsigned int ch, hwaddr addr)
         uint32_t cfg;
         hwaddr next;
 
-        if (!k230_gsdma_read_sdma_llt(addr, &llt)) {
+        if (!k230_gsdma_read_sdma_llt(s, addr, &llt)) {
             k230_gsdma_sdma_set_idle(c);
             return;
         }
@@ -200,7 +202,7 @@ static void k230_gsdma_run_sdma(K230GSDMAState *s, unsigned int ch, hwaddr addr)
         next = le32_to_cpu(llt.next_llt_addr);
         c->current_llt = addr;
 
-        if (!k230_gsdma_transfer_llt(c, &llt)) {
+        if (!k230_gsdma_transfer_llt(s, c, &llt)) {
             k230_gsdma_sdma_set_idle(c);
             return;
         }
@@ -233,7 +235,7 @@ static void k230_gsdma_step_sdma(K230GSDMAState *s, unsigned int ch, hwaddr addr
     uint32_t cfg;
     hwaddr next;
 
-    if (!addr || !k230_gsdma_read_sdma_llt(addr, &llt)) {
+    if (!addr || !k230_gsdma_read_sdma_llt(s, addr, &llt)) {
         k230_gsdma_sdma_set_idle(c);
         return;
     }
@@ -245,7 +247,7 @@ static void k230_gsdma_step_sdma(K230GSDMAState *s, unsigned int ch, hwaddr addr
     c->status &= ~K230_GSDMA_SDMA_STATUS_PAUSE;
     c->current_llt = addr;
 
-    if (!k230_gsdma_transfer_llt(c, &llt)) {
+    if (!k230_gsdma_transfer_llt(s, c, &llt)) {
         k230_gsdma_sdma_set_idle(c);
         return;
     }
@@ -519,18 +521,27 @@ static void k230_gsdma_realize(DeviceState *dev, Error **errp)
                           TYPE_K230_GSDMA, K230_GSDMA_MMIO_SIZE);
     sysbus_init_mmio(sbd, &s->iomem);
     sysbus_init_irq(sbd, &s->irq);
+    address_space_init(&s->dma_as, get_system_memory(), "k230-gsdma");
     qdev_init_gpio_in(DEVICE(dev), k230_gsdma_handle_signal,
                       K230_GSDMA_NUM_GPIOS_IN);
     qdev_init_gpio_out(DEVICE(dev), s->handshake_out,
                        K230_GSDMA_NUM_GPIOS_OUT);
 }
 
+static void k230_gsdma_unrealize(DeviceState *dev)
+{
+    K230GSDMAState *s = K230_GSDMA(dev);
+
+    address_space_destroy(&s->dma_as);
+}
+
 static void k230_gsdma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = k230_gsdma_realize;
+    dc->unrealize = k230_gsdma_unrealize;
     rc->phases.hold = k230_gsdma_reset_hold;
     dc->vmsd = &vmstate_k230_gsdma;
     dc->desc = "Kendryte K230 GSDMA";
-- 
2.55.0




