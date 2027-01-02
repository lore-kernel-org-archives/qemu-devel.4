Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9A0606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=IDYyUUMQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjzU0-000794-FR; Sat, 02 Jan 2027 08:49:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzTy-00078o-3z; Sat, 02 Jan 2027 08:49:18 -0500
Received: from out162-62-58-216.mail.qq.com ([162.62.58.216])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzTv-0005B9-6o; Sat, 02 Jan 2027 08:49:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798897747; bh=5tETIHnmE9DjXp/Z/z7Oe+v8wcEbM7EomfstjAgGnDw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=IDYyUUMQE/vxV18Q/2IMjRvweL+y9NGDPb68iSaLol04WOEh29mdw/NRx4HeEVc2G
 8ovNnd6ZWthpwxlv+DWjt2zdZJZ+KOCqbaK+s6MBUX7OgNLJJXIqwicUU4nMYtnIQQ
 5RttDywt2V7PTLgmD6PWAs50GlhUQ6j7e8S4D2VY=
Received: from localhost.localdomain ([223.11.166.218])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id C3529034; Sat, 02 Jan 2027 21:48:53 +0800
X-QQ-mid: xmsmtpt1798897733t90dj4q6k
Message-ID: <tencent_A2504D0A516707E6754D90A8626AF9CA9E0A@qq.com>
X-QQ-XMAILINFO: MR/iVh5QLeie/BJwS8xAxQRMUFhuGmxLVjz28AcBw4dgWzY2bNZcjt+35jxTLm
 0HuZXglquc5uNmE+2JHugInzhn0AYwVqAW5UxfKaywpRiQJpUJSZg/7mqnbkRmlt3zW9wSncNFxd
 wb5R4/qbKFcKQNhvLH2+T3h073ha7eOMPb3VJWhfQ2IRTAuncX+d98sTCtkPK42hD5ErayKauVkU
 cNgfdI7YqSp0O01PBQp16x5rB8Fc0zS3j1edDHy1yjy117tkKb7vOaICcwk7/46YYyjod96ldH60
 SOLiE67N0pKDondBcz66gKiCo9fGgwDto4Tt+i9iAZHOEKGUmvHrvZxroS1NEBdt6QleUupvJEqH
 Swa+jsMEMxqBkSfB4LN+vgrdFRt79nz1WCWNl1GG0LZb5Bxkb/tIESpxlNH4/9Y5oxyjd0lfV/+U
 d3PP1c2s6EBjGHSe8EhN09P1mNMTA4ENpUb+aIhRDrI2pMLF0k86gkECuwrjxIuuKf/+JbBhSe+8
 Do+CEjryg1Izioj1/UmD1D1CYYU5DwekTYtbyUcxA25CeaKRVVFiNBaHRGaebzic5Bx2IaxbA0T0
 tzJAxihJjpbf4c7In3SOpz7CbSGiWtOZ10CmKd0giODCCdxjfJ3Nn6uHNt7Ktl+E3rjazGDk/wjx
 jGjS7W3cYdNM6aMWUns9D2xfYYUyIN3fiIXdqcCroQT8zdhxcTF88H2L075L/+9yJzjTYASpOkGz
 GHqygXGzS92xb3YUsKv1gf9DF6tJ6hyPhH5QcXLezSsL3yvBY6tXULX9XSFp2Yc7Dn00Gj8L9+E1
 djoyNuwNZQWGEGMZsMShgI1Nd7WJV9LGakpPPMoZFqwCNEWw78p8UTMnwk4CKPqogNwnLz2UnwLs
 8ZDcEZYV7RMO8DOwctwKzJxj+/goDr/i9Z5htgvPPix4D6S2lP60nePWIC8V3iaU7hRsor6QL8/R
 SALrVakdBYlYTSouwDD6YZHKvSgORb7gQc3uQSuB0OVxjmmpz9bVqoNTCNkVmcwvamL1D+KfBOzh
 QvzeJJBISZJxqDtraoMSZ3hGwOOaZU8nCzIEKaEU7J3xcNfw/vDrFf9ZOzMl9gEKKkIGHZBzCRVH
 2tPyLqlFGx66AzCNfDO5TzGKC9Zd9fXkQGZODBNfX/y7nJMJuYmWQDlAxSOQ==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 daniel.barboza@oss.qualcomm.com, chao.liu@processmission.com,
 asrinivasan@oss.tenstorrent.com, Paolo Bonzini <pbonzini@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PATCH v3 RESEND 1/5] hw/riscv: Add the SpacemiT K1 SoC
