Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92C4E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=iyeSxWUo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYgh-0002vG-IZ; Tue, 29 Dec 2026 10:00:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYfn-0001YQ-On
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 09:59:35 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYfj-0001Vz-5N
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 09:59:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556367; bh=yRyx+1eKXGz1l9k+4lvMrJjediZPOduejGjDYafg5eU=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=iyeSxWUoz3aIDpffSImIYsIEkDRYmydUzlgIbSgBTrLM+Iy7F18dAO56XRSRXE2YK
 lRZiLialPP+QCaO+b1HKOjHT9fFgkOD++FVER/msOM2TMwFSfRK/bU7nCC+rTXUo1h
 poYqOlDAkyk05oWsx0X9CLytZt0F6H0ISyZ6vACQ=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 15:59:27 +0100 (CET)
X-EA-Auth: 9kACXEWByfyiqHqDna2wYBSzQBb7de6WAV2+jwkb4FU4YVGiOMt4Q2ubXeh5rbMJCnW7NHR4lIxYjCd7UiF9155DRxZd5yah
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 021/159] hw/cxl/switch-mailbox-cci: Convert to Resettable
 interface
Date: Tue, 29 Dec 2026 15:53:12 +0100
Message-ID: <20261229145532.53540-22-philmd@mailo.com>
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

From: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Replace the deprecated device_class_set_legacy_reset() with the
three-phase ResettableClass interface, chaining the hold phase to the
parent class for consistency with other CXL devices.

Reviewed-by: Anisa Su <anisa.su@samsung.com>
Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Acked-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Message-ID: <20261202-cxl-resettable-v2-1-18362e101f79@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 include/hw/cxl/cxl_device.h |  5 +++++
 hw/cxl/switch-mailbox-cci.c | 15 ++++++++++++---
 2 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/include/hw/cxl/cxl_device.h b/include/hw/cxl/cxl_device.h
index 608d05165a2b..35a2712e6a7b 100644
--- a/include/hw/cxl/cxl_device.h
+++ b/include/hw/cxl/cxl_device.h
@@ -827,6 +827,11 @@ struct CSWMBCCIDev {
     CXLCCI *cci;
 };
 
+struct CSWMBCCIClass {
+    PCIDeviceClass parent_class;
+    ResettablePhases parent_phases;
+};
+
 #define TYPE_CXL_SWITCH_MAILBOX_CCI "cxl-switch-mailbox-cci"
 OBJECT_DECLARE_TYPE(CSWMBCCIDev, CSWMBCCIClass, CXL_SWITCH_MAILBOX_CCI)
 
diff --git a/hw/cxl/switch-mailbox-cci.c b/hw/cxl/switch-mailbox-cci.c
index 5ba587b4e557..157f6f6cba93 100644
--- a/hw/cxl/switch-mailbox-cci.c
+++ b/hw/cxl/switch-mailbox-cci.c
@@ -19,9 +19,14 @@
 
 #define CXL_SWCCI_MSIX_MBOX 3
 
-static void cswmbcci_reset(DeviceState *dev)
+static void cswmbcci_reset_hold(Object *obj, ResetType type)
 {
-    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(dev);
+    CSWMBCCIDev *cswmb = CXL_SWITCH_MAILBOX_CCI(obj);
+    CSWMBCCIClass *ccc = CXL_SWITCH_MAILBOX_CCI_GET_CLASS(obj);
+
+    if (ccc->parent_phases.hold) {
+        ccc->parent_phases.hold(obj, type);
+    }
     cxl_device_register_init_swcci(cswmb, CXL_SWCCI_MSIX_MBOX);
 }
 
@@ -76,6 +81,8 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
     PCIDeviceClass *pc = PCI_DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
+    CSWMBCCIClass *ccc = CXL_SWITCH_MAILBOX_CCI_CLASS(oc);
 
     pc->realize = cswbcci_realize;
     pc->exit = cswmbcci_exit;
@@ -90,7 +97,8 @@ static void cswmbcci_class_init(ObjectClass *oc, const void *data)
     pc->device_id = 0xa123;
     pc->revision = 0;
     dc->desc = "CXL Switch Mailbox CCI";
-    device_class_set_legacy_reset(dc, cswmbcci_reset);
+    resettable_class_set_parent_phases(rc, NULL, cswmbcci_reset_hold, NULL,
+                                       &ccc->parent_phases);
     device_class_set_props(dc, cxl_switch_cci_props);
 }
 
@@ -98,6 +106,7 @@ static const TypeInfo cswmbcci_info = {
     .name = TYPE_CXL_SWITCH_MAILBOX_CCI,
     .parent = TYPE_PCI_DEVICE,
     .class_init = cswmbcci_class_init,
+    .class_size = sizeof(CSWMBCCIClass),
     .instance_size = sizeof(CSWMBCCIDev),
     .interfaces = (const InterfaceInfo[]) {
         { INTERFACE_PCIE_DEVICE },
-- 
2.55.0




