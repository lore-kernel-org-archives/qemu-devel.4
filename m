Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F92606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6QGyfw1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi7qq-0002DF-Pi; Mon, 28 Dec 2026 05:21:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xi7qc-0002C1-HU
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:20:59 -0500
Received: from mail-dy2-x0a.google.com ([2607:f8b0:4864:36::a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <w1355457260@gmail.com>)
 id 1xi7qa-0008Nw-7u
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 05:20:58 -0500
Received: by mail-dy2-x0a.google.com with SMTP id
 5a478bee46e88-38753d0732aso2091761eec.1
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 02:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798453254; x=1799058054; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=g2zbDuIoxPtEPAU4TRMA3JKLuTZNqKRSNwCsP88v/Ww=;
 b=G6QGyfw1tl3G7nWGJL77SFrdgNvkCZfjD9CN5j5YVsXMxw93Xdym2jYfwhOYsN6dR0
 G4Mz+PlDW2JfZczD6A3pg/nevBm20QoLK7JEMTJ2mkcIq/isZ/s9UWA6yjJCe3SNzrvG
 TiD/QL6BfdzZ3BiYztef2nxLWbi9uPKPFhyOtAOQoe8y6Ygx/PYLkwO+eKPf0o7740A8
 CPQ8rdH5jcvax9W65jhdN5DKRW+v8tCTxB9YOARkPU+05r92kELW3WWs6FtvoI8GLApl
 7/1ZPkAT92Pi+UzBduW31WkrkLuTMe79Aaw3lQuDE/wV2GETTr7b88f6I7Wc4gnUBaLx
 5FKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798453254; x=1799058054;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=g2zbDuIoxPtEPAU4TRMA3JKLuTZNqKRSNwCsP88v/Ww=;
 b=p8WLMVoA+tQqvo5+OUguU+eZboc6ohQbpGpglwhckfB1sQqgYlJhED58PY6QCFkVg1
 UM+b+BFOqL6SOeCNAVh8OIDQypK9jujJzejqmjxXrptzGu4Y8feQmT3J+lInen2czXyc
 fqesrIUVacbqiKrREEXmDZQms/1bDrwFJ0UrCEG3AIMjfqYS2JzhdlyuViVn+ZLB9Nhd
 Ac/3Yl5b1NG/FV8cjWp4952n5TuFGFC+tn8oGkaQObLSpcJQmQejqHXtS02VLSyr7YRJ
 dVz7q02QV5nH7delAcoLn2ULqGDJ/u9Tmi2rgn3zbO1L2rVhfF+TMQgLmZZbLfInN8P4
 rTZA==
X-Gm-Message-State: AB4q+uEdkKaDu9dG7PMQKGZQk8hxPBsK3MS/gIj44VmwMs+JFOp1lsax
 V8gsLNwLur1oEPYBLWsOPPJgGrMrvCzStKuRVVHVmGNKjGnQTu7kcGDLUt7rX6/InxSoVKFrzHo
 =
X-Gm-Gg: AZFdTZe9eBnKPPHGQ1YeFKWbzu2WQh0Q6eJ69dj93MOUcm/nT9pfZ/q9owd3rEadJAC
 2aI1tK3c39qJ3febYh569TDdrNXZd5Q+AT2ruJUkjQXGm9TIVr2LyFP679IOcgsC60hzRlHnvH4
 CWVDp1m1BZytBjmVo08P0uGQ9smsK7d6sunIQxl1SDlOXumNCGoRtyMKv8oZq8AN92wD1cjdWYz
 XP63eJGfOiwsid5WJobPRhp4xiTKF20U5CSsfWOWgceb5eNNtw+iIuNEqoxD7smgGbFoRCqy8rP
 awJ7de89tPYyVeXEL2TM692BinxTbl/lD09C8N3u/t1Zp0l5gcnZL0NBf+BgmA5g+2qAezQYqkW
 wYPfeuewz+T+MK1piZBroLl4oZPnCkRSA2PPuc8spzQUu5pS89eiXKVAsiOHm2f9qp96w7RFPgC
 wc5jzzolLv5D7mqQuUbE5VNNv8BeAxFLCrx7oQdzApmo/EC9qmLzcmCJxTz3i76mVNMUwne1TDv
 bV0Cszb6VkCObVtnAS1QLyA7amf1g91SJLTa8BOxoTljbGlj/+5qjSvVEfMiipm2yo7LERFaBKS
 FQMPzUVGZWL54oZlnQ1r10l0UfDyzmivXHQ8Payn0oseJYQ7SdMjBD2kVPBVqFlQnmmfQartipN
 bHQ==
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id
 5a478bee46e88-38b278484cbmr28014449eec.7.1798453253360; 
 Mon, 28 Dec 2026 02:20:53 -0800 (PST)
Received: from world ([108.181.5.105]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm59924349eec.16.2026.12.28.02.20.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 02:20:52 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: qemu-devel@nongnu.org
Cc: Zixin Wang <w1355457260@gmail.com>, qemu-riscv@nongnu.org,
 Alistair Francis <alistair.francis@wdc.com>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Chao Liu <chao.liu@processmission.com>
Subject: [PATCH v2] hw/riscv: riscv-iommu-sys: make wired interrupt count
 configurable
Date: Mon, 28 Dec 2026 02:20:45 -0800
Message-ID: <20261228102045.34835-1-w1355457260@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:36::a;
 envelope-from=w1355457260@gmail.com; helo=mail-dy2-x0a.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The RISC-V IOMMU system platform device always exposes four wired
interrupts (RISCV_IOMMU_INTR_COUNT) and advertises four available
vectors through ICVEC (0x3333).  A platform IOMMU with a different
number of wired interrupts cannot be modelled with the wrapper: the
SpacemiT K3 T100 IOMMU, for example, has a single wired interrupt, so a
fixed count of four would claim unused APLIC sources and report four
available vectors to software.

Add an "irq-count" property to the system platform device, defaulting
to RISCV_IOMMU_INTR_COUNT, and an "icvec-avail-vectors" property to the
RISC-V IOMMU device, defaulting to 0x3333, so existing users (virt,
server_platform_ref) are unchanged.  Validate both values and that
icvec-avail-vectors does not allow vectors beyond the configured
irq-count, create/connect only the requested number of wired IRQs, and
propagate qdev_realize() failure instead of continuing with a partially
realized IOMMU.

Link: https://lore.kernel.org/qemu-devel/20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com/
Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
Changes in v2:
- Add an "icvec-avail-vectors" property (default 0x3333) to the
  RISC-V IOMMU device instead of deriving the mask from irq-count, as
  suggested by Daniel Henrique Barboza, and validate it.
- Validate that icvec-avail-vectors does not select vectors beyond
  irq-count, and document both properties.

 docs/specs/riscv-iommu.rst |  8 ++++++++
 hw/riscv/riscv-iommu-sys.c | 30 ++++++++++++++++++++++++------
 hw/riscv/riscv-iommu.c     | 13 +++++++++++++
 3 files changed, 45 insertions(+), 6 deletions(-)

diff --git a/docs/specs/riscv-iommu.rst b/docs/specs/riscv-iommu.rst
index 571a6a6cc9..0136df58fd 100644
--- a/docs/specs/riscv-iommu.rst
+++ b/docs/specs/riscv-iommu.rst
@@ -74,6 +74,9 @@ Several options are available to control the capabilities of the device, namely:
 - "g-stage": enable g-stage support
 - "hpm-counters": number of hardware performance counters available. Maximum value is 31.
   Default value is 31. Use 0 (zero) to disable HPM support
+- "icvec-avail-vectors": highest selectable interrupt vector number for each
+  interrupt cause, encoded as four 4-bit fields (CIV, FIV, PMIV and PIV).
+  Each field must be between 0 and 3. Default value is 0x3333
 - "vendor-id"/"device-id": pci device ID. Defaults to 1b36:0014 (Redhat)
 
 riscv-iommu-sys device
@@ -99,6 +102,11 @@ riscv-iommu options:
 - "off": on (DMA disabled)
 - "s-stage": enabled
 - "g-stage": enabled
+- "irq-count": number of wired interrupts exposed by the device. Must be
+  between 1 and 4. Default value is 4
+- "icvec-avail-vectors": highest selectable interrupt vector number for each
+  interrupt cause; each 4-bit field must be less than "irq-count". Default
+  value is 0x3333
 
 .. _iommu1.0.0: https://github.com/riscv-non-isa/riscv-iommu/releases/download/v1.0.0/riscv-iommu.pdf
 
diff --git a/hw/riscv/riscv-iommu-sys.c b/hw/riscv/riscv-iommu-sys.c
index cc1c2b8cae..90ff77f419 100644
--- a/hw/riscv/riscv-iommu-sys.c
+++ b/hw/riscv/riscv-iommu-sys.c
@@ -31,8 +31,6 @@
 
 #include "riscv-iommu.h"
 
-#define RISCV_IOMMU_SYSDEV_ICVEC_VECTORS 0x3333
-
 #define RISCV_IOMMU_PCI_MSIX_VECTORS 5
 
 /* RISC-V IOMMU System Platform Device Emulation */
@@ -41,6 +39,7 @@ struct RISCVIOMMUStateSys {
     SysBusDevice     parent;
     uint64_t         addr;
     uint32_t         base_irq;
+    uint32_t         irq_count;
     DeviceState      *irqchip;
     RISCVIOMMUState  iommu;
 
@@ -259,7 +258,25 @@ static void riscv_iommu_sys_realize(DeviceState *dev, Error **errp)
     PCIBus *pci_bus;
     qemu_irq irq;
 
-    qdev_realize(DEVICE(&s->iommu), NULL, errp);
+    if (s->irq_count < 1 || s->irq_count > RISCV_IOMMU_INTR_COUNT) {
+        error_setg(errp, "irq-count must be between 1 and %u",
+                   RISCV_IOMMU_INTR_COUNT);
+        return;
+    }
+
+    for (unsigned int i = 0; i < RISCV_IOMMU_INTR_COUNT; i++) {
+        unsigned int avail = (s->iommu.icvec_avail_vectors >> (4 * i)) & 0xf;
+
+        if (avail >= s->irq_count) {
+            error_setg(errp, "icvec-avail-vectors must be less than "
+                       "irq-count for each interrupt cause");
+            return;
+        }
+    }
+
+    if (!qdev_realize(DEVICE(&s->iommu), NULL, errp)) {
+        return;
+    }
     sysbus_init_mmio(SYS_BUS_DEVICE(dev), &s->iommu.regs_mr);
     if (s->addr) {
         sysbus_mmio_map(SYS_BUS_DEVICE(s), 0, s->addr);
@@ -273,8 +290,8 @@ static void riscv_iommu_sys_realize(DeviceState *dev, Error **errp)
     s->iommu.notify = riscv_iommu_sysdev_notify;
     s->iommu.msi_enabled = riscv_iommu_sysdev_msi_enabled;
 
-    /* 4 IRQs are defined starting from s->base_irq */
-    for (int i = 0; i < RISCV_IOMMU_INTR_COUNT; i++) {
+    /* Wired IRQs are defined starting from s->base_irq */
+    for (unsigned int i = 0; i < s->irq_count; i++) {
         sysbus_init_irq(sysdev, &s->irqs[i]);
         irq = qdev_get_gpio_in(s->irqchip, s->base_irq + i);
         sysbus_connect_irq(sysdev, i, irq);
@@ -291,7 +308,6 @@ static void riscv_iommu_sys_init(Object *obj)
     object_initialize_child(obj, "iommu", iommu, TYPE_RISCV_IOMMU);
     qdev_alias_all_properties(DEVICE(iommu), obj);
 
-    iommu->icvec_avail_vectors = RISCV_IOMMU_SYSDEV_ICVEC_VECTORS;
     riscv_iommu_set_cap_igs(iommu, RISCV_IOMMU_CAP_IGS_BOTH);
 }
 
@@ -327,6 +343,8 @@ DeviceState *riscv_create_iommu_sys(DeviceState *mmio_irqchip,
 static const Property riscv_iommu_sys_properties[] = {
     DEFINE_PROP_UINT64("addr", RISCVIOMMUStateSys, addr, 0),
     DEFINE_PROP_UINT32("base-irq", RISCVIOMMUStateSys, base_irq, 0),
+    DEFINE_PROP_UINT32("irq-count", RISCVIOMMUStateSys, irq_count,
+                       RISCV_IOMMU_INTR_COUNT),
     DEFINE_PROP_LINK("irqchip", RISCVIOMMUStateSys, irqchip,
                      TYPE_DEVICE, DeviceState *),
 };
diff --git a/hw/riscv/riscv-iommu.c b/hw/riscv/riscv-iommu.c
index 5209ed2c23..4d6ab6ce5f 100644
--- a/hw/riscv/riscv-iommu.c
+++ b/hw/riscv/riscv-iommu.c
@@ -2716,6 +2716,16 @@ static void riscv_iommu_realize(DeviceState *dev, Error **errp)
 {
     RISCVIOMMUState *s = RISCV_IOMMU(dev);
 
+    /*
+     * ICVEC has four 4-bit vector fields; QEMU currently supports up to
+     * four vectors per interrupt cause (0b11 in each field).
+     */
+    if (s->icvec_avail_vectors & ~UINT64_C(0x3333)) {
+        error_setg(errp, "icvec-avail-vectors must be between 0 and 3 for "
+                   "each interrupt cause");
+        return;
+    }
+
     /* Report QEMU target physical address space limits. */
     s->cap = set_field(s->cap, RISCV_IOMMU_CAP_PAS, s->pas_bits);
 
@@ -2880,6 +2890,9 @@ static const Property riscv_iommu_properties[] = {
     DEFINE_PROP_UINT32("version", RISCVIOMMUState, version,
         RISCV_IOMMU_SPEC_DOT_VER),
     DEFINE_PROP_UINT32("pas-bits", RISCVIOMMUState, pas_bits, 0),
+    /* 4 available vectors per interrupt cause (0b11 in each field). */
+    DEFINE_PROP_UINT64("icvec-avail-vectors", RISCVIOMMUState,
+                       icvec_avail_vectors, 0x3333),
     DEFINE_PROP_UINT32("bus", RISCVIOMMUState, bus, 0x0),
     DEFINE_PROP_UINT32("ioatc-limit", RISCVIOMMUState, iot_limit,
         LIMIT_CACHE_IOT),
-- 
2.98.0


