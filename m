Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B80606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=OzYtAsqX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7Kz-0004Me-C1; Tue, 22 Dec 2026 16:24:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7Kl-0004GL-H9
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:23:48 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7Kj-0007Gx-PI
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:23:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797974624; bh=uSYokYGDy+PC6PG6jHJ0G4DX86nTRGKkorbu9qnAG9Q=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=OzYtAsqX8iDVNwYSWSxCiRd4DLeUJmDMrgxwNRysDB3um02uT1F3YX6ucWU+/pTso
 amAdad1zOX1a2wJWxjpXXGHELKIfTSwPptjs7QYZrSO4Tomor6Owq6SsorTgfrSPLg
 uErq8X750elBdsIGhgwMfVOTrGcoowxnWO/cmEBc=
Received: by be1-6.in.mailobj.net [192.168.91.16] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 22:23:44 +0100 (CET)
X-EA-Auth: JAypzFYcv7uign4RFslLGrt4DEpYcJR0tfHEX27UVHdHlKy0o+59huekFBKNVCxoDkTe24HI2G4nWE6ogNhX5IpbKPH8lIEd
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Markus Armbruster <armbru@pond.sub.org>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [RFC PATCH v2 06/13] hw/core/sysbus-fdt: Pass the platform bus to FDT
 node creation
Date: Tue, 22 Dec 2026 22:23:11 +0100
Message-ID: <20261222212318.14753-7-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222212318.14753-1-philmd@mailo.com>
References: <20261222212318.14753-1-philmd@mailo.com>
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

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

platform_bus_add_all_fdt_nodes() looks up the platform bus
by the ID the machines assign to it. Pass the device pointer
instead.

Cc: qemu-stable@nongnu.org
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/core/sysbus-fdt.h   | 6 ++++--
 hw/arm/virt.c                  | 4 +++-
 hw/core/sysbus-fdt.c           | 8 ++------
 hw/loongarch/virt-fdt-build.c  | 5 ++++-
 hw/riscv/server_platform_ref.c | 4 +++-
 hw/riscv/virt.c                | 8 ++++++--
 6 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/include/hw/core/sysbus-fdt.h b/include/hw/core/sysbus-fdt.h
index 340c382cdde0..340f2ff2f6ec 100644
--- a/include/hw/core/sysbus-fdt.h
+++ b/include/hw/core/sysbus-fdt.h
@@ -25,13 +25,15 @@
 #define HW_ARM_SYSBUS_FDT_H
 
 #include "exec/hwaddr.h"
+#include "hw/core/platform-bus.h"
 
 /**
  * platform_bus_add_all_fdt_nodes - create all the platform bus nodes
  *
  * builds the parent platform bus node and all the nodes of dynamic
- * sysbus devices attached to it.
+ * sysbus devices attached to @pbus.
  */
