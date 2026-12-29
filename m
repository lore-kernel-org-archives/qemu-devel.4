Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B36606A684
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=UnTp+fmD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYki-0002gh-6A; Tue, 29 Dec 2026 10:04:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYkQ-0002LK-9h
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:04:22 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYkM-0006cg-HR
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:04:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556657; bh=0zm0Vud+4Rhyu/U7rdwbZGZVvzhLj9O3VAGbiYDC5Ug=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=UnTp+fmDEtzbs0L0O6s2G510yIL8zAPa586BAJYMMPH02g/kJ/vnQeyhst2lLEQVb
 Ak/U4LlasV+yTbQxWEUVGJZVMO+n5wCXwhFV/6Gh76i4Sw5CCQkoMiihNdAIKS0KdN
 C0zKgVHGqvZKHo4xkSzrhi+QRCqP7OBcCUnDX3hk=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:04:16 +0100 (CET)
X-EA-Auth: 6xNGznaoidetxBe6QZPyz+ZPUqTGlkye4mNN7RJ8tIq0ZRUb1fjMVfwztIrXlypqHd89VEASsvnxeJ4aAOfFZOT6k//it0Gf
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 047/159] hw/isa/lpc_ich9: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:53:38 +0100
Message-ID: <20261229145532.53540-48-philmd@mailo.com>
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
Resettable interface by implementing the hold phase in
ich9_lpc_reset_hold().

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Message-ID: <20261201-isa-resettable-v2-1-9e16fad75111@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/isa/lpc_ich9.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/isa/lpc_ich9.c b/hw/isa/lpc_ich9.c
index b55b5136a385..d9bbb6e78414 100644
--- a/hw/isa/lpc_ich9.c
+++ b/hw/isa/lpc_ich9.c
@@ -588,9 +588,9 @@ static void ich9_lpc_config_write(PCIDevice *d,
     }
 }
 
-static void ich9_lpc_reset(DeviceState *qdev)
+static void ich9_lpc_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *d = PCI_DEVICE(qdev);
+    PCIDevice *d = PCI_DEVICE(obj);
     ICH9LPCState *lpc = ICH9_LPC_DEVICE(d);
     uint32_t rcba_old = pci_get_long(d->config + ICH9_LPC_RCBA);
     int i;
@@ -870,6 +870,7 @@ static void ich9_lpc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     HotplugHandlerClass *hc = HOTPLUG_HANDLER_CLASS(klass);
     AcpiDeviceIfClass *adevc = ACPI_DEVICE_IF_CLASS(klass);
     AcpiDevAmlIfClass *amldevc = ACPI_DEV_AML_IF_CLASS(klass);
@@ -878,7 +879,7 @@ static void ich9_lpc_class_init(ObjectClass *klass, const void *data)
     static const uint8_t acpi_disable_cmd = ICH9_APM_ACPI_DISABLE;
 
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
-    device_class_set_legacy_reset(dc, ich9_lpc_reset);
+    rc->phases.hold = ich9_lpc_reset_hold;
     k->realize = ich9_lpc_realize;
     dc->vmsd = &vmstate_ich9_lpc;
     device_class_set_props(dc, ich9_lpc_properties);
-- 
2.55.0




