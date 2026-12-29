Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEC4606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:16:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=PVkdobKC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifU8-0000vB-PC; Tue, 29 Dec 2026 17:16:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifU2-0000jR-Fy
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:15:56 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifTz-00029v-F1
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:15:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798582549; bh=mcwc1y4GXTbpgKsliJ7wBRYdqtDELEMYuiitYSO6IDs=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=PVkdobKCDtwCgRFtmq0v4H3iLlHdqMl758mhKgwTiL9/aEbXaEurs0hzG2gWDRojt
 xzH9jUnxvTcjcjILPoDbKf3UgpcmSMo8n4IokDpGK1nFUXxS4xxc9oylxQqH0JgbE5
 Tkx1MlzZWLwQjDTLs3Ci/ySiYnlrRqrxlGhcFEwo=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:15:49 +0100 (CET)
X-EA-Auth: VJQ0gMOmu9LkRz6fjBXGYrxLSaYwjO0zBohD0WHUbWaItJxfKhQSaQuGJvfoyICjIapYXyUGZ1Gp3tGAfF+uxqwVcWywfpOt
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 134/159] hw/dma/xlnx-zynq-devcfg: add a mandatory dma link
 property
Date: Tue, 29 Dec 2026 23:14:58 +0100
Message-ID: <20261229221505.12870-5-philmd@mailo.com>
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

Instead of accessing system memory, add a link property for it.
As the device is not user creatable, make it mandatory, and set it where
it's used.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Message-ID: <20261216231232.85017-8-pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/dma/xlnx-zynq-devcfg.h |  1 +
 hw/arm/xilinx_zynq.c              |  2 ++
 hw/dma/xlnx-zynq-devcfg.c         | 15 ++++++++++++++-
 3 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/include/hw/dma/xlnx-zynq-devcfg.h b/include/hw/dma/xlnx-zynq-devcfg.h
index 52af06fe90f4..6fab88009b20 100644
--- a/include/hw/dma/xlnx-zynq-devcfg.h
+++ b/include/hw/dma/xlnx-zynq-devcfg.h
@@ -51,6 +51,7 @@ struct XlnxZynqDevcfg {
 
     MemoryRegion iomem;
     AddressSpace dma_as;
+    MemoryRegion *dma_mr;
     qemu_irq irq;
 
     XlnxZynqDevcfgDMACmd dma_cmd_fifo[XLNX_ZYNQ_DEVCFG_DMA_CMD_FIFO_LEN];
diff --git a/hw/arm/xilinx_zynq.c b/hw/arm/xilinx_zynq.c
index c1897ab1cf33..85238a093509 100644
--- a/hw/arm/xilinx_zynq.c
+++ b/hw/arm/xilinx_zynq.c
@@ -370,6 +370,8 @@ static void zynq_init(MachineState *machine)
     }
 
     dev = qdev_new("xlnx.ps7-dev-cfg");
+    object_property_set_link(OBJECT(dev), "dma", OBJECT(address_space_mem),
+                             &error_abort);
     busdev = SYS_BUS_DEVICE(dev);
     sysbus_realize_and_unref(busdev, &error_fatal);
     sysbus_connect_irq(busdev, 0, pic[40 - GIC_INTERNAL]);
diff --git a/hw/dma/xlnx-zynq-devcfg.c b/hw/dma/xlnx-zynq-devcfg.c
index f49ccdedd9c8..3e9e45eb7c84 100644
--- a/hw/dma/xlnx-zynq-devcfg.c
+++ b/hw/dma/xlnx-zynq-devcfg.c
@@ -25,6 +25,8 @@
  */
 
 #include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "hw/core/qdev-properties.h"
 #include "hw/dma/xlnx-zynq-devcfg.h"
 #include "hw/core/irq.h"
 #include "migration/vmstate.h"
@@ -405,7 +407,12 @@ static void xlnx_zynq_devcfg_realize(DeviceState *dev, Error **errp)
 {
     XlnxZynqDevcfg *s = XLNX_ZYNQ_DEVCFG(dev);
 
-    address_space_init(&s->dma_as, get_system_memory(), "xlnx-zynq-devcfg");
+    if (!s->dma_mr) {
+        error_setg(errp, "'dma' link not set");
+        return;
+    }
+
+    address_space_init(&s->dma_as, s->dma_mr, "xlnx-zynq-devcfg");
 }
 
 static void xlnx_zynq_devcfg_unrealize(DeviceState *dev)
@@ -415,11 +422,17 @@ static void xlnx_zynq_devcfg_unrealize(DeviceState *dev)
     address_space_destroy(&s->dma_as);
 }
 
+static const Property xlnx_zynq_devcfg_properties[] = {
+    DEFINE_PROP_LINK("dma", XlnxZynqDevcfg, dma_mr, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
+};
+
 static void xlnx_zynq_devcfg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
 
     dc->realize = xlnx_zynq_devcfg_realize;
+    device_class_set_props(dc, xlnx_zynq_devcfg_properties);
     dc->unrealize = xlnx_zynq_devcfg_unrealize;
     device_class_set_legacy_reset(dc, xlnx_zynq_devcfg_reset);
     dc->vmsd = &vmstate_xlnx_zynq_devcfg;
-- 
2.55.0




