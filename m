Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C45606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=j6BVGezQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjzU3-0007AQ-4C; Sat, 02 Jan 2027 08:49:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzU0-00079Z-6I; Sat, 02 Jan 2027 08:49:20 -0500
Received: from out162-62-57-252.mail.qq.com ([162.62.57.252])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzTw-0005fe-34; Sat, 02 Jan 2027 08:49:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798897751; bh=92wu5Lhn2msGsuUNwbRu5GxX/Uv+q4wBkIwL8G+WN1Q=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=j6BVGezQtQNvQ1tWKA5yRcn5iAGA/Zvzz79Ygxi/3BlgXuKTP21GOspqbeD42atWd
 H8x7KifZOc6w2JUsn2wAS/K4elDnnzYm+QfOMnDpO38M8I1MLlcKhpSwJEDAGq0wFG
 bnbmrjQOfLzH23f+PVbaYgurRRcoKNHO80oF4ua4=
Received: from localhost.localdomain ([223.11.166.218])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id C3529034; Sat, 02 Jan 2027 21:48:53 +0800
X-QQ-mid: xmsmtpt1798897749tkc1a8mp6
Message-ID: <tencent_6A9C040693C257ED4465129BDA27D0A86B05@qq.com>
X-QQ-XMAILINFO: OcTb2G6uzxM4w42d9WDLlthMsrY3b5i30iDcaDIQqQ6/GuwscPVIYVFHKsMRA8
 wk/ZXgVlFOxtlMtue014UbW9ic+6IXXXvsR1NUWKSig6x805JCXSiQKsHGOT0G9vnqhPUM2bTn/7
 sF9h8IaVVjwqBdTC1ZmyYCbxVhUP8t1qTFWOBzJVik+6lieSJLQvJiuC6qhROVyKuGNoFwMb2JMj
 TUQLwotYLbXYXpFp6aqkyeE8/1POU2TQPI+joYQzDmGB3Iab4tYUzpjFTlxVecDd9h40XdLgkZx8
 XbNWmaW6Kjdbyt7XpNLuRNjpSPTEZYYIoLsATu9Db46WMEDVG6l77a0ufjMSqAvSFYdhFKqFg60q
 Bw33K6Gu5Y8b50Ldx/xMiahKdnwzZKSDXPz4mTnS55SfCZzgSgoLu65SD3HZuhB+y5C7WqrKFajw
 twmBCTv6ESzWUeCXxs+qWBTRxN1zZzY1jKKzrgjqVkSXYpNJhG45OfaAkUBIroG1/L1Az8Go32C2
 G2YREnjwHe9dufqVsMtUh6DYKPofyJUQY+7GG14e/2lCcWCwD0aTsEPG2P4E2MrGVKQ8vzTEaYux
 UZScI7iw31XyP9E5D45FPHW1f77oRY6SjpZGc6Ri4Rk+XXGWf15koJA3vxres/DBIikzazmF67bl
 6wWJLR59VzjxRUM6dEAaQPamX2JDQOG7rcD8S0rn0igheEtBm0tHoZniZub76IFQ0ObIBEKhomTA
 wWCJK03wq+RyjQY3rWowO0zSukNLnbX9w6TNwsahynljBd/I1sdQTD8KIYnwQxrUU++4UO067mZ5
 21CPJJytK2F99otm2B8iAICr5bIRcQ9XcKxhInkb7br89KKOSJPjPXXgpMsroNGfieD3ooGX4CLP
 L7Rft6R0lYF0wkRU8H0EYsF2P/Exxt054eFxMQE3vRNuX+8jtFLRUQ/VHy8axS7+GoW6KFSAHx9O
 JMn8VnP4SXiiPaC5tSWtr3EYxbc8D1Wf03fwUggrHggKlgFCewITeswZxmuY79AqTTB4m+xWuswZ
 4rNXQIQzMBRf/TbPa/0LJQR0nlotzJ65/kERuS8dJA76HU8TsWRHgsipJik2VsaGhfEgMy72CnYA
 JwK9B+rJTOEjRDCrEerj6FDl8SrJQckiA7SYQS1QiP/PH0Gm/5aH7XYvSfs7qQxIJm+HQyx3tB49
 duxDyc5oQbaUF0WQ==
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 daniel.barboza@oss.qualcomm.com, chao.liu@processmission.com,
 asrinivasan@oss.tenstorrent.com, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Subject: [PATCH v3 RESEND 3/5] tests/qtest: Add tests for the SpacemiT K1
 machine
