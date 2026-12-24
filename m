Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE547606A31A
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hengyijiyuan-com.20200927.dkim.feishu.cn header.i=@hengyijiyuan-com.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=T3IxU0q8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgi50-0007Fv-95; Thu, 24 Dec 2026 07:37:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yaobohu@hengyijiyuan.com>)
 id 1xghHo-0005Tn-Hj
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 06:47:10 -0500
Received: from va-2-51.ptr.blmpb.com ([209.127.231.51])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <yaobohu@hengyijiyuan.com>)
 id 1xghHh-0005Dj-2V
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 06:47:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=hengyijiyuan-com.20200927.dkim.feishu.cn; t=1798112808;
 h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=XFH9f6VYGDzNNlKaYHORoKo0Yin2LLlY4f420I7X044=;
 b=T3IxU0q8mbAFNoj3eMteD395TPOgUo7jwcfQhkFQuzd9bE7WF9s/Q5smGwYVzfLNw2Kncz
 UbLbBuLfN+cq66wrVjyFhfnslqe5CBOWdOPFQeuT7XUZEfKwtf7NRMgxiIATC1DBpVL2gD
 ItfurnAzhwvzHmFz8sAtxsRBl/x6/QAao5L+12jutZ3PKShOwQoiKOMIJeBQriZ0Yp9hR5
 BwIfWvbKb/Imhh7rM7EuXUKJ70Jrs+QINvL5oOuhuwmtXY/ne80v7eZbLLKVKKxhe2BoZP
 2XUe7ZRKIyKKgkcO8SWonCjlMwYLEOK6dJT0DOii4t/sO/cOpmec82hUmjyJxw==
Received: from YB ([183.15.151.123]) by smtp.feishu.cn with ESMTPS;
 Thu, 24 Dec 2026 19:46:45 +0800
To: <qemu-devel@nongnu.org>
Subject: [PATCH] hw/riscv/xiangshan_kmh: Add virtio-mmio transports
Content-Type: text/plain; charset=UTF-8
Cc: <qemu-riscv@nongnu.org>, <wangran@bosc.ac.cn>, 
 <alistair.francis@wdc.com>, "huyaobo" <yaobohu@hengyijiyuan.com>, 
 "Pierrick Bouvier" <pierrick.bouvier@oss.qualcomm.com>, 
 "Palmer Dabbelt" <palmer@dabbelt.com>, "Weiwei Li" <liwei1518@gmail.com>, 
 "Daniel Henrique Barboza" <daniel.barboza@oss.qualcomm.com>, 
 "LIU Zhiwei" <zhiwei_liu@linux.alibaba.com>, 
 "Chao Liu" <chao.liu@processmission.com>
Message-Id: <20261224114617.186616-1-yaobohu@hengyijiyuan.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Original-From: huyaobo <yaobohu@hengyijiyuan.com>
X-Mailer: git-send-email 2.53.0
X-Lms-Return-Path: <lba+26b2d0626+1aa77a+nongnu.org+yaobohu@hengyijiyuan.com>
From: "huyaobo" <yaobohu@hengyijiyuan.com>
Date: Thu, 24 Dec 2026 19:46:17 +0800
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=209.127.231.51;
 envelope-from=yaobohu@hengyijiyuan.com; helo=va-2-51.ptr.blmpb.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 24 Dec 2026 07:37:53 -0500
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add virtio-mmio support as this machine has no block device, and
it boot os by opensbi payload, but the opensbi can only add one payload
so there is no way to test opensbi-->edk-->kernel chain.

Signed-off-by: huyaobo <yaobohu@hengyijiyuan.com>
---
 docs/system/riscv/xiangshan-kunminghu.rst |  1 +
 hw/riscv/xiangshan_kmh.c                  | 21 +++++++++++++++++++++
 include/hw/riscv/xiangshan_kmh.h          |  6 ++++++
 3 files changed, 28 insertions(+)

diff --git a/docs/system/riscv/xiangshan-kunminghu.rst b/docs/system/riscv/xiangshan-kunminghu.rst
index 46e7ceeda0..1c6c8db6b5 100644
--- a/docs/system/riscv/xiangshan-kunminghu.rst
+++ b/docs/system/riscv/xiangshan-kunminghu.rst
@@ -18,6 +18,7 @@ The ``xiangshan-kunminghu`` machine supports the following devices:
 * Incoming MSI Controller (IMSIC)
 * Advanced Platform-Level Interrupt Controller (APLIC)
 * 1 UART
+* 8 virtio-mmio transports
 
 Boot options
 ------------