Date: Sat,  2 Jan 2027 21:48:44 +0800
X-OQ-MSGID: <20270102134848.243555-1-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_A26052869A3B30AF6B83441B33D377E60405@qq.com>
References: <tencent_A26052869A3B30AF6B83441B33D377E60405@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.58.216; envelope-from=2799485837@qq.com;
 helo=out162-62-58-216.mail.qq.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Model eight generic RV64 harts arranged in two clusters of four,
along with SRAM, PLIC, ACLINT and UART0.

Keep the SoC implementation separate so that it can be reused
by other K1-based boards.

Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Chunyao Li <2799485837@qq.com>
---
 MAINTAINERS                    |   7 ++
 hw/riscv/Kconfig               |  10 +++
 hw/riscv/meson.build           |   1 +
 hw/riscv/spacemit-k1.c         | 121 +++++++++++++++++++++++++++++++++
 include/hw/riscv/spacemit-k1.h |  52 ++++++++++++++
 5 files changed, 191 insertions(+)
 create mode 100644 hw/riscv/spacemit-k1.c
 create mode 100644 include/hw/riscv/spacemit-k1.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 48f8535bd8ecd25ea179428258807863866acc18..178f6e627bc3332e38a635c6bba3c38480c5dc63 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1935,6 +1935,13 @@ F: docs/system/riscv/riscv-server-ref.rst
 F: hw/riscv/server_platform_ref.c
 F: tests/functional/riscv64/test_server_ref.py
 
+SpacemiT K1 machines
+M: Chunyao Li <2799485837@qq.com>
+L: qemu-riscv@nongnu.org
+S: Maintained
+F: hw/riscv/spacemit-k1.c
+F: include/hw/riscv/spacemit-k1.h
+
 RX Machines
 -----------
 rx-gdbsim
diff --git a/hw/riscv/Kconfig b/hw/riscv/Kconfig
index ccdd27d250d52d8965a3b5757118e720d02ea1ec..daa634984e9be21ad7b5a8e4b16634c0d3752697 100644
--- a/hw/riscv/Kconfig
+++ b/hw/riscv/Kconfig
@@ -133,6 +133,16 @@ config SIFIVE_U
     select SSI_SD
     select UNIMP
 
+config SPACEMIT_K1
+    bool
+    default y
+    depends on RISCV64
+    select CPU_CLUSTER
+    select DEVICE_TREE
+    select RISCV_ACLINT
+    select SERIAL_MM
+    select SIFIVE_PLIC
+
 config SPIKE
     bool
     default y
diff --git a/hw/riscv/meson.build b/hw/riscv/meson.build
index b60108787dd5797b07abf7cbb0179eb79587c912..a8cb822fc09a9cf0740fc85276ce6dc61cf1fa13 100644
--- a/hw/riscv/meson.build
+++ b/hw/riscv/meson.build
@@ -9,6 +9,7 @@ riscv_ss.add(files('riscv_hart.c'))
 riscv_ss.add(when: 'CONFIG_OPENTITAN', if_true: files('opentitan.c'))
 riscv_ss.add(when: 'CONFIG_RISCV_VIRT', if_true: files('virt.c'))
 riscv_ss.add(when: 'CONFIG_RISCV_SERVER_PLATFORM_REF', if_true: files('server_platform_ref.c'))
+riscv_ss.add(when: 'CONFIG_SPACEMIT_K1', if_true: files('spacemit-k1.c'))
 riscv_ss.add(when: 'CONFIG_SHAKTI_C', if_true: files('shakti_c.c'))
 riscv_ss.add(when: 'CONFIG_SIFIVE_E', if_true: files('sifive_e.c'))
 riscv_ss.add(when: 'CONFIG_SIFIVE_U', if_true: files('sifive_u.c'))
