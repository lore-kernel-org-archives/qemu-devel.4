Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078C4606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=ECN3K/0o
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifs0-00056P-T4; Tue, 29 Dec 2026 17:40:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifrv-0004xl-CQ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:40:35 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifrr-0004I1-HV
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:40:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798584030; bh=ZRyqvCkRPIgeDWxZjeCllE8GMwBfCiQFuAVgPojFUY0=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=ECN3K/0onfaWI3xCSMxXepWb4UtB377zKX6IRBVHTVPrE++pUh+HfW/+NFwIUpueT
 5viUpHMLOGBDCHb9SAQDx5U89ozRJ814SxYaRTDfbMSMLrHJrQohyaiyqM4J3lwGpo
 ZycU/OAyevcokR6RnTtA5FABneHxRdDNVqsBr77Q=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:40:30 +0100 (CET)
X-EA-Auth: okMX1N1lk8QyRI1X7CXpVCwFMvqLlDh7oEIGHGZ1qGG/l2pJ5lXbwrNFklR6JwILM1VS5oyBHWS4LXG07uPsC9C+CpryTqvF
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 144/159] hw/dma/rc4030: add a mandatory memory link property
Date: Tue, 29 Dec 2026 23:39:37 +0100
Message-ID: <20261229223945.22596-5-philmd@mailo.com>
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

Instead of accessing system memory, add a link property for it. As the
device is not user creatable, make it mandatory, and set it where it's
used.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Message-ID: <20261216231232.85017-15-pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/mips/mips.h |  3 ++-
 hw/dma/rc4030.c        | 21 ++++++++++++++++++---
 hw/mips/jazz.c         |  2 +-
 3 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/include/hw/mips/mips.h b/include/hw/mips/mips.h
index 6b6ad8fb9b00..48303197c690 100644
--- a/include/hw/mips/mips.h
+++ b/include/hw/mips/mips.h
@@ -17,6 +17,7 @@ typedef struct rc4030DMAState *Rc4030Dma;
 void rc4030_dma_read(void *dma, uint8_t *buf, int len);
 void rc4030_dma_write(void *dma, uint8_t *buf, int len);
 
-DeviceState *rc4030_init(Rc4030Dma **dmas, IOMMUMemoryRegion **dma_mr);
+DeviceState *rc4030_init(MemoryRegion *memory, Rc4030Dma **dmas,
+                         IOMMUMemoryRegion **dma_mr);
 
 #endif
diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
index a82a269e33b6..e473cc31c034 100644
--- a/hw/dma/rc4030.c
+++ b/hw/dma/rc4030.c
@@ -23,6 +23,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "hw/core/qdev-properties.h"
 #include "qemu/units.h"
 #include "hw/core/irq.h"
 #include "hw/mips/mips.h"
@@ -33,7 +34,6 @@
 #include "qemu/timer.h"
 #include "qemu/log.h"
 #include "qemu/module.h"
-#include "system/address-spaces.h"
 #include "trace.h"
 #include "qom/object.h"
 
@@ -100,6 +100,7 @@ struct rc4030State {
     IOMMUMemoryRegion dma_mr;
     AddressSpace dma_as;
     AddressSpace physmem_as;
+    MemoryRegion *memory;
 
     MemoryRegion iomem_chipset;
     MemoryRegion iomem_jazzio;
@@ -680,6 +681,11 @@ static void rc4030_realize(DeviceState *dev, Error **errp)
     rc4030State *s = RC4030(dev);
     Object *o = OBJECT(dev);
 
+    if (!s->memory) {
+        error_setg(errp, "'memory' link not set");
+        return;
+    }
+
     s->periodic_timer = timer_new_ns(QEMU_CLOCK_VIRTUAL,
                                      rc4030_periodic_timer, s);
 
@@ -692,7 +698,7 @@ static void rc4030_realize(DeviceState *dev, Error **errp)
                              TYPE_RC4030_IOMMU_MEMORY_REGION,
                              o, "rc4030.dma", 4 * GiB);
     address_space_init(&s->dma_as, MEMORY_REGION(&s->dma_mr), "rc4030-dma");
-    address_space_init(&s->physmem_as, get_system_memory(), "rc4030-sysmem");
+    address_space_init(&s->physmem_as, s->memory, "rc4030-sysmem");
 }
 
 static void rc4030_unrealize(DeviceState *dev)
@@ -706,11 +712,17 @@ static void rc4030_unrealize(DeviceState *dev)
     object_unparent(OBJECT(&s->dma_mr));
 }
 
+static const Property rc4030_properties[] = {
+    DEFINE_PROP_LINK("memory", rc4030State, memory, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
+};
+
 static void rc4030_class_init(ObjectClass *klass, const void *class_data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
 
     dc->realize = rc4030_realize;
+    device_class_set_props(dc, rc4030_properties);
     dc->unrealize = rc4030_unrealize;
     device_class_set_legacy_reset(dc, rc4030_reset);
     dc->vmsd = &vmstate_rc4030;
@@ -746,11 +758,14 @@ static void rc4030_register_types(void)
 
 type_init(rc4030_register_types)
 
-DeviceState *rc4030_init(Rc4030Dma **dmas, IOMMUMemoryRegion **dma_mr)
+DeviceState *rc4030_init(MemoryRegion *memory, Rc4030Dma **dmas,
+                         IOMMUMemoryRegion **dma_mr)
 {
     DeviceState *dev;
 
     dev = qdev_new(TYPE_RC4030);
+    object_property_set_link(OBJECT(dev), "memory", OBJECT(memory),
+                             &error_abort);
     sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
 
     *dmas = rc4030_allocate_dmas(dev, 4);
diff --git a/hw/mips/jazz.c b/hw/mips/jazz.c
index bde5865875c1..4a6ed3d3ea60 100644
--- a/hw/mips/jazz.c
+++ b/hw/mips/jazz.c
@@ -261,7 +261,7 @@ static void mips_jazz_init(MachineState *machine,
     cpu_mips_clock_init(cpu);
 
     /* Chipset */
-    rc4030 = rc4030_init(&dmas, &rc4030_dma_mr);
+    rc4030 = rc4030_init(address_space, &dmas, &rc4030_dma_mr);
     sysbus = SYS_BUS_DEVICE(rc4030);
     sysbus_connect_irq(sysbus, 0, env->irq[6]);
     sysbus_connect_irq(sysbus, 1, env->irq[3]);
-- 
2.55.0




