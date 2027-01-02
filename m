Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA1D9606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SV+nimA9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjzFm-0002Sf-9M; Sat, 02 Jan 2027 08:34:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzFX-0002If-PR; Sat, 02 Jan 2027 08:34:26 -0500
Received: from xmbghk7.mail.qq.com ([43.163.128.43])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzFT-0006U0-EZ; Sat, 02 Jan 2027 08:34:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798896852; bh=wba+LFFXeC7xxYeYxekPf4gR1l76bRqEkyp58PABGFY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=SV+nimA9jVOpwZaCmUMl7nzq1NcJ0lxJyQyLO+cWDzTnJmyNFKmUxqmAdf1Qm8jHP
 DQrVNghNVw75ns33hM9+rcGVYyR4U7yZbQ22auMBw7pnY53jQqn38HR9lZFuCcWFB7
 VFyXUBjXR2XnXYpV0aibWvY+MTwAozxEZuID2RQY=
Received: from localhost.localdomain ([240e:325:6ab:c700:87d2:fe15:7dfa:1547])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 835A140D; Sat, 02 Jan 2027 21:32:53 +0800
X-QQ-mid: xmsmtpt1798896783tgcorb4nr
Message-ID: <tencent_AE917D654FA0263DA963021FBB2C48143109@qq.com>
X-QQ-XMAILINFO: MTyxgFbUTo/iTpiiW0O0Aypj21/Sb01n7HlF1HWpyp+m8YIkcQLqMS/QaLTuoH
 Sh10unERN+7NdnpZA9R/uMp3AIOF4oAXhT/CbSyRhjdf7uvSF6ncsD5v9lkAjRVZVs09601tdtjy
 eofVdN6uzAxBTn+wo0Ynw/tKrzadivolHRcxXnqn+N/nBtP2zNgemUhhvYsh4vPJAPqA6l2XmYwc
 6Eoy6dEJ1RBcMQHPbczfBomwKgEfSfTIpakF9TAalYI50wDyiCqv5RwJ6NhBaWVPuI+i61R1Hzso
 Ra6y4EHa7fp2XVaCnxpiRXoLr1QjkGHpmI/ukvEuV7B40JRHGB0ZWkluJorJ0kD5NbTowN6xUJYu
 0GuUegP5dOPsJvAZTvRoWP8xi/necMQ7ItjWOa2whrIHYzB5v8eHGIUTHRR5EBlQXm/6Y768O2jk
 jPhusXMTQW2toW61sWO7vlGLu6ckgzk5EwyiPxStoHBIyUMqJdOD7mfH84mx6M7kBKhtpnNfR5Cb
 ggF3bV1TwMUNWXpjFkHT8nsmCsgqPk9/0pbf+TDC1xHsNdP4uJETWgviDiPA/Eu9CQ/+A+OkqzFw
 oD6YJLJ4P1E8PeaTosFArSOL21LDJJMg8kEI1GDVtMdmCUw6Ixf+zsfPQifNwRU4BYBVrcq4JSoo
 bp2qmlPAiYAQ/25qkW3o3fFQ9myELO0+X1dQm2GTX8L2Mh5UD1hcOVYUH72+qfYHC0MDAnZJSJ+Z
 qw1i7ummCnJZB3JyAn9OY0+UPP74W1lVEBgQrUbpvWV0HmRrNpZD7TlSnYptLKU9cFnJk2NI9x/U
 wrzMl4eoQbD+VlJEw16IRVtmJK4ADE2DmkiP/7vpjfFjmuGiTWLIK/nmMO+OzkQx/H67x6AkifSy
 aP8erQKfODFYioa2yd33qaGWbS7drrOB/6n9+drN/Gf5L+zZ0fQ6jJF8Voy5grTvSRiNwlTY0mFv
 7ASlyP28wdVHmnhc1BipDz25cT2ZDRaDuSoBqsW5VdjHqG0+Fi+gMAWU45CfMUZRqy5sUd98NqQ4
 u0Iy0HpFSuLOex/MrUNCZp3ZuGe3hhT+NWmyb/Knl04/u15EkzHoO8bgPoJn1xrakZrBN1IMfdSr
 XnavcNY/hL8ag2Q7k2A2HN6wl93CR0DHq/44ub
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 daniel.barboza@oss.qualcomm.com, chao.liu@processmission.com,
 asrinivasan@oss.tenstorrent.com, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PATCH v3 2/5] hw/riscv: Add the SpacemiT MusePi Pro machine