diff --git a/hw/riscv/spacemit-k1.c b/hw/riscv/spacemit-k1.c
new file mode 100644
index 0000000000000000000000000000000000000000..c0297196ae0964f9df289502e9c8e53b1258cfbf
--- /dev/null
+++ b/hw/riscv/spacemit-k1.c
@@ -0,0 +1,121 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* SpacemiT K1 SoC */
+
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "hw/intc/riscv_aclint.h"
+#include "hw/intc/sifive_plic.h"
+#include "hw/riscv/boot.h"
+#include "hw/riscv/spacemit-k1.h"
+#include "system/address-spaces.h"
+#include "system/system.h"
+
+const MemMapEntry spacemit_k1_memmap[K1_DEV_NUM] = {
+    [K1_DEV_SRAM] = { .base = 0xc0800000, .size = 0x40000 },
+    [K1_DEV_UART0] = { .base = 0xd4017000, .size = 0x100 },
+    [K1_DEV_PLIC] = { .base = 0xe0000000, .size = 0x4000000 },
+    [K1_DEV_CLINT] = { .base = 0xe4000000, .size = 0x10000 },
+};
+
+static void spacemit_k1_soc_realize(DeviceState *dev, Error **errp)
+{
+    SpacemitK1SoCState *s = SPACEMIT_K1_SOC(dev);
+    MachineState *machine = MACHINE(qdev_get_machine());
+    const MemMapEntry *sram = &spacemit_k1_memmap[K1_DEV_SRAM];
+    const MemMapEntry *uart0 = &spacemit_k1_memmap[K1_DEV_UART0];
+    const MemMapEntry *plic = &spacemit_k1_memmap[K1_DEV_PLIC];
+    const MemMapEntry *clint = &spacemit_k1_memmap[K1_DEV_CLINT];
+    unsigned int cluster;
+    g_autofree char *plic_hart_config = NULL;
+
+    if (!memory_region_init_ram(&s->sram, OBJECT(dev), "spacemit-k1.sram",
+                                sram->size, errp)) {
+        return;
+    }
+    memory_region_add_subregion(get_system_memory(), sram->base, &s->sram);
+
+    for (cluster = 0; cluster < SPACEMIT_K1_NUM_CLUSTERS; cluster++) {
+        qdev_prop_set_string(DEVICE(&s->cpus[cluster]), "cpu-type",
+                             machine->cpu_type);
+        if (!sysbus_realize(SYS_BUS_DEVICE(&s->cpus[cluster]), errp)) {
+            return;
+        }
+    }
+
+    for (cluster = 0; cluster < SPACEMIT_K1_NUM_CLUSTERS; cluster++) {
+        if (!qdev_realize(DEVICE(&s->clusters[cluster]), NULL, errp)) {
+            return;
+        }
+    }
+
+    plic_hart_config = riscv_plic_hart_config_string(SPACEMIT_K1_NUM_HARTS);
+    s->plic = sifive_plic_create(get_system_memory(),
+        plic->base, plic_hart_config, SPACEMIT_K1_NUM_HARTS, 0,
+        SPACEMIT_K1_PLIC_NUM_SOURCES,
+        SPACEMIT_K1_PLIC_NUM_PRIORITIES,
+        0x0, 0x1000, 0x2000, 0x80, 0x200000, 0x1000,
+        plic->size);
+
+    s->swi = riscv_aclint_swi_create(get_system_memory(), clint->base, 0,
+                                     SPACEMIT_K1_NUM_HARTS, false);
+    s->mtimer = riscv_aclint_mtimer_create(get_system_memory(),
+        clint->base + RISCV_ACLINT_SWI_SIZE,
+        RISCV_ACLINT_DEFAULT_MTIMER_SIZE, 0, SPACEMIT_K1_NUM_HARTS,
+        RISCV_ACLINT_DEFAULT_MTIMECMP, RISCV_ACLINT_DEFAULT_MTIME,
+        SPACEMIT_K1_TIMEBASE_FREQ, true);
+
+    memory_region_init(&s->uart0_mem, OBJECT(dev), "spacemit-k1.uart0",
+                       uart0->size);
+    memory_region_add_subregion(get_system_memory(), uart0->base,
+                                &s->uart0_mem);
+    s->uart0 = serial_mm_init(
+        &s->uart0_mem, 0, 2,
+        qdev_get_gpio_in(s->plic, SPACEMIT_K1_UART0_IRQ),
+        115200, serial_hd(0), DEVICE_LITTLE_ENDIAN);
+}
+
+static void spacemit_k1_soc_instance_init(Object *obj)
+{
+    SpacemitK1SoCState *s = SPACEMIT_K1_SOC(obj);
+    unsigned int cluster;
+
+    for (cluster = 0; cluster < SPACEMIT_K1_NUM_CLUSTERS; cluster++) {
+        g_autofree char *cluster_name = g_strdup_printf("cluster%u", cluster);
+
+        object_initialize_child(obj, cluster_name, &s->clusters[cluster],
+                                TYPE_CPU_CLUSTER);
+        object_initialize_child(OBJECT(&s->clusters[cluster]), "cpus",
+                                &s->cpus[cluster], TYPE_RISCV_HART_ARRAY);
+        qdev_prop_set_uint32(DEVICE(&s->clusters[cluster]), "cluster-id",
+                             cluster);
+        qdev_prop_set_uint32(DEVICE(&s->cpus[cluster]), "num-harts",
+                             SPACEMIT_K1_HARTS_PER_CLUSTER);
+        qdev_prop_set_uint32(DEVICE(&s->cpus[cluster]), "hartid-base",
+                             cluster * SPACEMIT_K1_HARTS_PER_CLUSTER);
+        qdev_prop_set_uint64(DEVICE(&s->cpus[cluster]), "resetvec",
+                             spacemit_k1_memmap[K1_DEV_SRAM].base);
+    }
+}
+
+static void spacemit_k1_soc_class_init(ObjectClass *oc, const void *data)
+{
+    DeviceClass *dc = DEVICE_CLASS(oc);
+
+    dc->realize = spacemit_k1_soc_realize;
+    dc->user_creatable = false;
+}
+
+static const TypeInfo spacemit_k1_soc_type = {
+    .name = TYPE_SPACEMIT_K1_SOC,
+    .parent = TYPE_DEVICE,
+    .instance_size = sizeof(SpacemitK1SoCState),
+    .instance_init = spacemit_k1_soc_instance_init,
+    .class_init = spacemit_k1_soc_class_init,
+};
+
+static void spacemit_k1_soc_register_types(void)
+{
+    type_register_static(&spacemit_k1_soc_type);
+}
+
+type_init(spacemit_k1_soc_register_types)
diff --git a/include/hw/riscv/spacemit-k1.h b/include/hw/riscv/spacemit-k1.h
new file mode 100644
index 0000000000000000000000000000000000000000..4d1b82bdcf811aaf3bf4a80b0aa0033287947214
--- /dev/null
+++ b/include/hw/riscv/spacemit-k1.h
@@ -0,0 +1,52 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/*
+ * SpacemiT K1 SoC
+ */
+
+#ifndef HW_SPACEMIT_K1_H
+#define HW_SPACEMIT_K1_H
+
+#include "exec/hwaddr.h"
+#include "hw/char/serial-mm.h"
+#include "hw/core/boards.h"
+#include "hw/cpu/cluster.h"
+#include "hw/riscv/riscv_hart.h"
+#include "system/memory.h"
+
+#define SPACEMIT_K1_NUM_CLUSTERS       2
+#define SPACEMIT_K1_HARTS_PER_CLUSTER  4
+#define SPACEMIT_K1_NUM_HARTS          8
+
+#define SPACEMIT_K1_TIMEBASE_FREQ       24000000
+#define SPACEMIT_K1_PLIC_NUM_SOURCES    160
+#define SPACEMIT_K1_PLIC_NUM_PRIORITIES 7
+#define SPACEMIT_K1_UART0_IRQ           42
+#define SPACEMIT_K1_UART0_CLOCK_FREQ    1843200
+
+enum {
+    K1_DEV_SRAM,
+    K1_DEV_UART0,
+    K1_DEV_PLIC,
+    K1_DEV_CLINT,
+    K1_DEV_NUM,
+};
+
+extern const MemMapEntry spacemit_k1_memmap[K1_DEV_NUM];
+
+#define TYPE_SPACEMIT_K1_SOC "spacemit.k1.soc"
+OBJECT_DECLARE_SIMPLE_TYPE(SpacemitK1SoCState, SPACEMIT_K1_SOC)
+
+struct SpacemitK1SoCState {
+    DeviceState parent_obj;
+
+    CPUClusterState clusters[SPACEMIT_K1_NUM_CLUSTERS];
+    RISCVHartArrayState cpus[SPACEMIT_K1_NUM_CLUSTERS];
+    MemoryRegion sram;
+    MemoryRegion uart0_mem;
+    DeviceState *plic;
+    DeviceState *swi;
+    DeviceState *mtimer;
+    SerialMM *uart0;
+};
+
+#endif
-- 
2.34.1


