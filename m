Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0B3606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=deCM3TGf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifVB-0002ww-KF; Tue, 29 Dec 2026 17:17:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifUv-0002RB-Tn
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:16:53 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifUs-0003si-4P
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:16:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798582604; bh=eMJFQbwZV6yrfWh5XsJEUwA1zvAsg9si6DGYmKIv3Mc=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=deCM3TGfXCGd8Dtb5TioD6j4GlL767Q3e4bzqnnHgI0hIOxNyGoF6l60hVbW1T97a
 4KVTl7xCqg2fmu2N8i0Wb/n4w8TxIIGOU8GS9rHK5UE8aC0XkAGllGdnzMzcZM9k0L
 gTgPA+AxPc/dib2hYcNrqoNqlOXOekYaoHUKacdo=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:16:44 +0100 (CET)
X-EA-Auth: /pbBv4NWzR3ZLsayRwbrmP31Jma+TjqAQPK557SolOa+6AckcMjhiFRqgTHwL5ylR+geJ7HFCNoF8PybGPCwoflI9qTHO2SK
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 139/159] hw/dma/i8257: Add a mandatory 'dma' link property
Date: Tue, 29 Dec 2026 23:15:03 +0100
Message-ID: <20261229221505.12870-10-philmd@mailo.com>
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

Let the board or chipset choose the memory region the controller
does DMA into, instead of hardcoding system memory. The device
is not user-creatable, so make the link mandatory. All callers
pass system memory: no functional change.

Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-Id: <20261216153336.84683-6-philmd@oss.qualcomm.com>
---
 include/hw/dma/i8257.h |  4 +++-
 hw/dma/i82374.c        |  3 ++-
 hw/dma/i8257.c         | 15 ++++++++++++---
 hw/i386/isapc.c        |  2 +-
 hw/isa/lpc_ich9.c      |  2 +-
 hw/isa/piix.c          |  3 ++-
 hw/isa/vt82c686.c      |  3 ++-
 hw/mips/jazz.c         |  2 +-
 8 files changed, 24 insertions(+), 10 deletions(-)

diff --git a/include/hw/dma/i8257.h b/include/hw/dma/i8257.h
index 325aea3d0d90..12c47994ebda 100644
--- a/include/hw/dma/i8257.h
+++ b/include/hw/dma/i8257.h
@@ -37,6 +37,7 @@ struct I8257State {
     I8257Regs regs[4];
     MemoryRegion channel_io;
     AddressSpace dma_as;
+    MemoryRegion *dma_mr;
     MemoryRegion cont_io;
 
     QEMUBH *dma_bh;
@@ -46,6 +47,7 @@ struct I8257State {
     PortioList portio_pageh;
 };
 
-void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable);
+void i8257_dma_init(Object *parent, ISABus *bus, MemoryRegion *dma_mr,
+                    bool high_page_enable);
 
 #endif
diff --git a/hw/dma/i82374.c b/hw/dma/i82374.c
index c909cf46401e..b6e8fd7fcd87 100644
--- a/hw/dma/i82374.c
+++ b/hw/dma/i82374.c
@@ -23,6 +23,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "system/address-spaces.h"
 #include "qapi/error.h"
 #include "qemu/module.h"
 #include "hw/isa/isa.h"
@@ -129,7 +130,7 @@ static void i82374_realize(DeviceState *dev, Error **errp)
         error_setg(errp, "DMA already initialized on ISA bus");
         return;
     }
-    i8257_dma_init(OBJECT(dev), isa_bus, true);
+    i8257_dma_init(OBJECT(dev), isa_bus, get_system_memory(), true);
 
     portio_list_init(&s->port_list, OBJECT(s), i82374_portio_list, s,
                      "i82374");
diff --git a/hw/dma/i8257.c b/hw/dma/i8257.c
index 9e82bc920950..b54d63590b85 100644
--- a/hw/dma/i8257.c
+++ b/hw/dma/i8257.c
@@ -28,7 +28,6 @@
 #include "migration/vmstate.h"
 #include "hw/dma/i8257.h"
 #include "exec/cpu-common.h"
-#include "system/address-spaces.h"
 #include "qapi/error.h"
 #include "qemu/main-loop.h"
 #include "qemu/module.h"
@@ -592,6 +591,11 @@ static void i8257_realize(DeviceState *dev, Error **errp)
     I8257State *d = I8257(dev);
     int i;
 
+    if (!d->dma_mr) {
+        error_setg(errp, "'dma' link not set");
+        return;
+    }
+
     memory_region_init_io(&d->channel_io, OBJECT(dev), &channel_io_ops, d,
                           "dma-chan", 8 << d->dshift);
     memory_region_add_subregion(isa_address_space_io(isa),
@@ -616,7 +620,7 @@ static void i8257_realize(DeviceState *dev, Error **errp)
     }
 
     d->dma_bh = qemu_bh_new(i8257_dma_run, d);
-    address_space_init(&d->dma_as, get_system_memory(), "i8257");
+    address_space_init(&d->dma_as, d->dma_mr, "i8257");
 }
 
 static void i8257_unrealize(DeviceState *dev)
@@ -631,6 +635,8 @@ static const Property i8257_properties[] = {
     DEFINE_PROP_INT32("page-base", I8257State, page_base, 0x80),
     DEFINE_PROP_INT32("pageh-base", I8257State, pageh_base, 0x480),
     DEFINE_PROP_INT32("dshift", I8257State, dshift, 0),
+    DEFINE_PROP_LINK("dma", I8257State, dma_mr, TYPE_MEMORY_REGION,
+                     MemoryRegion *),
 };
 
 static void i8257_class_init(ObjectClass *klass, const void *data)
@@ -673,7 +679,8 @@ static void i8257_register_types(void)
 
 type_init(i8257_register_types)
 
