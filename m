Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD2D606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bidSI53K
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJD7-000519-57; Wed, 23 Dec 2026 05:04:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgJD5-00050R-V4
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:04:39 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <qingwei.hu@bytedance.com>)
 id 1xgJD4-0007eq-1U
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:04:39 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f7656669f6so10429265ad.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 02:04:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bytedance.com; s=google; t=1798020274; x=1798625074; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ao4oaxA+wy+ZfgqN0t0PL1PKQVTKhF2Nfd0mQZUJxDc=;
 b=bidSI53KmSZCxV+LdsjobN5/4LOc4IeAEfHzQ0M/oPrljWTWAmmRKAGZL4jSY9dFYB
 21UcuolIkanT0TR7M9qCe41B6mCbwYl9PBiXKywKbtO+eOHqkEDcam/qBKYGIhyYgd+l
 IGHF3jjymboVUgPvyrv3mhABzCudfP9h14sTCUa9Vovf32S0CFz1+2UlUGrl4X6CuGML
 xowoiVYxSUGcSXX9rMtf02HJHfOBWNZryG8P52d2s24EUUl91MszyEBk9uURQk245JxK
 SltHToxo2PEqYzcCTlXakw2tyoalhW6Mt95vc9+DfwN3Dxp4DV8iKagWt6ZZLnFilvnX
 3Zsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798020274; x=1798625074;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ao4oaxA+wy+ZfgqN0t0PL1PKQVTKhF2Nfd0mQZUJxDc=;
 b=ahD2MstqTj+W8dtp/y5AL+GzWXQ62s1VtZqom7M6GtwyjTq/eXJMvWURPk7/W5fjNC
 WrQZ3MML/gEuMXteF/jHcobeVeVBFt/5cWYUfTN5hCh1+AzEyzwl1k/0O4DqLGY0nTyl
 qfGTZmI89efu4lAogLQcFpaCcQaycW6JinK92emfjMt2y5mPHq1ysidLxFcVinOGXKq0
 fWufv89jCR+Y/a7ULk6+k3UusZgej0WQ/0TA35lnzc80HA+s8zUQOH0lH6u5du5yrZUn
 ee2BEZPVaIbgR/QbylaZ9aurvmd9+x00kdmNxKpXrqBKNUYnrDcQ0T7uQ/yzIvOAVPfU
 G2QQ==
X-Gm-Message-State: AB4q+uHRqqIcMo0DCJuH1Kuilvc4unTf74fEXyjpCgQLsitHQ6EdRZXU
 XOfObDi4HWkCJE6wrpf2zNMzES5UxnSWjcug9Aq8dXFVlL9Dm0ASswGu8yQY74EWTDmcwXYZ25E
 B2GPBRi4=
X-Gm-Gg: AZFdTZeBuTLvACafFx0oobxJulUbuQPRwByQqMLk+1K10wL/uHVKUwtl+t+hc5Go/Lz
 ZxE9wjiewPeQrcto/0Fapjv8ptpqqd72FHgMO+qLdF973e2jXg7r2MDuoR/CXSDQ9ziJNXZxRge
 14XedNiDKttoXM2b1DjWjxbvBWpgvKNZaBXIXoem1dAs8Aj4/tFoRIr91MyBxZUWoGTCq7bYkyN
 m8OBsnMOBgLTJwum7nG+qf1vmorEWMD6Dyhwe9nixUAtZZYbqk//Pg5hrB9VqxsfrWEVnIQZ+Q/
 xw/LPhIaAA/e2m9DTldYQc35ae619O7Uw7Av5yLO3SUGASwnV6z6g1xdkG//5MQCVJfOJtGMZoG
 Kq1lCgsdkLBhySHMfl4KHWOv9iUA9jX0xXo7wRTNk3BFdj3h4i0KRlnqMUGMF92G8cBvLg4ZPHy
 sp97OlkdeHuZe3lt+uKXJvv4c7ZcezJoIUtrG6kfT4yNaPNJnf309oQyeiTLw/9oAhYiqBb8lVY
 9q5BLTnRHrMg3PgLYNyWuBWjIBT5t5fDpnYOpqN92KDQs/JxmF2I1jBXvEHhp1hmNq+YUY8xaxd
 cZbD6wkWsUmZDuN68imldXqJEXzw4wbk27oDby5lPII8g2plhfQXqhiHXS+6ERwtcJz5
X-Received: by 2002:a17:902:ec8d:b0:2f7:645d:d0db with SMTP id
 d9443c01a7336-2f772395b62mr45178335ad.30.1798020273752; 
 Wed, 23 Dec 2026 02:04:33 -0800 (PST)
Received: from n37-012-226.byted.org ([115.190.40.8])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a212433sm89386315ad.15.2026.12.23.02.04.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 02:04:33 -0800 (PST)
From: Qingwei Hu <qingwei.hu@bytedance.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 liwei1518@gmail.com, daniel.barboza@oss.qualcomm.com,
 zhiwei_liu@linux.alibaba.com, chao.liu@processmission.com,
 david@kernel.org, mst@redhat.com, pbonzini@redhat.com
Subject: [PATCH 1/3] hw/riscv/virt: Add device memory region support
Date: Wed, 23 Dec 2026 18:04:15 +0800
Message-Id: <4a47d1acd65839f33b2ae4c7de58dd8479ecf89e.1798018851.git.qingwei.hu@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1798018851.git.qingwei.hu@bytedance.com>
References: <cover.1798018851.git.qingwei.hu@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=qingwei.hu@bytedance.com; helo=mail-pl1-x630.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reserve space for memory devices above DRAM on RV64. Calculate the
1 GiB-aligned base and the size in virt_get_device_memory_range(),
including 1 GiB of alignment space per slot as on PC.

