Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8FE606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:40:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=H0QaQtL2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifrQ-0004OA-6O; Tue, 29 Dec 2026 17:40:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifrO-0004N7-QU
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:40:02 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifrL-0005vJ-GB
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:40:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798583997; bh=UH7+swvX+a5agF32tfTMBdeACLm23JGlBX2lrLzs4Os=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=H0QaQtL2CpTYWt7f3W5gPgaO5NHL2NksFzInT6htjWUj+S3LZhTcdLaWS8tf/EMh6
 5/FdHVj39fCOwpelsju3J2mYdO03Ika4L3IVRkoNT/IBMZ0JFxuHIqByj9LMzrlRwW
 YhShrIDRGEN4J32sULmpp6Z5G1DKVjd1c7jcCpeo=
Received: by be1-6.in.mailobj.net [192.168.91.16] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:39:57 +0100 (CET)
X-EA-Auth: kb4dHx2soCCbCL6KORhkVJstetcpuGsq5mEbna4vuic47mu9lYYiz925r2/Dl5JyN7d7iTcxhHtiWwOrypAkdXTd8gmHYIv1
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 141/159] hw/dma/sifive_pdma: add a mandatory dma link property
Date: Tue, 29 Dec 2026 23:39:34 +0100
Message-ID: <20261229223945.22596-2-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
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
As the device is not user creatable, make it mandatory, and set it where
it's used.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Message-ID: <20261216231232.85017-12-pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/dma/sifive_pdma.h |  1 +
 hw/dma/sifive_pdma.c         | 14 ++++++++++++--
 hw/riscv/microchip_pfsoc.c   |  4 ++++
 hw/riscv/sifive_u.c          |  4 ++++
 4 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/include/hw/dma/sifive_pdma.h b/include/hw/dma/sifive_pdma.h
index 763f6bfcbccc..cbe164a55a29 100644
--- a/include/hw/dma/sifive_pdma.h
+++ b/include/hw/dma/sifive_pdma.h
@@ -47,6 +47,7 @@ typedef struct SiFivePDMAState {
     SysBusDevice parent;
     MemoryRegion iomem;
     AddressSpace dma_as;
+    MemoryRegion *dma_mr;
     qemu_irq irq[SIFIVE_PDMA_IRQS];
 
     struct sifive_pdma_chan chan[SIFIVE_PDMA_CHANS];
diff --git a/hw/dma/sifive_pdma.c b/hw/dma/sifive_pdma.c
index 41476e44d245..5faef47be408 100644
--- a/hw/dma/sifive_pdma.c
+++ b/hw/dma/sifive_pdma.c
@@ -30,7 +30,6 @@
 #include "exec/cpu-common.h"
 #include "migration/vmstate.h"
 #include "system/dma.h"
-#include "system/address-spaces.h"
 #include "hw/dma/sifive_pdma.h"
 
 #define DMA_CONTROL         0x000
@@ -463,6 +462,11 @@ static void sifive_pdma_realize(DeviceState *dev, Error **errp)
     SiFivePDMAState *s = SIFIVE_PDMA(dev);
     int i;
 
+    if (!s->dma_mr) {
+        error_setg(errp, "'dma' link not set");
+        return;
+    }
+
     memory_region_init_io(&s->iomem, OBJECT(dev), &sifive_pdma_ops, s,
                           TYPE_SIFIVE_PDMA, SIFIVE_PDMA_REG_SIZE);
     sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->iomem);
@@ -471,7 +475,7 @@ static void sifive_pdma_realize(DeviceState *dev, Error **errp)
         sysbus_init_irq(SYS_BUS_DEVICE(dev), &s->irq[i]);
     }
 
-    address_space_init(&s->dma_as, get_system_memory(), "sifive-pdma");
+    address_space_init(&s->dma_as, s->dma_mr, "sifive-pdma");
 }
 
 static void sifive_pdma_unrealize(DeviceState *dev)
@@ -481,12 +485,18 @@ static void sifive_pdma_unrealize(DeviceState *dev)
     address_space_destroy(&s->dma_as);
 }
 
+static const Property sifive_pdma_properties[] = {
+    DEFINE_PROP_LINK("dma", SiFivePDMAState, dma_mr, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
+};
+
 static void sifive_pdma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
 
     dc->desc = "SiFive Platform DMA controller";
     dc->realize = sifive_pdma_realize;
+    device_class_set_props(dc, sifive_pdma_properties);
     dc->unrealize = sifive_pdma_unrealize;
 }
 
diff --git a/hw/riscv/microchip_pfsoc.c b/hw/riscv/microchip_pfsoc.c
index 27c7c42231af..a7602ff63ac1 100644
--- a/hw/riscv/microchip_pfsoc.c
+++ b/hw/riscv/microchip_pfsoc.c
@@ -297,6 +297,10 @@ static void microchip_pfsoc_soc_realize(DeviceState *dev, Error **errp)
     g_free(plic_hart_config);
 
     /* DMA */
+    if (!object_property_set_link(OBJECT(&s->dma), "dma",
+                                  OBJECT(system_memory), errp)) {
+        return;
+    }
     sysbus_realize(SYS_BUS_DEVICE(&s->dma), errp);
     sysbus_mmio_map(SYS_BUS_DEVICE(&s->dma), 0,
                     memmap[MICROCHIP_PFSOC_DMA].base);
diff --git a/hw/riscv/sifive_u.c b/hw/riscv/sifive_u.c
index be194f8aec0a..b383ce1e3b52 100644
--- a/hw/riscv/sifive_u.c
+++ b/hw/riscv/sifive_u.c
@@ -817,6 +817,10 @@ static void sifive_u_soc_realize(DeviceState *dev, Error **errp)
     }
 
     /* PDMA */
+    if (!object_property_set_link(OBJECT(&s->dma), "dma",
+                                  OBJECT(system_memory), errp)) {
+        return;
+    }
     sysbus_realize(SYS_BUS_DEVICE(&s->dma), errp);
     sysbus_mmio_map(SYS_BUS_DEVICE(&s->dma), 0, memmap[SIFIVE_U_DEV_PDMA].base);
 
-- 
2.55.0




