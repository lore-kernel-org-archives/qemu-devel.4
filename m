Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EFB606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=gfcU/+Oa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifDG-0007aI-9K; Tue, 29 Dec 2026 16:58:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifCm-0007Mr-G0
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:58:07 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifCk-0001kr-Tm
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:58:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798581481; bh=qsIzMZ4Nda4xE190XiLtQyKxSf76pnW7nZcFA7WRzHw=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=gfcU/+OaZes2jgKOOPHt7lC/zl8YiQAu8NAYJJW764ggpS7EaJn7FG0k9F3iiYUwc
 C5VyJiyNv6dkXMnwEnmBggyDiTdovnXDQYH/2JF34KaUOmZyqeogyBiyRXL0KHqJF3
 7sr2M0yCScYDOz0K10drGZGLmVramryImtEM9xZc=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:58:01 +0100 (CET)
X-EA-Auth: JSb4RPC5xwnkYfPyxTRi9HuQ3S4YMbVKqZlc/roakl3u0nAmaAJp6ApBDbcuJveRGjZsAmjIVl90uGa3N8NJdTTXm/Kp4eNk
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 129/159] hw/dma/k230_gsdma: add a mandatory dma link property
Date: Tue, 29 Dec 2026 22:56:20 +0100
Message-ID: <20261229215622.10048-10-philmd@mailo.com>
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

Instead of accessing system memory, add a link property for it.
As the device is not user creatable, make it mandatory, and set it
where it's used.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Message-ID: <20261216231232.85017-3-pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/dma/k230_gsdma.h |  1 +
 hw/dma/k230_gsdma.c         | 16 ++++++++++++++--
 hw/riscv/k230.c             |  4 ++++
 3 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/include/hw/dma/k230_gsdma.h b/include/hw/dma/k230_gsdma.h
index c6f90dfff637..34b1f6f221b2 100644
--- a/include/hw/dma/k230_gsdma.h
+++ b/include/hw/dma/k230_gsdma.h
@@ -116,6 +116,7 @@ struct K230GSDMAState {
 
     MemoryRegion iomem;
     AddressSpace dma_as;
+    MemoryRegion *dma_mr;
     qemu_irq irq;
     qemu_irq handshake_out[K230_GSDMA_NUM_GPIOS_OUT];
 
diff --git a/hw/dma/k230_gsdma.c b/hw/dma/k230_gsdma.c
index 27e0f464945c..b33d91b3ab2f 100644
--- a/hw/dma/k230_gsdma.c
+++ b/hw/dma/k230_gsdma.c
@@ -10,11 +10,12 @@
  */
 
 #include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "hw/core/qdev-properties.h"
 #include "qemu/bitops.h"
 #include "qemu/log.h"
 #include "qemu/module.h"
 #include "migration/vmstate.h"
-#include "system/address-spaces.h"
 #include "hw/dma/k230_gsdma.h"
 #include "hw/core/irq.h"
 #include "trace.h"
@@ -517,11 +518,16 @@ static void k230_gsdma_realize(DeviceState *dev, Error **errp)
     K230GSDMAState *s = K230_GSDMA(dev);
     SysBusDevice *sbd = SYS_BUS_DEVICE(dev);
 
+    if (!s->dma_mr) {
+        error_setg(errp, "'dma' link not set");
+        return;
+    }
+
     memory_region_init_io(&s->iomem, OBJECT(dev), &k230_gsdma_ops, s,
                           TYPE_K230_GSDMA, K230_GSDMA_MMIO_SIZE);
     sysbus_init_mmio(sbd, &s->iomem);
     sysbus_init_irq(sbd, &s->irq);
-    address_space_init(&s->dma_as, get_system_memory(), "k230-gsdma");
+    address_space_init(&s->dma_as, s->dma_mr, "k230-gsdma");
     qdev_init_gpio_in(DEVICE(dev), k230_gsdma_handle_signal,
                       K230_GSDMA_NUM_GPIOS_IN);
     qdev_init_gpio_out(DEVICE(dev), s->handshake_out,
@@ -535,12 +541,18 @@ static void k230_gsdma_unrealize(DeviceState *dev)
     address_space_destroy(&s->dma_as);
 }
 
+static const Property k230_gsdma_properties[] = {
+    DEFINE_PROP_LINK("dma", K230GSDMAState, dma_mr, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
+};
+
 static void k230_gsdma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = k230_gsdma_realize;
+    device_class_set_props(dc, k230_gsdma_properties);
     dc->unrealize = k230_gsdma_unrealize;
     rc->phases.hold = k230_gsdma_reset_hold;
     dc->vmsd = &vmstate_k230_gsdma;
diff --git a/hw/riscv/k230.c b/hw/riscv/k230.c
index fdfb8f2bddf5..41d7eeff6ddd 100644
--- a/hw/riscv/k230.c
+++ b/hw/riscv/k230.c
@@ -314,6 +314,10 @@ static void k230_soc_realize(DeviceState *dev, Error **errp)
                        qdev_get_gpio_in(DEVICE(s->c908_plic), K230_WDT1_IRQ));
 
     /* Gsdma */
+    if (!object_property_set_link(OBJECT(&s->gsdma), "dma", OBJECT(sys_mem),
+                                  errp)) {
+        return;
+    }
     if (!sysbus_realize(SYS_BUS_DEVICE(&s->gsdma), errp)) {
         return;
     }
-- 
2.55.0