Have virt_init_device_memory() validate the RAM and device memory
ranges and return the end of memory. Account for slot padding and
base alignment when checking the limit. On RV64, reserve space for
the high PCIe MMIO window within the 56-bit physical address space
and align the window above the returned end address.

AI-used-for: code
Signed-off-by: Qingwei Hu <qingwei.hu@bytedance.com>
---
 hw/riscv/Kconfig |  1 +
 hw/riscv/virt.c  | 60 ++++++++++++++++++++++++++++++++++++++++++++----
 2 files changed, 57 insertions(+), 4 deletions(-)

diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index ccdd27d250..8046745f79 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -56,6 +56,7 @@ config RISCV_VIRT
     select DEVICE_TREE
     select RISCV_NUMA
     select GOLDFISH_RTC
+    select MEM_DEVICE
     select PCI
     select PCI_EXPRESS_GENERIC_BRIDGE
     select PFLASH_CFI01
diff --git a/hw/riscv/virt.c b/hw/riscv/virt.c
index ca4d5bc05b..4a61e1be5b 100644
--- a/hw/riscv/virt.c
+++ b/hw/riscv/virt.c
@@ -19,6 +19,7 @@
  */
 
 #include "qemu/osdep.h"
+#include "qemu/bitops.h"
 #include "qemu/units.h"
 #include "qemu/error-report.h"
 #include "qemu/guest-random.h"
@@ -57,6 +58,7 @@
 #include "hw/pci/pci.h"
 #include "hw/pci-host/gpex.h"
 #include "hw/display/ramfb.h"
+#include "hw/acpi/acpi.h"
 #include "hw/acpi/aml-build.h"
 #include "qapi/qapi-type-infos-common.h"
 #include "hw/virtio/virtio-iommu.h"
@@ -715,6 +717,55 @@ static void virt_machine_done(Notifier *notifier, void *data)
     }
 }
 
+static void virt_get_device_memory_range(RISCVVirtState *s,
+                                         hwaddr *devmem_base,
+                                         ram_addr_t *devmem_size)
+{
+    MachineState *ms = MACHINE(s);
+    ram_addr_t size;
+    hwaddr addr;
+
+    size = ms->maxram_size - ms->ram_size;
+    addr = ROUND_UP(s->memmap[VIRT_DRAM].base + ms->ram_size, GiB);
+
+    /* Allow for up to 1 GiB alignment per memory slot. */
+    size += ms->ram_slots * GiB;
+
+    *devmem_base = addr;
+    *devmem_size = size;
+}
+
+static hwaddr virt_init_device_memory(RISCVVirtState *s, hwaddr mem_limit)
+{
+    MachineState *ms = MACHINE(s);
+    const hwaddr ram_base = s->memmap[VIRT_DRAM].base;
+    hwaddr devmem_base;
+    ram_addr_t devmem_size;
+
+    if (MAX(ms->ram_size, ms->maxram_size) > mem_limit - ram_base) {
+        error_report("maxmem leaves no room for high PCIe MMIO");
+        exit(EXIT_FAILURE);
+    }
+    if (ms->maxram_size <= ms->ram_size) {
+        return ram_base + ms->ram_size;
+    }
+
+    if (ms->ram_slots > ACPI_MAX_RAM_SLOTS) {
+        error_report("Unsupported number of memory slots: %" PRIu64
+                     " (maximum: %d)", ms->ram_slots, ACPI_MAX_RAM_SLOTS);
+        exit(EXIT_FAILURE);
+    }
+
+    virt_get_device_memory_range(s, &devmem_base, &devmem_size);
+    if (devmem_size > mem_limit - devmem_base) {
+        error_report("maxmem and slots leave no room for high PCIe MMIO");
+        exit(EXIT_FAILURE);
+    }
+
+    machine_memory_devices_init(ms, devmem_base, devmem_size);
+    return devmem_base + devmem_size;
+}
+
 static void virt_machine_init(MachineState *machine)
 {
     RISCVVirtState *s = RISCV_VIRT_MACHINE(machine);
@@ -877,11 +928,12 @@ static void virt_machine_init(MachineState *machine)
         virt_high_pcie_memmap.base = VIRT32_HIGH_PCIE_MMIO_BASE;
         virt_high_pcie_memmap.size = VIRT32_HIGH_PCIE_MMIO_SIZE;
     } else {
+        const hwaddr mem_limit = BIT_ULL(56) - VIRT64_HIGH_PCIE_MMIO_SIZE;
+        hwaddr mem_end = virt_init_device_memory(s, mem_limit);
+
         virt_high_pcie_memmap.size = VIRT64_HIGH_PCIE_MMIO_SIZE;
-        virt_high_pcie_memmap.base = s->memmap[VIRT_DRAM].base +
-                                     machine->ram_size;
-        virt_high_pcie_memmap.base =
-            ROUND_UP(virt_high_pcie_memmap.base, virt_high_pcie_memmap.size);
+        virt_high_pcie_memmap.base = ROUND_UP(mem_end,
+                                              VIRT64_HIGH_PCIE_MMIO_SIZE);
     }
 
     /* register system main memory (actual RAM) */