-void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable)
+void i8257_dma_init(Object *parent, ISABus *bus, MemoryRegion *dma_mr,
+                    bool high_page_enable)
 {
     ISADevice *isa1, *isa2;
     DeviceState *d;
@@ -685,6 +692,7 @@ void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable)
     qdev_prop_set_int32(d, "page-base", 0x80);
     qdev_prop_set_int32(d, "pageh-base", high_page_enable ? 0x480 : -1);
     qdev_prop_set_int32(d, "dshift", 0);
+    object_property_set_link(OBJECT(d), "dma", OBJECT(dma_mr), &error_abort);
     isa_realize_and_unref(isa1, bus, &error_fatal);
 
     isa2 = isa_new(TYPE_I8257);
@@ -694,6 +702,7 @@ void i8257_dma_init(Object *parent, ISABus *bus, bool high_page_enable)
     qdev_prop_set_int32(d, "page-base", 0x88);
     qdev_prop_set_int32(d, "pageh-base", high_page_enable ? 0x488 : -1);
     qdev_prop_set_int32(d, "dshift", 1);
+    object_property_set_link(OBJECT(d), "dma", OBJECT(dma_mr), &error_abort);
     isa_realize_and_unref(isa2, bus, &error_fatal);
 
     isa_bus_dma(bus, ISADMA(isa1), ISADMA(isa2));
diff --git a/hw/i386/isapc.c b/hw/i386/isapc.c
index 44f4a4467243..a0e3c9ab91f8 100644
--- a/hw/i386/isapc.c
+++ b/hw/i386/isapc.c
@@ -117,7 +117,7 @@ static void pc_init_isa(MachineState *machine)
                                    &error_fatal);
     isa_connect_gpio_out(ISA_DEVICE(x86ms->rtc), 0, irq);
 
-    i8257_dma_init(OBJECT(machine), isa_bus, 0);
+    i8257_dma_init(OBJECT(machine), isa_bus, system_memory, 0);
     pcms->hpet_enabled = false;
 
     if (x86ms->pic == ON_OFF_AUTO_ON || x86ms->pic == ON_OFF_AUTO_AUTO) {
diff --git a/hw/isa/lpc_ich9.c b/hw/isa/lpc_ich9.c
index d9bbb6e78414..4694c1c8a204 100644
--- a/hw/isa/lpc_ich9.c
+++ b/hw/isa/lpc_ich9.c
@@ -739,7 +739,7 @@ static void ich9_lpc_realize(PCIDevice *d, Error **errp)
 
     isa_bus_register_input_irqs(isa_bus, lpc->gsi);
 
-    i8257_dma_init(OBJECT(d), isa_bus, 0);
+    i8257_dma_init(OBJECT(d), isa_bus, get_system_memory(), 0);
 
     /* RTC */
     qdev_prop_set_int32(DEVICE(&lpc->rtc), "base_year", 2000);
diff --git a/hw/isa/piix.c b/hw/isa/piix.c
index 1505ac807d35..3808c2fa4e96 100644
--- a/hw/isa/piix.c
+++ b/hw/isa/piix.c
@@ -24,6 +24,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "system/address-spaces.h"
 #include "qemu/range.h"
 #include "qapi/error.h"
 #include "hw/dma/i8257.h"
@@ -337,7 +338,7 @@ static void pci_piix_realize(PCIDevice *dev, const char *uhci_type,
         i8254_pit_init(isa_bus, 0x40, 0, NULL);
     }
 
-    i8257_dma_init(OBJECT(dev), isa_bus, 0);
+    i8257_dma_init(OBJECT(dev), isa_bus, get_system_memory(), 0);
 
     /* RTC */
     qdev_prop_set_int32(DEVICE(&d->rtc), "base_year", 2000);
diff --git a/hw/isa/vt82c686.c b/hw/isa/vt82c686.c
index c41e1feba195..4f1a62c05bc4 100644
--- a/hw/isa/vt82c686.c
+++ b/hw/isa/vt82c686.c
@@ -14,6 +14,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "system/address-spaces.h"
 #include "hw/isa/vt82c686.h"
 #include "hw/block/fdc.h"
 #include "hw/char/parallel-isa.h"
@@ -734,7 +735,7 @@ static void via_isa_realize(PCIDevice *d, Error **errp)
     s->isa_irqs_in = i8259_init(isa_bus, &s->i8259_irq);
     isa_bus_register_input_irqs(isa_bus, s->isa_irqs_in);
     i8254_pit_init(isa_bus, 0x40, 0, NULL);
-    i8257_dma_init(OBJECT(d), isa_bus, 0);
+    i8257_dma_init(OBJECT(d), isa_bus, get_system_memory(), 0);
 
     /* RTC */
     qdev_prop_set_int32(DEVICE(&s->rtc), "base_year", 2000);
diff --git a/hw/mips/jazz.c b/hw/mips/jazz.c
index bec534d38b0a..ea9fa4567f6f 100644
--- a/hw/mips/jazz.c
+++ b/hw/mips/jazz.c
@@ -287,7 +287,7 @@ static void mips_jazz_init(MachineState *machine,
     /* ISA devices */
     i8259 = i8259_init(isa_bus, env->irq[4]);
     isa_bus_register_input_irqs(isa_bus, i8259);
-    i8257_dma_init(OBJECT(rc4030), isa_bus, 0);
+    i8257_dma_init(OBJECT(rc4030), isa_bus, address_space, 0);
     pit = i8254_pit_init(isa_bus, 0x40, 0, NULL);
     pcspk = isa_new(TYPE_PC_SPEAKER);
     object_property_set_link(OBJECT(pcspk), "pit", OBJECT(pit), &error_fatal);
-- 
2.55.0