Date: Sat,  2 Jan 2027 21:48:46 +0800
X-OQ-MSGID: <20270102134848.243555-3-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_A26052869A3B30AF6B83441B33D377E60405@qq.com>
References: <tencent_A26052869A3B30AF6B83441B33D377E60405@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.252; envelope-from=2799485837@qq.com;
 helo=out162-62-57-252.mail.qq.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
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

Add six qtests covering CPU topology, memory layout, UART
register access and interrupt outputs from the ACLINT and PLIC.

Verify the device tree generated by QEMU, the PLIC interrupt
context mapping and the handling of invalid configurations.

Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Chunyao Li <2799485837@qq.com>
---
 MAINTAINERS                    |   1 +
 tests/qtest/meson.build        |   3 +
 tests/qtest/spacemit-k1-test.c | 325 +++++++++++++++++++++++++++++++++
 3 files changed, 329 insertions(+)
 create mode 100644 tests/qtest/spacemit-k1-test.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 55b82f4cb054f827d1a06e9209d51e415730f01f..10c9b22d9d74ba3e58e8a3637fa1daf72dc4e99c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1944,6 +1944,7 @@ F: hw/riscv/spacemit-k1-machine.c
 F: hw/riscv/spacemit-k1.c
 F: include/hw/riscv/spacemit-k1-machine.h
 F: include/hw/riscv/spacemit-k1.h
+F: tests/qtest/spacemit-k1-test.c
 
 RX Machines
 -----------
diff --git a/tests/qtest/meson.build b/tests/qtest/meson.build
index 0b2b27a052ef90533300676f4dfebf13a3ffe8a3..0ada6d23e827e6930ff53e29829524d68b4d5f66 100644
--- a/tests/qtest/meson.build
+++ b/tests/qtest/meson.build
@@ -324,6 +324,8 @@ qtests_riscv32 = \
 
 qtests_riscv64 = ['riscv-csr-test'] + \
   (config_all_accel.has_key('CONFIG_TCG') ? ['riscv-mip-test'] : []) + \
