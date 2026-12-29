Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BCC606A684
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:12:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=VTWS39Zy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYrY-0003ui-0C; Tue, 29 Dec 2026 10:11:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYpp-0002cW-H9
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:10:01 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYpn-0006az-UW
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:09:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556993; bh=FhX6LCqyVw7Ckm5tnjiJV9IYHlT2QV75F3UuLy7B4gA=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=VTWS39ZyyTnhuIDLDdIvOZexb0WAb/o5rYgeMpviI+K65nn6mjBdskc7FrYOm2A03
 aSqeoQW/UK8ytJ2dh9gTrGiK3etnfx+DbH68dKlpMSMbrZb4/M+SUPn1cnZX22b24K
 giYVJaEJFMB95HdN9gUlkfL3iTWMLg/WEW74IPno=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:09:53 +0100 (CET)
X-EA-Auth: HO33NUV9PQopf6rxDWXpFyhsiKHWdtb/4UtM9QmMcbmyzlQpuO+VwBd6WD39JqnJvPBoHJgi5FurA3jhMidr6Ax9VBX8Himv
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 076/159] hw/scsi/esp-pci: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:54:07 +0100
Message-ID: <20261229145532.53540-77-philmd@mailo.com>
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

From: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Replace the deprecated device_class_set_legacy_reset() with the
three-phase ResettableClass interface by setting phases.hold directly,
as TYPE_PCI_DEVICE does not implement a parent reset method.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-scsi-resettable-v1-1-5ad16e5754e5@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/scsi/esp-pci.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/esp-pci.c b/hw/scsi/esp-pci.c
index b31ccdbeccb1..dc729b1c84aa 100644
--- a/hw/scsi/esp-pci.c
+++ b/hw/scsi/esp-pci.c
@@ -26,6 +26,7 @@
 #include "qemu/osdep.h"
 #include "hw/pci/pci_device.h"
 #include "hw/core/irq.h"
+#include "hw/core/resettable.h"
 #include "hw/nvram/eeprom93xx.h"
 #include "hw/scsi/esp.h"
 #include "migration/vmstate.h"
@@ -343,9 +344,9 @@ static const MemoryRegionOps esp_pci_io_ops = {
     },
 };
 
-static void esp_pci_hard_reset(DeviceState *dev)
+static void esp_pci_hard_reset_hold(Object *obj, ResetType type)
 {
-    PCIESPState *pci = PCI_ESP(dev);
+    PCIESPState *pci = PCI_ESP(obj);
     ESPState *s = &pci->esp;
 
     esp_hard_reset(s);
@@ -431,6 +432,7 @@ static void esp_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = esp_pci_scsi_realize;
     k->exit = esp_pci_scsi_exit;
@@ -440,7 +442,7 @@ static void esp_pci_class_init(ObjectClass *klass, const void *data)
     k->class_id = PCI_CLASS_STORAGE_SCSI;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
     dc->desc = "AMD Am53c974 PCscsi-PCI SCSI adapter";
-    device_class_set_legacy_reset(dc, esp_pci_hard_reset);
+    rc->phases.hold = esp_pci_hard_reset_hold;
     dc->vmsd = &vmstate_esp_pci_scsi;
 }
 
-- 
2.55.0




