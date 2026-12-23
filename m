Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1ACE606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GGIF34oQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJDB-00052f-5A; Wed, 23 Dec 2026 05:04:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgJD9-00052G-6P
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:04:43 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgJD5-00081N-Qv
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:04:42 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f5a104417eso13065955ad.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 02:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1798020278; x=1798625078; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vF3qxE0dISXZPOqlbufnMAabCq3+e2NICrO/9Gfb8to=;
 b=GGIF34oQxxPuG1Pl3yfmAuW/opHXFn8ddWiV/RWR5pHplsftzu5CTH5f9qP6xHb1OX
 AknDf1mCNkH54d0crjfWYvygCS/qTK5r496gG7XMSOcat143oL5ERuh2yTTJq+B+YC9v
 WfDXsU5KjooteTHfS4pkwIcHH1iefkBn7L3kuH36t5JqFNgvlTfaj88H9WLIYiWqij+b
 3KGcmrsyvaYFF8KSDn8gHsherf/itnSbdYD+Jo8tJS70Pe3jrACtCZvs7aD6gDYZlUH9
 YojvwEMrFkU4wpcQE55opFecZS+FTMppHx0H8c5Gt/VaVynTB3aMGh0t4+dGIDWcTZm6
 eKEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798020278; x=1798625078;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vF3qxE0dISXZPOqlbufnMAabCq3+e2NICrO/9Gfb8to=;
 b=d0WVOGDHN4Nvs2j3+9RtiTbK9nx+VDKvcol0FUM5cJ8aXv6M2EqYjlK7V7oDCOi/pP
 JDyWJ6cO16ml7wx1SIHji94JScYVCfaCX5aO57+SraMa30m51d+GfinF1+JcUbFTMUFn
 wWUhKAjAJZT4gVMKXlozAycuJNj3HbKmOJtQr4xgS1SwtJxqgKkMEXQ3hAZ8nkqCSWZ8
 ox3m6aTu3jvPSChHhFxbhL3D0KXrQCqAHlzis5ABBBP2i8VW/xuVqzgj1saq/dXNEKMU
 w5cbt2xEyhEBfOdS7ZbnUQPwyeCq2n8zxHGg3lhnGNUrwNODgApSZQdg7r7ubBKG3f6h
 h9TQ==
X-Gm-Message-State: AB4q+uF+PGnKEc4xEkif/SeCL9FP9eH3CMLYkcmCXHN3ECf6ghk558h6
 HVRq3DHIK8gg3S4I0/gaUf57oTai3EWlcV3ExUTDSIqCdAD3aOVGdNcL2H9OefNAlcudCKezGa4
 Isb4idNc=
X-Gm-Gg: AZFdTZen522S8jAek0RuV+v33tfCdALeQS9seRtXVC8n0y2Z4zYwpqjicpstDct3CUM
 HQuGOGqDEkvXvNbJJlP1SofldwpklrBD+iG54Q0gjevZTZNmEnnZW5ZRgVRAhxLYa0vWUZWAVkN
 qr+uIt4sLRwMooL9mayoiy5JWxssj7hYcSM1t/uwcT1IA/MpaD93Ik/MpnGNjVedv9wo/q21ipT
 6iINu8P3XPdhO4QqmVAOwc6yw0HBrUWGMDM9k3SYAXjbZwd8ibEExrODXKDEbQF2cTI2K0whPy9
 vhtQ31j3yAbyjcImKmUtGxP+Te13Lq9WBTboJXSMETN2TwQsqfBbPWBM6omfxQ64zTq/J/Bw22g
 GWe8s/+jHaku7K2YY4jmaqh9Cor1qvtF3tS+4LIIb/0XGw0anZePq8j7wGYLMduFZSEjDIGMm76
 rQziGGosMJ3Jq79z39JM2+WCKeSTXEsGsilZ8O/3IN/YKmXu35rG7fQrJOjA/FRjMV43kMdTcy5
 A7qXg4riHoYCPuBSDx+QzQleWt6XnTQanHHW3ElhFC8ZCJZ8sowJvJbIj1GnR+fyqpKpIHRiifK
 tjdopmcnY4hjI57rS4XhZ8GKa5QfZvGBNE0y3Mz5ZHGhp4HsdyfiXPwAIzb4ksDShu6g
X-Received: by 2002:a17:902:e551:b0:2f5:3b47:af04 with SMTP id
 d9443c01a7336-2f771577258mr31123015ad.0.1798020278300; 
 Wed, 23 Dec 2026 02:04:38 -0800 (PST)