Date: Sat,  2 Jan 2027 21:32:46 +0800
X-OQ-MSGID: <20270102133249.241311-2-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_EA604902303F7CBD4F8A26C3A8E90215BA09@qq.com>
References: <tencent_EA604902303F7CBD4F8A26C3A8E90215BA09@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=43.163.128.43; envelope-from=2799485837@qq.com;
 helo=xmbghk7.mail.qq.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce a common K1 machine class and derive the MusePi Pro
machine from it. Support 8 GiB and 16 GiB of RAM and generate
the device tree in QEMU while allowing an external DTB to be
supplied.

Omit the "spacemit,k1" compatible string from the generated
device tree to avoid triggering K1-specific initialization,
which accesses unmodelled X60 CSRs and power management
registers. This allows Linux to boot with the OpenSBI firmware
bundled with QEMU.

Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Chunyao Li <2799485837@qq.com>
---
 MAINTAINERS                            |   3 +
 hw/riscv/meson.build                   |   3 +-
 hw/riscv/musepi.c                      |  49 +++++
 hw/riscv/spacemit-k1-machine.c         | 291 +++++++++++++++++++++++++
 include/hw/riscv/spacemit-k1-machine.h |  24 ++
 5 files changed, 369 insertions(+), 1 deletion(-)
 create mode 100644 hw/riscv/musepi.c
 create mode 100644 hw/riscv/spacemit-k1-machine.c
 create mode 100644 include/hw/riscv/spacemit-k1-machine.h

diff --git a/MAINTAINERS b/MAINTAINERS
index 178f6e627bc3332e38a635c6bba3c38480c5dc63..55b82f4cb054f827d1a06e9209d51e415730f01f 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1939,7 +1939,10 @@ SpacemiT K1 machines
 M: Chunyao Li <2799485837@qq.com>
 L: qemu-riscv@nongnu.org
 S: Maintained
+F: hw/riscv/musepi.c
+F: hw/riscv/spacemit-k1-machine.c
 F: hw/riscv/spacemit-k1.c
+F: include/hw/riscv/spacemit-k1-machine.h
 F: include/hw/riscv/spacemit-k1.h
 
 RX Machines
diff --git a/hw/riscv/meson.build b/hw/riscv/meson.build
index a8cb822fc09a9cf0740fc85276ce6dc61cf1fa13..e018bf5d4db1f3a530ed79141c17c8f5ec1f0153 100644
--- a/hw/riscv/meson.build
+++ b/hw/riscv/meson.build
@@ -9,7 +9,8 @@ riscv_ss.add(files('riscv_hart.c'))
 riscv_ss.add(when: 'CONFIG_OPENTITAN', if_true: files('opentitan.c'))
 riscv_ss.add(when: 'CONFIG_RISCV_VIRT', if_true: files('virt.c'))
 riscv_ss.add(when: 'CONFIG_RISCV_SERVER_PLATFORM_REF', if_true: files('server_platform_ref.c'))
-riscv_ss.add(when: 'CONFIG_SPACEMIT_K1', if_true: files('spacemit-k1.c'))
+riscv_ss.add(when: 'CONFIG_SPACEMIT_K1', if_true: files(
+  'spacemit-k1.c', 'spacemit-k1-machine.c', 'musepi.c'))
 riscv_ss.add(when: 'CONFIG_SHAKTI_C', if_true: files('shakti_c.c'))
 riscv_ss.add(when: 'CONFIG_SIFIVE_E', if_true: files('sifive_e.c'))
 riscv_ss.add(when: 'CONFIG_SIFIVE_U', if_true: files('sifive_u.c'))
