Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E088D606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=QVVHgi0C
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYl4-0003rj-Gi; Tue, 29 Dec 2026 10:05:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYkx-0003Oy-Kx
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:04:56 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYkv-0006dt-OL
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:04:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556692; bh=nmW8mcd7YvaGMiD+r2+nZoD6OgOQiFBjLRn2mF+xBtY=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=QVVHgi0CEfzY5hfpRoseTbLiITarQ/UUPa8rFDQX6PK56sf1FpKpgG+iraDyLoicI
 I7X3TPhcKv7bjTwgaBZiRtXmoNTkfLuDpXeYdJfYhU7TYm1MR1vWrCCAeygydnj++7
 JE0brnB+unGWdU6QcsEwYDQsGn1wKDBUMoykM4YE=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:04:51 +0100 (CET)
X-EA-Auth: xO8gFq8du61xUEsT9qDM/AlaAxq9WMjBsxs1HdV/pWtsPLtV96+oYqgFanixXhAIjbtv6P1L10E11PuqTKl2G4mATaC68Ae1
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 050/159] hw/isa/vt82c686: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:53:41 +0100
Message-ID: <20261229145532.53540-51-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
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

From: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase for the VIA PM,
Super I/O, and ISA bridge devices.

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Message-ID: <20261201-isa-resettable-v2-4-9e16fad75111@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/isa/vt82c686.c | 37 ++++++++++++++++++++-----------------
 1 file changed, 20 insertions(+), 17 deletions(-)

diff --git a/hw/isa/vt82c686.c b/hw/isa/vt82c686.c
index 99be41d0adfb..c41e1feba195 100644
--- a/hw/isa/vt82c686.c
+++ b/hw/isa/vt82c686.c
@@ -174,9 +174,9 @@ static void pm_tmr_timer(ACPIREGS *ar)
     pm_update_sci(s);
 }
 
-static void via_pm_reset(DeviceState *d)
+static void via_pm_reset_hold(Object *obj, ResetType type)
 {
-    ViaPMState *s = VIA_PM(d);
+    ViaPMState *s = VIA_PM(obj);
 
     memset(s->dev.config + PCI_CONFIG_HEADER_SIZE, 0,
            PCI_CONFIG_SPACE_SIZE - PCI_CONFIG_HEADER_SIZE);
@@ -224,6 +224,7 @@ static void via_pm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     const ViaPMInitInfo *info = data;
 
     k->realize = via_pm_realize;
@@ -232,7 +233,7 @@ static void via_pm_class_init(ObjectClass *klass, const void *data)
     k->device_id = info->device_id;
     k->class_id = PCI_CLASS_BRIDGE_OTHER;
     k->revision = 0x40;
-    device_class_set_legacy_reset(dc, via_pm_reset);
+    rc->phases.hold = via_pm_reset_hold;
     /* Reason: part of VIA south bridge, does not exist stand alone */
     dc->user_creatable = false;
     dc->vmsd = &vmstate_acpi;
@@ -419,9 +420,9 @@ static const MemoryRegionOps vt82c686b_superio_cfg_ops = {
     },
 };
 
-static void vt82c686b_superio_reset(DeviceState *dev)
+static void vt82c686b_superio_reset_hold(Object *obj, ResetType type)
 {
-    ViaSuperIOState *s = VIA_SUPERIO(dev);
+    ViaSuperIOState *s = VIA_SUPERIO(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
     /* Device ID */
@@ -458,10 +459,10 @@ static void vt82c686b_superio_init(Object *obj)
 
 static void vt82c686b_superio_class_init(ObjectClass *klass, const void *data)
 {
-    DeviceClass *dc = DEVICE_CLASS(klass);
     ISASuperIOClass *sc = ISA_SUPERIO_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, vt82c686b_superio_reset);
+    rc->phases.hold = vt82c686b_superio_reset_hold;
     sc->serial.count = 2;
     sc->parallel.count = 1;
     sc->ide.count = 0; /* emulated by via-ide */
@@ -535,9 +536,9 @@ static const MemoryRegionOps vt8231_superio_cfg_ops = {
     },
 };
 
-static void vt8231_superio_reset(DeviceState *dev)
+static void vt8231_superio_reset_hold(Object *obj, ResetType type)
 {
-    ViaSuperIOState *s = VIA_SUPERIO(dev);
+    ViaSuperIOState *s = VIA_SUPERIO(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
     /* Device ID */
@@ -567,10 +568,10 @@ static void vt8231_superio_init(Object *obj)
 
 static void vt8231_superio_class_init(ObjectClass *klass, const void *data)
 {
-    DeviceClass *dc = DEVICE_CLASS(klass);
     ISASuperIOClass *sc = ISA_SUPERIO_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, vt8231_superio_reset);
+    rc->phases.hold = vt8231_superio_reset_hold;
     sc->serial.count = 1;
     sc->parallel.count = 1;
     sc->ide.count = 0; /* emulated by via-ide */
@@ -805,9 +806,9 @@ static void vt82c686b_write_config(PCIDevice *d, uint32_t addr,
     }
 }
 
-static void vt82c686b_isa_reset(DeviceState *dev)
+static void vt82c686b_isa_reset_hold(Object *obj, ResetType type)
 {
-    ViaISAState *s = VIA_ISA(dev);
+    ViaISAState *s = VIA_ISA(obj);
     uint8_t *pci_conf = s->dev.config;
 
     pci_set_long(pci_conf + PCI_CAPABILITY_LIST, 0x000000c0);
@@ -837,6 +838,7 @@ static void vt82c686b_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = via_isa_realize;
     k->config_write = vt82c686b_write_config;
@@ -844,7 +846,7 @@ static void vt82c686b_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_VIA_82C686B_ISA;
     k->class_id = PCI_CLASS_BRIDGE_ISA;
     k->revision = 0x40;
-    device_class_set_legacy_reset(dc, vt82c686b_isa_reset);
+    rc->phases.hold = vt82c686b_isa_reset_hold;
     dc->desc = "ISA bridge";
     dc->vmsd = &vmstate_via;
     /* Reason: part of VIA VT82C686 southbridge, needs to be wired up */
@@ -874,9 +876,9 @@ static void vt8231_write_config(PCIDevice *d, uint32_t addr,
     }
 }
 
-static void vt8231_isa_reset(DeviceState *dev)
+static void vt8231_isa_reset_hold(Object *obj, ResetType type)
 {
-    ViaISAState *s = VIA_ISA(dev);
+    ViaISAState *s = VIA_ISA(obj);
     uint8_t *pci_conf = s->dev.config;
 
     pci_set_long(pci_conf + PCI_CAPABILITY_LIST, 0x000000c0);
@@ -902,6 +904,7 @@ static void vt8231_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = via_isa_realize;
     k->config_write = vt8231_write_config;
@@ -909,7 +912,7 @@ static void vt8231_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_VIA_8231_ISA;
     k->class_id = PCI_CLASS_BRIDGE_ISA;
     k->revision = 0x10;
-    device_class_set_legacy_reset(dc, vt8231_isa_reset);
+    rc->phases.hold = vt8231_isa_reset_hold;
     dc->desc = "ISA bridge";
     dc->vmsd = &vmstate_via;
     /* Reason: part of VIA VT8231 southbridge, needs to be wired up */
-- 
2.55.0