Received: from n37-012-226.byted.org ([115.190.40.8])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212433sm89386315ad.15.2026.12.23.02.04.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 02:04:37 -0800 (PST)
From: Qingwei Hu <qingwei.hu@bytedance.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 david@kernel.org, mst@redhat.com, pbonzini@redhat.com
Subject: [PATCH 2/3] hw/riscv/virt: Enable virtio-pmem-pci on RV64
Date: Wed, 23 Dec 2026 18:04:16 +0800
Message-Id: <f0f796c2c9e9a03c6c2cb20617e5ac4b4f545bf2.1798018851.git.qingwei.hu@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1798018851.git.qingwei.hu@bytedance.com>
References: <cover.1798018851.git.qingwei.hu@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=qingwei.hu@bytedance.com; helo=mail-pl1-x62c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable virtio-pmem on the RV64 virt machine and route virtio PCI
memory devices through the common virtio-md callbacks.

Let the memory device and PCI layers check the device memory window
and bus hotplug support. This allows hotplug behind a PCIe root port
while virtio-pmem continues to reject unplug requests.
Report unsupported device types in both the unplug request and the
unplug callbacks.

AI-used-for: code
Signed-off-by: Qingwei Hu <qingwei.hu@bytedance.com>
---
 hw/riscv/Kconfig |  1 +
 hw/riscv/virt.c  | 45 +++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)

diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index 8046745f79..74136c45a7 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -69,6 +69,7 @@ config RISCV_VIRT
     select SIFIVE_TEST
     select SMBIOS
     select VIRTIO_MMIO
+    select VIRTIO_PMEM_SUPPORTED if RISCV64
     select FW_CFG_DMA
     select PLATFORM_BUS
     select ACPI
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index 4a61e1be5b..981d99c7b2 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -62,6 +62,7 @@
 #include "hw/acpi/aml-build.h"
 #include "qapi/qapi-type-infos-common.h"
 #include "hw/virtio/virtio-iommu.h"
+#include "hw/virtio/virtio-md-pci.h"
 #include "hw/uefi/var-service-api.h"
 
 #include "aia.h"
@@ -1147,6 +1148,10 @@ virt_machine_get_hotplug_handler(MachineState *machine, DeviceState *dev)
     MachineClass *mc = MACHINE_GET_CLASS(machine);
     RISCVVirtState *s = RISCV_VIRT_MACHINE(machine);
 
+    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_MD_PCI)) {
+        return HOTPLUG_HANDLER(machine);
+    }
+
     if (device_is_dynamic_sysbus(mc, dev) ||
         object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_IOMMU_PCI) ||
         object_dynamic_cast(OBJECT(dev), TYPE_RISCV_IOMMU_PCI)) {
@@ -1157,11 +1162,48 @@ virt_machine_get_hotplug_handler(MachineState *machine, DeviceState *dev)
     return NULL;
 }
 
+static void virt_machine_device_pre_plug_cb(const HotplugHandler *hotplug_dev,
+                                            DeviceState *dev, Error **errp)
+{
+    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_MD_PCI)) {
+        virtio_md_pci_pre_plug(VIRTIO_MD_PCI(dev), MACHINE(hotplug_dev), errp);
+    }
+}
+
+static void
+virt_machine_device_unplug_request_cb(const HotplugHandler *hotplug_dev,
+                                      DeviceState *dev, Error **errp)
+{
+    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_MD_PCI)) {
+        virtio_md_pci_unplug_request(VIRTIO_MD_PCI(dev), MACHINE(hotplug_dev),
+                                     errp);
+    } else {
+        error_setg(errp, "RISC-V virt does not support unplugging %s",
+                   object_get_typename(OBJECT(dev)));
+    }
+}
+
+static void virt_machine_device_unplug_cb(const HotplugHandler *hotplug_dev,
+                                          DeviceState *dev, Error **errp)
+{
+    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_MD_PCI)) {
+        virtio_md_pci_unplug(VIRTIO_MD_PCI(dev), MACHINE(hotplug_dev), errp);
+    } else {
+        error_setg(errp, "RISC-V virt does not support unplugging %s",
+                   object_get_typename(OBJECT(dev)));
+    }
+}
+
 static void virt_machine_device_plug_cb(const HotplugHandler *hotplug_dev,
                                         DeviceState *dev, Error **errp)
 {
     RISCVVirtState *s = RISCV_VIRT_MACHINE(hotplug_dev);
 
+    if (object_dynamic_cast(OBJECT(dev), TYPE_VIRTIO_MD_PCI)) {
+        virtio_md_pci_plug(VIRTIO_MD_PCI(dev), MACHINE(hotplug_dev), errp);
+        return;
+    }
+
     if (s->platform_bus_dev) {
         MachineClass *mc = MACHINE_GET_CLASS(s);
 
@@ -1203,6 +1245,9 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
     assert(!mc->get_hotplug_handler);
     mc->get_hotplug_handler = virt_machine_get_hotplug_handler;
 
+    hc->pre_plug = virt_machine_device_pre_plug_cb;
+    hc->unplug_request = virt_machine_device_unplug_request_cb;
+    hc->unplug = virt_machine_device_unplug_cb;
     hc->plug = virt_machine_device_plug_cb;
 
     machine_class_allow_dynamic_sysbus_dev(mc, TYPE_RAMFB_DEVICE);