-void platform_bus_add_all_fdt_nodes(void *fdt, const char *intc, hwaddr addr,
+void platform_bus_add_all_fdt_nodes(void *fdt, PlatformBusDevice *pbus,
+                                    const char *intc, hwaddr addr,
                                     hwaddr bus_size, int irq_start);
 #endif
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328cd..4b54738c19e7 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -2446,7 +2446,9 @@ void virt_machine_done(Notifier *notifier, void *data)
      * while qemu takes charge of the qom stuff.
      */
     if (info->dtb_filename == NULL) {
-        platform_bus_add_all_fdt_nodes(ms->fdt, "/intc",
+        PlatformBusDevice *pbus = PLATFORM_BUS_DEVICE(vms->platform_bus_dev);
+
+        platform_bus_add_all_fdt_nodes(ms->fdt, pbus, "/intc",
                                        vms->memmap[VIRT_PLATFORM_BUS].base,
                                        vms->memmap[VIRT_PLATFORM_BUS].size,
                                        vms->irqmap[VIRT_PLATFORM_BUS]);
diff --git a/hw/core/sysbus-fdt.c b/hw/core/sysbus-fdt.c
index 12238570b5e1..de9654f076a6 100644
--- a/hw/core/sysbus-fdt.c
+++ b/hw/core/sysbus-fdt.c
@@ -177,12 +177,11 @@ static void add_fdt_node(SysBusDevice *sbdev, void *opaque)
     exit(1);
 }
 
-void platform_bus_add_all_fdt_nodes(void *fdt, const char *intc, hwaddr addr,
+void platform_bus_add_all_fdt_nodes(void *fdt, PlatformBusDevice *pbus,
+                                    const char *intc, hwaddr addr,
                                     hwaddr bus_size, int irq_start)
 {
     const char platcomp[] = "qemu,platform\0simple-bus";
-    PlatformBusDevice *pbus;
-    DeviceState *dev;
     gchar *node;
 
     assert(fdt);
@@ -202,9 +201,6 @@ void platform_bus_add_all_fdt_nodes(void *fdt, const char *intc, hwaddr addr,
 
     qemu_fdt_setprop_phandle(fdt, node, "interrupt-parent", intc);
 
-    dev = qdev_find_recursive(sysbus_get_default(), TYPE_PLATFORM_BUS_DEVICE);
-    pbus = PLATFORM_BUS_DEVICE(dev);
-
     PlatformBusFDTData data = {
         .fdt = fdt,
         .irq_start = irq_start,
diff --git a/hw/loongarch/virt-fdt-build.c b/hw/loongarch/virt-fdt-build.c
index 7be71e2d7a8a..092502a3ef02 100644
--- a/hw/loongarch/virt-fdt-build.c
+++ b/hw/loongarch/virt-fdt-build.c
@@ -7,6 +7,7 @@
 #include "qemu/guest-random.h"
 #include <libfdt.h>
 #include "hw/acpi/generic_event_device.h"
+#include "hw/core/platform-bus.h"
 #include "hw/core/sysbus-fdt.h"
 #include "hw/intc/loongarch_extioi.h"
 #include "hw/core/loader.h"
@@ -579,7 +580,9 @@ void virt_fdt_setup(LoongArchVirtMachineState *lvms)
 
     fdt_add_rtc_node(lvms, &pch_pic_phandle);
     fdt_add_ged_reset(lvms);
-    platform_bus_add_all_fdt_nodes(machine->fdt, "/platic",
+    platform_bus_add_all_fdt_nodes(machine->fdt,
+                                   PLATFORM_BUS_DEVICE(lvms->platform_bus_dev),
+                                   "/platic",
                                    VIRT_PLATFORM_BUS_BASEADDRESS,
                                    VIRT_PLATFORM_BUS_SIZE,
                                    VIRT_PLATFORM_BUS_IRQ);
diff --git a/hw/riscv/server_platform_ref.c b/hw/riscv/server_platform_ref.c
index 5fa3130a2588..f143091c54e6 100644
--- a/hw/riscv/server_platform_ref.c
+++ b/hw/riscv/server_platform_ref.c
@@ -272,7 +272,9 @@ static void create_fdt_sockets(RISCVServerRefMachineState *s,
     }
 
     aplic_name = riscv_fdt_get_aplic_nodename(memmap[RVSERVER_APLIC_S].base);
-    platform_bus_add_all_fdt_nodes(ms->fdt, aplic_name,
+    platform_bus_add_all_fdt_nodes(ms->fdt,
+                                   PLATFORM_BUS_DEVICE(s->platform_bus_dev),
+                                   aplic_name,
                                    memmap[RVSERVER_PLATFORM_BUS].base,
                                    memmap[RVSERVER_PLATFORM_BUS].size,
                                    RVSERVER_PLATFORM_BUS_IRQ);
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index ca4d5bc05b52..5b91d8ede92c 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -184,7 +184,9 @@ static void create_fdt_socket_plic(RISCVVirtState *s,
                           numa_enabled, socket);
 
     if (!socket) {
-        platform_bus_add_all_fdt_nodes(ms->fdt, plic_name,
+        platform_bus_add_all_fdt_nodes(ms->fdt,
+                                       PLATFORM_BUS_DEVICE(s->platform_bus_dev),
+                                       plic_name,
                                        s->memmap[VIRT_PLATFORM_BUS].base,
                                        s->memmap[VIRT_PLATFORM_BUS].size,
                                        VIRT_PLATFORM_BUS_IRQ);
@@ -346,7 +348,9 @@ static void create_fdt_sockets(RISCVVirtState *s,
     if (s->aia_type != VIRT_AIA_TYPE_NONE) {
         g_autofree char *aplic_name =
             riscv_fdt_get_aplic_nodename(s->memmap[VIRT_APLIC_S].base);
-        platform_bus_add_all_fdt_nodes(ms->fdt, aplic_name,
+        platform_bus_add_all_fdt_nodes(ms->fdt,
+                                       PLATFORM_BUS_DEVICE(s->platform_bus_dev),
+                                       aplic_name,
                                        s->memmap[VIRT_PLATFORM_BUS].base,
                                        s->memmap[VIRT_PLATFORM_BUS].size,
                                        VIRT_PLATFORM_BUS_IRQ);
-- 
2.55.0