+  (config_all_devices.has_key('CONFIG_SPACEMIT_K1') ?
+   ['spacemit-k1-test'] : []) + \
   (unpack_edk2_blobs ? ['bios-tables-test'] : []) + \
   (config_all_devices.has_key('CONFIG_IOMMU_TESTDEV') and
    config_all_devices.has_key('CONFIG_RISCV_IOMMU') ?
@@ -451,6 +453,7 @@ qtests = {
   'pnv-xive2-test': files('pnv-xive2-common.c', 'pnv-xive2-flush-sync.c',
                           'pnv-xive2-nvpg_bar.c'),
   'qos-test': [chardev, io, qos_test_ss.apply({}).sources()],
+  'spacemit-k1-test': [fdt],
   'tpm-crb-swtpm-test': [io, tpmemu_files],
   'tpm-crb-test': [io, tpmemu_files],
   'tpm-tis-swtpm-test': [io, tpmemu_files, 'tpm-tis-util.c'],
diff --git a/tests/qtest/spacemit-k1-test.c b/tests/qtest/spacemit-k1-test.c
new file mode 100644
index 0000000000000000000000000000000000000000..4fe135a69c49b42e7f3e3949c7966efe721d4504
--- /dev/null
+++ b/tests/qtest/spacemit-k1-test.c
@@ -0,0 +1,325 @@
+/*
+ * QTest for the SpacemiT MusePi Pro machine
+ *
+ * SPDX-License-Identifier: GPL-2.0-or-later
+ */
+
+#include "qemu/osdep.h"
+#include <libfdt.h>
+#include "libqtest.h"
+#include "qobject/qdict.h"
+#include "qobject/qlist.h"
+
+#define K1_NUM_HARTS              8
+#define K1_HARTS_PER_CLUSTER      4
+#define K1_TIMEBASE_FREQ          24000000
+#define K1_FDT_MAX_SIZE           (64 * 1024)
+
+#define K1_LOW_RAM_SIZE           UINT64_C(0x80000000)
+#define K1_HIGH_RAM_BASE          UINT64_C(0x100000000)
+#define K1_HIGH_RAM_SIZE          UINT64_C(0x180000000)
+#define K1_FDT_ADDR               UINT64_C(0x7fe00000)
+#define K1_SRAM_BASE              UINT64_C(0xc0800000)
+#define K1_SRAM_SIZE              UINT64_C(0x40000)
+#define K1_UART0_BASE             UINT64_C(0xd4017000)
+#define K1_PLIC_BASE              UINT64_C(0xe0000000)
+#define K1_CLINT_BASE             UINT64_C(0xe4000000)
+#define K1_UART0_IRQ              42
+
+#define UART_RBR                  0x00
+#define UART_IER                  0x04
+#define UART_LSR                  0x14
+#define UART_LSR_DR               0x01
+#define UART_LSR_EMPTY            0x60
+
+#define PLIC_PRIORITY(irq)        (4 * (irq))
+#define PLIC_ENABLE_M0            0x2000
+#define PLIC_CONTEXT_M0           0x200000
+#define PLIC_CLAIM                0x04
+#define ACLINT_MTIME              0xbff8
+
+static QTestState *k1_qtest_init(void)
+{
+    return qtest_init("-machine musepi-pro -bios none -display none "
+                      "-nodefaults");
+}
+
+static char *k1_unattached_device_path(QTestState *qts, const char *type)
+{
+    g_autoptr(QDict) response = qtest_qmp(qts,
+        "{ 'execute': 'qom-list',"
+        "  'arguments': { 'path': '/machine/unattached' } }");
+    g_autofree char *child_type = g_strdup_printf("child<%s>", type);
+    QList *properties = qdict_get_qlist(response, "return");
+    QListEntry *entry;
+    char *path = NULL;
+
+    QLIST_FOREACH_ENTRY(properties, entry) {
+        QDict *property = qobject_to(QDict, entry->value);
+
+        if (g_str_equal(qdict_get_str(property, "type"), child_type)) {
+            g_assert_null(path);
+            path = g_strdup_printf("/machine/unattached/%s",
+                                   qdict_get_str(property, "name"));
+        }
+    }
+    g_assert_nonnull(path);
+    return path;
+}
+
+static void test_topology(void)
+{
+    QTestState *qts = k1_qtest_init();
+    QDict *response = qtest_qmp(qts, "{ 'execute': 'query-cpus-fast' }");
+    QList *cpus = qdict_get_qlist(response, "return");
+    QListEntry *entry;
+    bool seen[K1_NUM_HARTS] = { false };
+
+    g_assert_nonnull(cpus);
+    g_assert_cmpuint(qlist_size(cpus), ==, K1_NUM_HARTS);
+    QLIST_FOREACH_ENTRY(cpus, entry) {
+        QDict *cpu = qobject_to(QDict, entry->value);
+        unsigned int index = qdict_get_int(cpu, "cpu-index");
+        g_autofree char *path = NULL;
+
+        g_assert_cmpuint(index, <, K1_NUM_HARTS);
+        g_assert_false(seen[index]);
+        seen[index] = true;
+        path = g_strdup_printf("/machine/soc/cluster%u/cpus/harts[%u]",
+                               index / K1_HARTS_PER_CLUSTER,
+                               index % K1_HARTS_PER_CLUSTER);
+        g_assert_cmpstr(qdict_get_str(cpu, "qom-path"), ==, path);
+    }
+    for (unsigned int i = 0; i < K1_NUM_HARTS; i++) {
+        g_assert_true(seen[i]);
+    }
+    qobject_unref(response);
+    qtest_quit(qts);
+}
+
+static void test_memory_and_uart(void)
+{
+    QTestState *qts = k1_qtest_init();
+
+    qtest_writeq(qts, K1_LOW_RAM_SIZE - 8, UINT64_C(0x123456789abcdef0));
+    qtest_writeq(qts, K1_HIGH_RAM_BASE + K1_HIGH_RAM_SIZE - 8,
+                 UINT64_C(0xfedcba9876543210));
+    g_assert_cmphex(qtest_readq(qts, K1_LOW_RAM_SIZE - 8), ==,
+                    UINT64_C(0x123456789abcdef0));
+    g_assert_cmphex(qtest_readq(qts, K1_HIGH_RAM_BASE + K1_HIGH_RAM_SIZE - 8),
+                    ==, UINT64_C(0xfedcba9876543210));
+    g_assert_cmphex(qtest_readl(qts, K1_SRAM_BASE), ==, 0x00000297);
+    qtest_writel(qts, K1_SRAM_BASE + K1_SRAM_SIZE - 4, 0x5a5a5a5a);
+    g_assert_cmphex(qtest_readl(qts, K1_SRAM_BASE + K1_SRAM_SIZE - 4), ==,
+                    0x5a5a5a5a);
+    g_assert_cmphex(qtest_readl(qts, K1_UART0_BASE + UART_LSR), ==,
+                    UART_LSR_EMPTY);
+    qtest_writel(qts, K1_UART0_BASE + UART_IER, 1);
+    g_assert_cmphex(qtest_readl(qts, K1_UART0_BASE + UART_IER), ==, 1);
+    qtest_quit(qts);
+}
+
+static void test_aclint(void)
+{
+    QTestState *qts = k1_qtest_init();
+    g_autofree char *swi_path = k1_unattached_device_path(qts,
+                                                          "riscv.aclint.swi");
+    uint64_t before = qtest_readq(qts, K1_CLINT_BASE + ACLINT_MTIME);
+
+    qtest_irq_intercept_out(qts, swi_path);
+    qtest_clock_step(qts, 1000000);
+    g_assert_cmpuint(qtest_readq(qts, K1_CLINT_BASE + ACLINT_MTIME) - before,
+                     ==, K1_TIMEBASE_FREQ / 1000);
+    qtest_writel(qts, K1_CLINT_BASE + 4 * 7, 1);
+    g_assert_true(qtest_get_irq(qts, 7));
+    g_assert_false(qtest_get_irq(qts, 0));
+    qtest_writel(qts, K1_CLINT_BASE + 4 * 7, 0);
+    g_assert_false(qtest_get_irq(qts, 7));
+    qtest_quit(qts);
+}
+
+static void test_uart_plic(void)
+{
+    const uint32_t irq_mask = 1U << (K1_UART0_IRQ % 32);
+    int serial_fd;
+    QTestState *qts = qtest_init_with_serial(
+        "-machine musepi-pro -bios none -display none -nodefaults",
+        &serial_fd);
+    g_autofree char *plic_path = k1_unattached_device_path(qts,
+                                                          "riscv.sifive.plic");
+    bool received = false;
+
+    qtest_irq_intercept_out(qts, plic_path);
+    qtest_writel(qts, K1_PLIC_BASE + PLIC_PRIORITY(K1_UART0_IRQ), 3);
+    g_assert_cmphex(qtest_readl(qts, K1_PLIC_BASE +
+                                PLIC_PRIORITY(K1_UART0_IRQ)), ==, 3);
+    /* qtest does not realize the ISA, so the PLIC has M contexts only. */
+    qtest_writel(qts, K1_PLIC_BASE + PLIC_ENABLE_M0 +
+                       4 * (K1_UART0_IRQ / 32), irq_mask);
+    g_assert_cmphex(qtest_readl(qts, K1_PLIC_BASE + PLIC_ENABLE_M0 +
+                                4 * (K1_UART0_IRQ / 32)), ==, irq_mask);
+    qtest_writel(qts, K1_PLIC_BASE + PLIC_CONTEXT_M0, 0);
+    qtest_writel(qts, K1_UART0_BASE + UART_IER, 1);
+    g_assert_cmpint(send(serial_fd, "K", 1, 0), ==, 1);
+    for (unsigned int i = 0; i < 10000; i++) {
+        if (qtest_readl(qts, K1_UART0_BASE + UART_LSR) & UART_LSR_DR) {
+            received = true;
+            break;
+        }
+        g_usleep(100);
+    }
+    g_assert_true(received);
+    /* PLIC exports supervisor lines first, then machine lines. */
+    g_assert_true(qtest_get_irq(qts, K1_NUM_HARTS));
+    g_assert_cmphex(qtest_readl(qts, K1_UART0_BASE + UART_RBR), ==, 'K');
+    g_assert_cmphex(qtest_readl(qts, K1_PLIC_BASE + PLIC_CONTEXT_M0 +
+                                PLIC_CLAIM), ==, K1_UART0_IRQ);
+    qtest_writel(qts, K1_PLIC_BASE + PLIC_CONTEXT_M0 + PLIC_CLAIM,
+                 K1_UART0_IRQ);
+    g_assert_false(qtest_get_irq(qts, K1_NUM_HARTS));
+
+    close(serial_fd);
+    qtest_quit(qts);
+}
+
+static void test_generated_fdt(void)
+{
+    QTestState *qts = k1_qtest_init();
+    struct fdt_header header;
+    g_autofree void *fdt = NULL;
+    const fdt32_t *reg, *interrupts;
+    const char *value;
+    int node, len;
+    uint32_t size;
+
+    qtest_memread(qts, K1_FDT_ADDR, &header, sizeof(header));
+    size = fdt_totalsize(&header);
+    g_assert_cmpuint(size, <=, K1_FDT_MAX_SIZE);
+    fdt = g_malloc(size);
+    qtest_memread(qts, K1_FDT_ADDR, fdt, size);
+    g_assert_cmpint(fdt_check_header(fdt), ==, 0);
+    g_assert_cmpint(fdt_node_check_compatible(fdt, 0,
+                                              "spacemit,musepi-pro"), ==, 0);
+
+    /* The hardware K1 platform driver needs unmodelled X60 CSRs. */
+    g_assert_cmpint(fdt_node_check_compatible(fdt, 0, "spacemit,k1"), >, 0);
+    node = fdt_path_offset(fdt, "/cpus");
+    reg = fdt_getprop(fdt, node, "timebase-frequency", &len);
+    g_assert_cmpint(len, ==, sizeof(*reg));
+    g_assert_cmpuint(fdt32_to_cpu(*reg), ==, K1_TIMEBASE_FREQ);
+
+    /* Under qtest each hart has only its M-mode PLIC context. */
+    node = fdt_path_offset(fdt, "/soc/interrupt-controller@e0000000");
+    interrupts = fdt_getprop(fdt, node, "interrupts-extended", &len);
+    g_assert_nonnull(interrupts);
+    g_assert_cmpint(len, ==, 2 * K1_NUM_HARTS * sizeof(*interrupts));
+
+    for (unsigned int hartid = 0; hartid < K1_NUM_HARTS; hartid++) {
+        g_autofree char *name = g_strdup_printf("/cpus/cpu@%x", hartid);
+
+        node = fdt_path_offset(fdt, name);
+        g_assert_cmpint(node, >=, 0);
+        g_assert_cmpint(fdt_node_check_compatible(fdt, node, "riscv"), ==,
+                        0);
+        g_assert_cmpint(fdt_node_check_compatible(fdt, node,
+                                                  "spacemit,x60"), !=, 0);
+        value = fdt_getprop(fdt, node, "riscv,isa", &len);
+        g_assert_nonnull(value);
+        g_assert_true(g_str_has_prefix(value, "rv64"));
+        g_assert_null(fdt_getprop(fdt, node, "clocks", NULL));
+        g_assert_null(fdt_getprop(fdt, node, "cpu-supply", NULL));
+        g_assert_null(fdt_getprop(fdt, node, "operating-points-v2", NULL));
+
+        node = fdt_subnode_offset(fdt, node, "interrupt-controller");
+        g_assert_cmpint(node, >=, 0);
+        g_assert_cmpuint(fdt_get_phandle(fdt, node), !=, 0);
+        g_assert_cmpuint(fdt32_to_cpu(interrupts[2 * hartid]), ==,
+                         fdt_get_phandle(fdt, node));
+        g_assert_cmpuint(fdt32_to_cpu(interrupts[2 * hartid + 1]), ==, 11);
+    }
+
+    node = fdt_path_offset(fdt, "/memory@0");
+    g_assert_cmpint(node, >=, 0);
+    reg = fdt_getprop(fdt, node, "reg", &len);
+    g_assert_nonnull(reg);
+    g_assert_cmpint(len, ==, 4 * sizeof(*reg));
+    g_assert_cmphex(fdt64_ld((const fdt64_t *)reg), ==, 0);
+    g_assert_cmphex(fdt64_ld((const fdt64_t *)(reg + 2)), ==, K1_LOW_RAM_SIZE);
+
+    node = fdt_path_offset(fdt, "/memory@100000000");
+    reg = fdt_getprop(fdt, node, "reg", &len);
+    g_assert_cmpint(len, ==, 4 * sizeof(*reg));
+    g_assert_cmphex(fdt64_ld((const fdt64_t *)reg), ==, K1_HIGH_RAM_BASE);
+    g_assert_cmphex(fdt64_ld((const fdt64_t *)(reg + 2)), ==, K1_HIGH_RAM_SIZE);
+
+    node = fdt_path_offset(fdt, "/soc/serial@d4017000");
+    g_assert_cmpint(node, >=, 0);
+    g_assert_cmpint(fdt_node_check_compatible(fdt, node, "ns16550a"), ==,
+                    0);
+    g_assert_cmpint(fdt_node_check_compatible(fdt, node,
+                                              "intel,xscale-uart"), !=, 0);
+    reg = fdt_getprop(fdt, node, "reg-shift", &len);
+    g_assert_cmpint(len, ==, sizeof(*reg));
+    g_assert_cmpuint(fdt32_to_cpu(*reg), ==, 2);
+    reg = fdt_getprop(fdt, node, "reg-io-width", &len);
+    g_assert_cmpint(len, ==, sizeof(*reg));
+    g_assert_cmpuint(fdt32_to_cpu(*reg), ==, 4);
+    reg = fdt_getprop(fdt, node, "clock-frequency", &len);
+    g_assert_nonnull(reg);
+    g_assert_cmpint(len, ==, sizeof(*reg));
+    g_assert_cmpuint(fdt32_to_cpu(*reg), ==, 1843200);
+    g_assert_null(fdt_getprop(fdt, node, "clocks", NULL));
+    g_assert_null(fdt_getprop(fdt, node, "resets", NULL));
+    g_assert_null(fdt_getprop(fdt, node, "pinctrl-0", NULL));
+    g_assert_null(fdt_getprop(fdt, node, "pinctrl-names", NULL));
+
+    qtest_quit(qts);
+}
+
+static void k1_assert_invalid(const char *const *argv, const char *message)
+{
+    g_autofree char *stderr_buf = NULL;
+    g_autoptr(GError) error = NULL;
+    int status;
+
+    g_assert_true(g_spawn_sync(NULL, (char **)argv, NULL,
+                               G_SPAWN_STDOUT_TO_DEV_NULL, NULL, NULL,
+                               NULL, &stderr_buf, &status, &error));
+    g_assert_no_error(error);
+    g_assert_false(g_spawn_check_exit_status(status, NULL));
+    g_assert_nonnull(strstr(stderr_buf, message));
+}
+
+static void test_invalid_config(void)
+{
+    const char *const invalid_ram[] = {
+        qtest_qemu_binary(NULL), "-machine", "musepi-pro", "-m", "4G",
+        "-bios", "none", "-display", "none", "-nodefaults",
+        "-device", "spacemit-k1-test-invalid", NULL,
+    };
+    const char *const invalid_topology[] = {
+        qtest_qemu_binary(NULL), "-machine", "musepi-pro",
+        "-smp", "8,clusters=1,cores=8", "-bios", "none",
+        "-display", "none", "-nodefaults",
+        "-device", "spacemit-k1-test-invalid", NULL,
+    };
+
+    k1_assert_invalid(invalid_ram, "supports 8 GiB or 16 GiB");
+    k1_assert_invalid(invalid_topology, "requires cpus=8");
+}
+
+int main(int argc, char **argv)
+{
+    g_test_init(&argc, &argv, NULL);
+
+    if (qtest_has_machine("musepi-pro")) {
+        qtest_add_func("/spacemit-k1/topology", test_topology);
+        qtest_add_func("/spacemit-k1/memory-uart", test_memory_and_uart);
+        qtest_add_func("/spacemit-k1/aclint", test_aclint);
+        qtest_add_func("/spacemit-k1/uart-plic", test_uart_plic);
+        qtest_add_func("/spacemit-k1/generated-fdt", test_generated_fdt);
+        qtest_add_func("/spacemit-k1/invalid-config", test_invalid_config);
+    }
+
+    return g_test_run();
+}
-- 
2.34.1


