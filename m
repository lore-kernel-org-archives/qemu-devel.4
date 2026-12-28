Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ABE1606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:16:46 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi5oX-0008NV-Kj; Mon, 28 Dec 2026 03:10:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xi5oW-0008Kz-8C
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 03:10:40 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xi5oS-0003SM-OE
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 03:10:39 -0500
Received: from loongson.cn (unknown [10.40.46.54])
 by gateway (Coremail) with SMTP id _____8BxW_ArGTJr8eQsAA--.15153S3;
 Mon, 28 Dec 2026 16:09:15 +0800 (CST)
Received: from fedora.loongson.cn (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJDxE+QqGTJrezZDAA--.62545S5;
 Mon, 28 Dec 2026 16:09:15 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: qemu-devel@nongnu.org
Cc: Yemu Lu <luyemu@loongson.cn>
Subject: [PULL 23/24] target/loongarch: Add ACPI PCI hotplug support
Date: Mon, 28 Dec 2026 16:10:31 +0800
Message-ID: <20261228081032.2627954-24-maobibo@loongson.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228081032.2627954-1-maobibo@loongson.cn>
References: <20261228081032.2627954-1-maobibo@loongson.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJDxE+QqGTJrezZDAA--.62545S5
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxZry8Cr4fXw47AF47AF1fGrX_yoWrAw18pF
 WkZFs2vr1UWF1xJ393tr98WF15Jrn2kasF9F4Iyr1FkrnrGr18ZF10y3yDuFyYy397Xayq
 93Z8Gayj9a1kJwcCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUkab4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Ar0_tr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Cr0_Gr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAF
 wI0_Gr1j6F4UJwAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCFFI
 0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWrXVW3AwAv7VC2z280
 aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20x
 vY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I
 3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIx
 AIcVC0I7IYx2IY67AKxVW5JVW7JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAI
 cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2js
 IEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07j7qXQUUUUU=
Received-SPF: pass client-ip=114.242.206.163; envelope-from=maobibo@loongson.cn;
 helo=mail.loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PCI hotplug can be based on PCIe hotplug or ACPI hotplug. This patch
adds ACPI-based PCI hotplug support. By default, PCIe hotplug is used
for compatibility reasons.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
Reviewed-by: Yemu Lu <luyemu@loongson.cn>
---
 hw/loongarch/Kconfig           |  2 ++
 hw/loongarch/virt-acpi-build.c | 20 ++++++++++++++++++++
 hw/loongarch/virt.c            |  9 +++++++++
 include/hw/loongarch/virt.h    |  1 +
 4 files changed, 32 insertions(+)

diff --git a/hw/loongarch/Kconfig b/hw/loongarch/Kconfig
index 8024ddf1f3..74f5666cf6 100644
--- a/hw/loongarch/Kconfig
+++ b/hw/loongarch/Kconfig
@@ -20,6 +20,8 @@ config LOONGARCH_VIRT
     select SMBIOS
     select ACPI_CPU_HOTPLUG
     select ACPI_PCI
+    select ACPI_PCIHP
+    select ACPI_PCI_BRIDGE
     select ACPI_HW_REDUCED
     select FW_CFG_DMA
     select DIMM
diff --git a/hw/loongarch/virt-acpi-build.c b/hw/loongarch/virt-acpi-build.c
index f8911b38fa..be094153d2 100644
--- a/hw/loongarch/virt-acpi-build.c
+++ b/hw/loongarch/virt-acpi-build.c
@@ -343,6 +343,8 @@ build_la_ged_aml(Aml *dsdt, MachineState *machine)
     uint32_t event;
     LoongArchVirtMachineState *lvms = LOONGARCH_VIRT_MACHINE(machine);
     CPUHotplugFeatures opts;
+    Aml *scope;
+    uint32_t bsel;
 
     build_ged_aml(dsdt, "\\_SB."GED_DEVICE,
                   HOTPLUG_HANDLER(lvms->acpi_ged),
@@ -366,6 +368,24 @@ build_la_ged_aml(Aml *dsdt, MachineState *machine)
                        AML_GED_EVT_CPU_SCAN_METHOD, AML_SYSTEM_MEMORY);
     }
 