diff --git a/hw/riscv/xiangshan_kmh.c b/hw/riscv/xiangshan_kmh.c
index a234c5f352..81abcd8eb8 100644
--- a/hw/riscv/xiangshan_kmh.c
+++ b/hw/riscv/xiangshan_kmh.c
@@ -38,9 +38,11 @@
 #include "hw/intc/riscv_aplic.h"
 #include "hw/intc/riscv_imsic.h"
 #include "hw/core/qdev-properties.h"
+#include "hw/core/sysbus.h"
 #include "hw/riscv/boot.h"
 #include "hw/riscv/xiangshan_kmh.h"
 #include "hw/riscv/riscv_hart.h"
+#include "hw/virtio/virtio-mmio.h"
 #include "system/system.h"
 
 static const MemMapEntry xiangshan_kmh_memmap[] = {
@@ -51,6 +53,9 @@ static const MemMapEntry xiangshan_kmh_memmap[] = {
     [XIANGSHAN_KMH_APLIC_S] =      { 0x31120000,        0x4000 },
     [XIANGSHAN_KMH_IMSIC_M] =      { 0x3A800000,       0x10000 },
     [XIANGSHAN_KMH_IMSIC_S] =      { 0x3B000000,       0x80000 },
+    [XIANGSHAN_KMH_VIRTIO] =       { 0x10001000,
+                                     XIANGSHAN_KMH_VIRTIO_COUNT *
+                                     XIANGSHAN_KMH_VIRTIO_SIZE },
     [XIANGSHAN_KMH_DRAM] =         { 0x80000000,           0x0 },
 };
 
@@ -102,6 +107,7 @@ static void xiangshan_kmh_soc_realize(DeviceState *dev, Error **errp)
     const MemMapEntry *memmap = xiangshan_kmh_memmap;
     MemoryRegion *system_memory = get_system_memory();
     uint32_t num_harts = ms->smp.cpus;
+    int i;
 
     qdev_prop_set_uint32(DEVICE(&s->cpus), "num-harts", num_harts);
     qdev_prop_set_uint32(DEVICE(&s->cpus), "hartid-base", 0);
@@ -117,6 +123,21 @@ static void xiangshan_kmh_soc_realize(DeviceState *dev, Error **errp)
                    qdev_get_gpio_in(s->irqchip, XIANGSHAN_KMH_UART0_IRQ),
                    115200, serial_hd(0), DEVICE_LITTLE_ENDIAN);
 
+    /* virtio-mmio */
+    for (i = 0; i < XIANGSHAN_KMH_VIRTIO_COUNT; i++) {
+        DeviceState *vdev = qdev_new(TYPE_VIRTIO_MMIO);
+        SysBusDevice *sbd = SYS_BUS_DEVICE(vdev);
+
+        qdev_prop_set_bit(vdev, "force-legacy", false);
+        sysbus_realize_and_unref(sbd, &error_fatal);
+        sysbus_connect_irq(sbd, 0,
+                           qdev_get_gpio_in(s->irqchip,
+                           XIANGSHAN_KMH_VIRTIO_IRQ_BASE + i));
+        sysbus_mmio_map(sbd, 0,
+                        memmap[XIANGSHAN_KMH_VIRTIO].base +
+                        i * XIANGSHAN_KMH_VIRTIO_SIZE);
+    }
+
     /* CLINT */
     riscv_aclint_swi_create(system_memory,
                             memmap[XIANGSHAN_KMH_CLINT].base,
diff --git a/include/hw/riscv/xiangshan_kmh.h b/include/hw/riscv/xiangshan_kmh.h
index 5a5af93dff..e8918c0435 100644
--- a/include/hw/riscv/xiangshan_kmh.h
+++ b/include/hw/riscv/xiangshan_kmh.h
@@ -49,13 +49,19 @@ enum {
     XIANGSHAN_KMH_APLIC_S,
     XIANGSHAN_KMH_IMSIC_M,
     XIANGSHAN_KMH_IMSIC_S,
+    XIANGSHAN_KMH_VIRTIO,
     XIANGSHAN_KMH_DRAM,
 };
 
 enum {
     XIANGSHAN_KMH_UART0_IRQ = 10,
+    XIANGSHAN_KMH_VIRTIO_IRQ_BASE = 20,
 };
 
+/* virtio-mmio: 8 slots, 0x200 bytes each */
+#define XIANGSHAN_KMH_VIRTIO_COUNT 8
+#define XIANGSHAN_KMH_VIRTIO_SIZE  0x200
+
 /* Indicating Timebase-freq (1MHZ) */
 #define XIANGSHAN_KMH_CLINT_TIMEBASE_FREQ 1000000
 
-- 
2.53.0