diff --git a/hw/riscv/musepi.c b/hw/riscv/musepi.c
new file mode 100644
index 0000000000000000000000000000000000000000..15e58681d557c0e3db102da94b00ba68b2165533
--- /dev/null
+++ b/hw/riscv/musepi.c
@@ -0,0 +1,49 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* SpacemiT MusePi Pro board */
+
+#include "qemu/osdep.h"
+#include "qemu/error-report.h"
+#include "qemu/units.h"
+#include "hw/riscv/spacemit-k1-machine.h"
+
+#define MUSEPI_PRO_DEFAULT_RAM_SIZE         (8 * GiB)
+#define MUSEPI_PRO_LARGE_RAM_SIZE           (16 * GiB)
+
+static void musepi_pro_machine_init(MachineState *machine)
+{
+    if (machine->ram_size != MUSEPI_PRO_DEFAULT_RAM_SIZE &&
+        machine->ram_size != MUSEPI_PRO_LARGE_RAM_SIZE) {
+        error_report("musepi-pro supports 8 GiB or 16 GiB of RAM");
+        exit(EXIT_FAILURE);
+    }
+
+    /*
+     * Do not advertise the "spacemit,k1" fallback. It selects OpenSBI
+     * platform code that accesses X60 CSRs and power management registers.
+     */
+    spacemit_k1_machine_init(machine, "SpacemiT MusePi Pro",
+                             "spacemit,musepi-pro");
+}
+
+static void musepi_pro_machine_class_init(ObjectClass *oc, const void *data)
+{
+    MachineClass *mc = MACHINE_CLASS(oc);
+
+    mc->desc = "SpacemiT MusePi Pro (K1 Linux boot subset)";
+    mc->init = musepi_pro_machine_init;
+    mc->default_ram_size = MUSEPI_PRO_DEFAULT_RAM_SIZE;
+    mc->default_ram_id = "musepi-pro.ram";
+}
+
+static const TypeInfo musepi_pro_machine_type = {
+    .name = MACHINE_TYPE_NAME("musepi-pro"),
+    .parent = TYPE_SPACEMIT_K1_MACHINE,
+    .class_init = musepi_pro_machine_class_init,
+};
+
+static void musepi_pro_machine_register_types(void)
+{
+    type_register_static(&musepi_pro_machine_type);
+}
+
+type_init(musepi_pro_machine_register_types)
diff --git a/hw/riscv/spacemit-k1-machine.c b/hw/riscv/spacemit-k1-machine.c
new file mode 100644
index 0000000000000000000000000000000000000000..a3dffd0bf84e244c3a60fee3162d813b4d5538ed
--- /dev/null
+++ b/hw/riscv/spacemit-k1-machine.c
@@ -0,0 +1,291 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+/* Common machine support for boards based on the SpacemiT K1 */
+
+#include "qemu/osdep.h"
+#include "qapi/error.h"
+#include "qemu/error-report.h"
+#include "qemu/units.h"
+#include "hw/core/loader.h"
+#include "hw/intc/sifive_plic.h"
+#include "hw/riscv/boot.h"
+#include "hw/riscv/fdt-common.h"
+#include "hw/riscv/spacemit-k1.h"
+#include "hw/riscv/spacemit-k1-machine.h"
+#include "system/address-spaces.h"
+#include "system/device_tree.h"
+#include "system/memory.h"
+#include "system/qtest.h"
+#include "target/riscv/cpu.h"
+#include "target/riscv/cpu-qom.h"
+
+#include <libfdt.h>
+
+enum {
+    K1_DRAM_LOW,
+    K1_DRAM_HIGH,
+    K1_DRAM_NUM,
+};
+
+static const MemMapEntry k1_dram_map[K1_DRAM_NUM] = {
+    [K1_DRAM_LOW] = { .base = 0, .size = 2 * GiB },
+    [K1_DRAM_HIGH] = { .base = 4 * GiB, .size = 0 },
+};
+
+static void spacemit_k1_create_fdt(SpacemitK1MachineState *s,
+                                   const char *model, const char *compatible)
+{
+    MachineState *ms = MACHINE(s);
+    const MemMapEntry *plic = &spacemit_k1_memmap[K1_DEV_PLIC];
+    const MemMapEntry *clint = &spacemit_k1_memmap[K1_DEV_CLINT];
+    const MemMapEntry *uart = &spacemit_k1_memmap[K1_DEV_UART0];
+    const MemMapEntry *low = &k1_dram_map[K1_DRAM_LOW];
+    const MemMapEntry *high = &k1_dram_map[K1_DRAM_HIGH];
+    g_autofree char *name = riscv_fdt_get_uart_nodename(uart->base);
+    uint32_t intc[SPACEMIT_K1_NUM_HARTS];
+    const SiFivePLICState *plic_dev = SIFIVE_PLIC(s->soc.plic);
+    size_t ncells = 2 * plic_dev->num_addrs;
+    g_autofree uint32_t *cells = g_new(uint32_t, ncells);
+    uint32_t phandle = 1;
+    void *fdt = riscv_create_board_device_tree(model, compatible, &s->fdt_size);
+
+    ms->fdt = fdt;
+    riscv_create_fdt_socket_memory(fdt, low->base, low->size, 0, false);
+    riscv_create_fdt_socket_memory(fdt, high->base, ms->ram_size - low->size,
+                                   0, false);
+
+    riscv_fdt_create_cpu_socket_subnode(fdt, SPACEMIT_K1_TIMEBASE_FREQ);
+    for (int i = 0; i < SPACEMIT_K1_NUM_CLUSTERS; i++) {
+        int base = i * SPACEMIT_K1_HARTS_PER_CLUSTER;
+
+        riscv_create_fdt_socket_cpus(fdt, s->soc.cpus[i].harts, i,
+                                     SPACEMIT_K1_HARTS_PER_CLUSTER, base,
+                                     &phandle, &intc[base], false, false);
+    }
+
+    riscv_create_fdt_socket_clint(fdt, clint->base, clint->size, 0, intc,
+                                  SPACEMIT_K1_NUM_HARTS, false);
+
+    /* The order of interrupts-extended defines the PLIC context IDs. */
+    for (unsigned int i = 0; i < plic_dev->num_addrs; i++) {
+        const PLICAddr *ctx = &plic_dev->addr_config[i];
+        int irq = ctx->mode == PLICMode_M ? IRQ_M_EXT : IRQ_S_EXT;
+
+        cells[2 * i] = cpu_to_be32(intc[ctx->hartid]);
+        cells[2 * i + 1] = cpu_to_be32(irq);
+    }
+    riscv_create_fdt_plic(fdt, plic->base, plic->size, phandle,
+                          FDT_PLIC_INT_CELLS, FDT_PLIC_ADDR_CELLS,
+                          cells, ncells * sizeof(*cells),
+                          SPACEMIT_K1_PLIC_NUM_SOURCES - 1, false, 0);
+
+    riscv_create_fdt_uart(fdt, uart, SPACEMIT_K1_UART0_IRQ,
+                          AIA_TYPE_NONE, SPACEMIT_K1_UART0_CLOCK_FREQ / 16,
+                          phandle);
+    qemu_fdt_setprop_cell(fdt, name, "reg-shift", 2);
+    qemu_fdt_setprop_cell(fdt, name, "reg-io-width", 4);
+    qemu_fdt_add_subnode(fdt, "/chosen");
+    qemu_fdt_setprop_string(fdt, "/chosen", "stdout-path", name);
+}
+
+static void spacemit_k1_map_memory(SpacemitK1MachineState *s)
+{
+    MachineState *machine = MACHINE(s);
+    MemoryRegion *system_memory = get_system_memory();
+    const MemMapEntry *low_dram =
+        &k1_dram_map[K1_DRAM_LOW];
+    const MemMapEntry *high_dram =
+        &k1_dram_map[K1_DRAM_HIGH];
+    uint64_t low_size = MIN(machine->ram_size, low_dram->size);
+    uint64_t high_size = machine->ram_size - low_size;
+
+    memory_region_init_alias(&s->low_ram, OBJECT(machine),
+                             "spacemit-k1.low-ram", machine->ram,
+                             0, low_size);
+    memory_region_add_subregion(system_memory, low_dram->base, &s->low_ram);
+
+    if (high_size) {
+        memory_region_init_alias(&s->high_ram, OBJECT(machine),
+                                 "spacemit-k1.high-ram", machine->ram,
+                                 low_size, high_size);
+        memory_region_add_subregion(system_memory, high_dram->base,
+                                    &s->high_ram);
+    }
+}
+
+static bool spacemit_k1_validate_machine(MachineState *machine)
+{
+    const CpuTopology *smp = &machine->smp;
+
+    if (machine->cpu_type &&
+        strcmp(machine->cpu_type, TYPE_RISCV_CPU_BASE64)) {
+        error_report("spacemit-k1 requires the generic rv64 CPU model");
+        return false;
+    }
+
+    if (smp->cpus != SPACEMIT_K1_NUM_HARTS ||
+        smp->max_cpus != SPACEMIT_K1_NUM_HARTS ||
+        smp->sockets != 1 ||
+        smp->clusters != SPACEMIT_K1_NUM_CLUSTERS ||
+        smp->cores != SPACEMIT_K1_HARTS_PER_CLUSTER ||
+        smp->threads != 1) {
+        error_report("spacemit-k1 requires "
+                     "cpus=8,sockets=1,clusters=2,cores=4,threads=1,maxcpus=8");
+        return false;
+    }
+
+    return true;
+}
+
+void spacemit_k1_machine_init(MachineState *machine, const char *model,
+                              const char *compatible)
+{
+    SpacemitK1MachineState *s = SPACEMIT_K1_MACHINE(machine);
+    const MemMapEntry *low_dram =
+        &k1_dram_map[K1_DRAM_LOW];
+    const MemMapEntry *sram = &spacemit_k1_memmap[K1_DEV_SRAM];
+    RISCVBootInfo boot_info;
+    hwaddr firmware_load_addr = 0;
+    hwaddr firmware_end_addr;
+    hwaddr fdt_load_addr;
+    uint64_t kernel_entry = 0;
+    Error *local_err = NULL;
+
+    if (!spacemit_k1_validate_machine(machine)) {
+        exit(EXIT_FAILURE);
+    }
+
+    spacemit_k1_map_memory(s);
+    if (!qdev_realize(DEVICE(&s->soc), NULL, &local_err)) {
+        error_report_err(local_err);
+        exit(EXIT_FAILURE);
+    }
+
+    /* Device introspection needs the realized SoC but no boot payload. */
+    if (qtest_enabled() && !machine->dtb && !machine->firmware &&
+        !machine->kernel_filename && !machine->initrd_filename) {
+        return;
+    }
+
+    riscv_boot_info_init_discontig_mem(
+        &boot_info, &s->soc.cpus[0], low_dram->base, low_dram->size);
+
+    if (machine->dtb) {
+        machine->fdt = load_device_tree(machine->dtb, &s->fdt_size);
+        if (!machine->fdt) {
+            error_report("failed to load K1 device tree");
+            exit(EXIT_FAILURE);
+        }
+        if (fdt_path_offset(machine->fdt, "/chosen") < 0) {
+            qemu_fdt_add_subnode(machine->fdt, "/chosen");
+        }
+    } else {
+        spacemit_k1_create_fdt(s, model, compatible);
+    }
+
+    firmware_end_addr = riscv_find_and_load_firmware(
+        machine, &boot_info, riscv_default_firmware_name(&s->soc.cpus[0]),
+        &firmware_load_addr, NULL);
+    if (firmware_end_addr > low_dram->base + low_dram->size ||
+        firmware_end_addr < firmware_load_addr) {
+        error_report("K1 firmware must fit in the low 2 GiB RAM bank");
+        exit(EXIT_FAILURE);
+    }
+
+    if (machine->kernel_filename) {
+        if (machine->firmware && !strcmp(machine->firmware, "none")) {
+            error_report("spacemit-k1 Linux boot requires OpenSBI firmware");
+            exit(EXIT_FAILURE);
+        }
+        riscv_load_kernel(machine, &boot_info,
+                          MAX(riscv_calc_kernel_start_addr(&boot_info,
+                                                           firmware_end_addr),
+                              low_dram->base),
+                          true, NULL);
+        if (boot_info.image_low_addr < firmware_end_addr ||
+            boot_info.image_high_addr > low_dram->base + low_dram->size ||
+            boot_info.image_high_addr < boot_info.image_low_addr) {
+            error_report("K1 Linux image overlaps firmware or "
+                         "does not fit in the low RAM bank");
+            exit(EXIT_FAILURE);
+        }
+        if (boot_info.initrd_size &&
+            (boot_info.initrd_start < boot_info.image_high_addr ||
+             boot_info.initrd_start + boot_info.initrd_size >
+                 low_dram->base + low_dram->size ||
+             boot_info.initrd_start + boot_info.initrd_size <
+                 boot_info.initrd_start)) {
+            error_report("K1 initrd overlaps the Linux image or "
+                         "does not fit in the low RAM bank");
+            exit(EXIT_FAILURE);
+        }
+        kernel_entry = boot_info.image_low_addr;
+    }
+
+    fdt_load_addr = riscv_compute_fdt_addr(
+        low_dram->base, low_dram->size, machine, &boot_info);
+    if (fdt_load_addr + fdt_totalsize(machine->fdt) >
+            low_dram->base + low_dram->size) {
+        error_report("K1 DTB does not fit in the low RAM bank");
+        exit(EXIT_FAILURE);
+    }
+    if ((boot_info.kernel_size &&
+         boot_info.image_high_addr > fdt_load_addr) ||
+        (boot_info.initrd_size &&
+         boot_info.initrd_start + boot_info.initrd_size >
+             fdt_load_addr)) {
+        error_report("K1 DTB overlaps the Linux image or initrd");
+        exit(EXIT_FAILURE);
+    }
+    riscv_load_fdt(fdt_load_addr, machine->fdt);
+
+    riscv_setup_rom_reset_vec(machine, &s->soc.cpus[0], firmware_load_addr,
+                              sram->base, sram->size,
+                              kernel_entry, fdt_load_addr);
+}
+
+static void spacemit_k1_machine_instance_init(Object *obj)
+{
+    SpacemitK1MachineState *s = SPACEMIT_K1_MACHINE(obj);
+    MachineState *machine = MACHINE(obj);
+
+    object_initialize_child(obj, "soc", &s->soc, TYPE_SPACEMIT_K1_SOC);
+    machine->smp.cpus = SPACEMIT_K1_NUM_HARTS;
+    machine->smp.max_cpus = SPACEMIT_K1_NUM_HARTS;
+    machine->smp.sockets = 1;
+    machine->smp.clusters = SPACEMIT_K1_NUM_CLUSTERS;
+    machine->smp.cores = SPACEMIT_K1_HARTS_PER_CLUSTER;
+    machine->smp.threads = 1;
+}
+
+static void spacemit_k1_machine_class_init(ObjectClass *oc,
+                                           const void *data)
+{
+    MachineClass *mc = MACHINE_CLASS(oc);
+    static const char *const valid_cpu_types[] = {
+        TYPE_RISCV_CPU_BASE64,
+        NULL,
+    };
+
+    mc->min_cpus = SPACEMIT_K1_NUM_HARTS;
+    mc->max_cpus = SPACEMIT_K1_NUM_HARTS;
+    mc->default_cpus = SPACEMIT_K1_NUM_HARTS;
+    mc->default_cpu_type = TYPE_RISCV_CPU_BASE64;
+    mc->valid_cpu_types = valid_cpu_types;
+    mc->smp_props.clusters_supported = true;
+}
+
+static const TypeInfo spacemit_k1_machine_type = {
+    .name = TYPE_SPACEMIT_K1_MACHINE,
+    .parent = TYPE_MACHINE,
+    .abstract = true,
+    .instance_size = sizeof(SpacemitK1MachineState),
+    .instance_init = spacemit_k1_machine_instance_init,
+    .class_init = spacemit_k1_machine_class_init,
+};
+
+static void spacemit_k1_machine_register_types(void)
+{
+    type_register_static(&spacemit_k1_machine_type);
+}
+
+type_init(spacemit_k1_machine_register_types)
diff --git a/include/hw/riscv/spacemit-k1-machine.h b/include/hw/riscv/spacemit-k1-machine.h
new file mode 100644
index 0000000000000000000000000000000000000000..8a63d5bf060b39c3e65aecd2f789546ec3cae012
--- /dev/null
+++ b/include/hw/riscv/spacemit-k1-machine.h
@@ -0,0 +1,24 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#ifndef HW_RISCV_SPACEMIT_K1_MACHINE_H
+#define HW_RISCV_SPACEMIT_K1_MACHINE_H
+
+#include "hw/riscv/spacemit-k1.h"
+
+#define TYPE_SPACEMIT_K1_MACHINE MACHINE_TYPE_NAME("spacemit-k1")
+
+OBJECT_DECLARE_SIMPLE_TYPE(SpacemitK1MachineState, SPACEMIT_K1_MACHINE)
+
+struct SpacemitK1MachineState {
+    MachineState parent_obj;
+
+    SpacemitK1SoCState soc;
+    MemoryRegion low_ram;
+    MemoryRegion high_ram;
+    int fdt_size;
+};
+
+void spacemit_k1_machine_init(MachineState *machine, const char *model,
+                              const char *compatible);
+
+#endif