+    if (event & ACPI_GED_PCI_HOTPLUG_EVT) {
+        build_acpi_pci_hotplug(dsdt, AML_SYSTEM_MEMORY, VIRT_GED_PCIHP_ADDR);
+
+        scope = aml_scope("\\_SB.PCI0");
+        aml_append(scope, build_pci_bridge_edsm());
+        build_append_pci_bus_devices(scope, lvms->gpex.bus);
+        bsel = object_property_get_uint(OBJECT(lvms->gpex.bus),
+                                        ACPI_PCIHP_PROP_BSEL, &error_abort);
+        if (bsel != UINT32_MAX) {
+            build_append_pcihp_slots(scope, lvms->gpex.bus);
+        }
+
+        build_append_pcihp_resources(scope, VIRT_GED_PCIHP_ADDR,
+                                                 ACPI_PCIHP_SIZE);
+        build_append_notification_callback(scope, lvms->gpex.bus);
+        aml_append(dsdt, scope);
+    }
+
     acpi_dsdt_add_power_button(dsdt);
 }
 
diff --git a/hw/loongarch/virt.c b/hw/loongarch/virt.c
index c67dad095a..ec32a284f0 100644
--- a/hw/loongarch/virt.c
+++ b/hw/loongarch/virt.c
@@ -277,6 +277,7 @@ static DeviceState *create_acpi_ged(DeviceState *pch_pic,
     MachineState *ms = MACHINE(lvms);
     MachineClass *mc = MACHINE_GET_CLASS(lvms);
     uint32_t event = ACPI_GED_PWR_DOWN_EVT;
+    bool acpi_pcihp;
 
     if (ms->ram_slots) {
         event |= ACPI_GED_MEM_HOTPLUG_EVT;
@@ -288,6 +289,8 @@ static DeviceState *create_acpi_ged(DeviceState *pch_pic,
 
     dev = qdev_new(TYPE_ACPI_GED);
     qdev_prop_set_uint32(dev, "ged-event", event);
+    object_property_set_link(OBJECT(dev), "bus", OBJECT(lvms->gpex.bus),
+                             &error_fatal);
     sysbus_realize_and_unref(SYS_BUS_DEVICE(dev), &error_fatal);
 
     /* ged event */
@@ -301,6 +304,12 @@ static DeviceState *create_acpi_ged(DeviceState *pch_pic,
         sysbus_mmio_map(SYS_BUS_DEVICE(dev), 3, VIRT_GED_CPUHP_ADDR);
     }
 
+    acpi_pcihp = object_property_get_bool(OBJECT(dev),
+                                          ACPI_PM_PROP_ACPI_PCIHP_BRIDGE, NULL);
+    if (acpi_pcihp) {
+        sysbus_mmio_map(SYS_BUS_DEVICE(dev), 4, VIRT_GED_PCIHP_ADDR);
+    }
+
     sysbus_connect_irq(SYS_BUS_DEVICE(dev), 0,
                        qdev_get_gpio_in(pch_pic, VIRT_SCI_IRQ - VIRT_GSI_BASE));
     return dev;
diff --git a/include/hw/loongarch/virt.h b/include/hw/loongarch/virt.h
index d39a9bbf5d..441bca8bf4 100644
--- a/include/hw/loongarch/virt.h
+++ b/include/hw/loongarch/virt.h
@@ -74,6 +74,7 @@
 #define VIRT_GED_MEM_ADDR       QEMU_ALIGN_UP(VIRT_GED_EVT_ADDR + ACPI_GED_EVT_SEL_LEN, 4)
 #define VIRT_GED_REG_ADDR       QEMU_ALIGN_UP(VIRT_GED_MEM_ADDR + MEMORY_HOTPLUG_IO_LEN, 4)
 #define VIRT_GED_CPUHP_ADDR     QEMU_ALIGN_UP(VIRT_GED_REG_ADDR + ACPI_GED_REG_COUNT, 4)
+#define VIRT_GED_PCIHP_ADDR     QEMU_ALIGN_UP(VIRT_GED_CPUHP_ADDR + ACPI_CPU_HOTPLUG_REG_LEN, 4)
 
 /*
  * GSI_BASE is hard-coded with 64 in linux kernel, else kernel fails to boot
-- 
2.54.0


