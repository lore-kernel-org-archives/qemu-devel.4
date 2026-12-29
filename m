Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3954606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=ol10+RDn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYpJ-00013V-Kz; Tue, 29 Dec 2026 10:09:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYmx-0006ol-Hs
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:07:06 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYmt-0006wy-Nl
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:06:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556813; bh=HYpd+rXQk7Qk/X5yANxOxM4j/wW+y1ibj0fmUAhEf6E=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=ol10+RDn+PPaZ3pRB+6Ba8W6KOKyhf0g6Ahn+tDyFHFghQMthBxVuIjsWo204ZGK2
 yW+Eo1fWQ3OKtuiatZNx5QURWY3kJ8ACQyBOXvY/gAv2t45TdWPbsDGbtT6l1nWx2+
 d5MQ7SXcfgLE1axQALjaNO5VD2ITNlM0i6KPj+fM=
Received: by be1-6.in.mailobj.net [192.168.91.16] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:06:53 +0100 (CET)
X-EA-Auth: KV1JiagEQ/OwHIxFlJ9Oo3Vdlc2k3OPdzCR4vZSMlDJMYQlQXwJ2r9oi2uBJTb6w7MJ4WK6EWSSDk/pzle8BYJtW/eK4Kfxp
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 060/159] hw/pci-bridge: Convert gen_pcie_downstream_port to
 Resettable interface
Date: Tue, 29 Dec 2026 15:53:51 +0100
Message-ID: <20261229145532.53540-61-philmd@mailo.com>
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

Replace the deprecated device_class_set_legacy_reset() in
gen_pcie_downstream_port.c with the ResettableClass hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261127-pci-bridge-resettable-v1-1-cdf15c9252c5@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/pci-bridge/gen_pcie_downstream_port.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/hw/pci-bridge/gen_pcie_downstream_port.c b/hw/pci-bridge/gen_pcie_downstream_port.c
index 3084a208a851..d7f4399202e0 100644
--- a/hw/pci-bridge/gen_pcie_downstream_port.c
+++ b/hw/pci-bridge/gen_pcie_downstream_port.c
@@ -21,6 +21,7 @@
 #include "hw/pci/pcie_port.h"
 #include "hw/core/qdev-properties.h"
 #include "hw/core/qdev-properties-system.h"
+#include "hw/core/resettable.h"
 #include "migration/vmstate.h"
 #include "qom/object.h"
 
@@ -69,14 +70,14 @@ static void gen_downstream_write_config(PCIDevice *d, uint32_t address,
     pcie_aer_write_config(d, address, val, len);
 }
 
-static void gen_downstream_reset(DeviceState *qdev)
+static void gen_downstream_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *d = PCI_DEVICE(qdev);
+    PCIDevice *d = PCI_DEVICE(obj);
 
     pcie_cap_deverr_reset(d);
     pcie_cap_slot_reset(d);
     pcie_cap_arifwd_reset(d);
-    pci_bridge_reset(qdev);
+    pci_bridge_reset(DEVICE(obj));
 }
 
 static void gen_downstream_realize(PCIDevice *d, Error **errp)
@@ -170,6 +171,7 @@ static void gen_pcie_downstream_port_class_init(ObjectClass *klass,
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->config_write = gen_downstream_write_config;
     k->realize = gen_downstream_realize;
@@ -178,7 +180,7 @@ static void gen_pcie_downstream_port_class_init(ObjectClass *klass,
     k->device_id = PCI_DEVICE_ID_REDHAT_PCIE_DSP;
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
     dc->desc = "PCI Express Downstream Port";
-    device_class_set_legacy_reset(dc, gen_downstream_reset);
+    rc->phases.hold = gen_downstream_reset_hold;
     dc->vmsd = &vmstate_gen_pcie_downstream_port;
     device_class_set_props(dc, gen_pcie_downstream_port_props);
 }
-- 
2.55.0




