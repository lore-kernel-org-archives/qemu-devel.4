Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA170606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=SdXsGZrg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJdo-0000xa-6J; Wed, 23 Dec 2026 05:32:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xgJdm-0000vw-2f; Wed, 23 Dec 2026 05:32:14 -0500
Received: from out203-205-221-192.mail.qq.com ([203.205.221.192])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xgJdi-00023R-UI; Wed, 23 Dec 2026 05:32:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798021926; bh=uqmGClCH1Dg3dGKzVmK91dGSNPUVx3IUOIC8cEaUIjM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=SdXsGZrgE8/XJ/LJ3LJJcLQSME+/cm4y6F2RkB5SdAdGfaXdDFUBRx8v6uiKjD9uM
 ftESKF7g7uveGeJCs3vvjYWV3VslL36G0/HitfVU2Dhwl9HYmm0WJdEAZspNKOCDX1
 wm9sAiKFXJtF67JevOQtyLePVbLa/5dexFkIUWXs=
Received: from localhost.localdomain ([240e:325:6ab:c700:d366:3965:ebb0:83c1])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 7EF3F40F; Wed, 23 Dec 2026 18:31:47 +0800
X-QQ-mid: xmsmtpt1798021924t2fglxxkp
Message-ID: <tencent_AE6AF8A29DE84CBA51F3060A75E991A8630A@qq.com>
X-QQ-XMAILINFO: M0Kf5GqryI/Or099q2ehhOb3j5ZI9u01q3VA45GucV+yqspAMlWATAH3cZkvKC
 kBubVgfiWPWRp2SQTxkesJwDxywN5gs0IQebfWZSw7LhNdZ+dLLEMczl4LV1pwfPpcyYmVYF7p+y
 Awle6IZxtkFjYbW+EbLzFpAuwDc5lHfGVA1/O55vnBYBlSknrpAj+zkkXBVan7fnmWCp7rroy5Ta
 mx4lmMybHEdHfxnIz2Vitfw3lDfuQKknmgW4Mdc4qwpPWXhLeI9gKAy5jSYrceEtOfEgFFM3vLyu
 qLuftarTsMcQRkUq519W4AoEMuw4BeoSx54WYMucF+doN3VWrcG8aeP/EpS7HA9rXsGhv6Nx1ifL
 xvaGCvM8+dKlcPRbJWzOazLF9vADEqB6BkO41clkdZgSWSmQBR+D9ssaqbtMIes0oECuzmUaAdLZ
 YyfPgp9kqCKi7DjwWnotVTGtav+ts+S3EfLm3hE/TxTTJqOemPL7K+ejmxdgF1DhB2zXK/8IkRPJ
 MrFNzkhskQrG732DXCT6WUXtLX5N1joQRnPFITJSXDFTQ5HSnKIAxnnlfvQnY6YrBQcqAG0/vwx0
 qLmCcKkCb2YzdOlNpAvkKqv0HfTaA7vp5VEMYPeqB1E/6HA8RyoxV4YhEgg3TbWGs1VRjHwbpF2W
 as04VEX4npz87XMkoovixQur72o7BaMy10uXgVNnOeaEfsV3xkpzO+lcJcgPd5uaq84P/2WDyOkN
 bCXlThla0Hmj4N4Z3lx0WNLMQ0QCCKu7Bx7WrcuAErUq0niaw8hCJoPec3qq7loEhEgkzBlt+FJs
 f4mS6IuHTZp0/slrk8GGv5OHn02oOfxabXnWIEnEkk2r43dmMJZVYHEry7bwcW8wlaX6tEKD6eAK
 326kvlHwTwyGpdfD1UPq9oaaqa4WpIupUIGz3T/nREwahj8hkX5XdlT6cVP7b951f6iFrG0FHDll
 ty7zlA2YjC/gHvGX8eHqTZcEwgnB+I2hPn3hEcb9r9Df5rVw3xTYbbgBNtZJtJkshMeWhIPeAgud
 ixhE15fuI5cZBzELDtDc242QWxv9Y/KauG1FNiXwRE5kADtK0qervKZkNM8SBa+d+MK86Cs+WUiX
 uoL0v5zSDxRaqftXEP0Pdgns6UqvfcsxOBqJBfQT2GQ04v2oc=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 daniel.barboza@oss.qualcomm.com, chao.liu@processmission.com,
 asrinivasan@oss.tenstorrent.com, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PATCH v2 4/5] tests/functional: Test Linux boot on MusePi Pro
Date: Wed, 23 Dec 2026 18:31:40 +0800
X-OQ-MSGID: <20261223103141.3534259-4-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_0DA6A1EFC009E4A403B5752056573F492C06@qq.com>
References: <tencent_0DA6A1EFC009E4A403B5752056573F492C06@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.192; envelope-from=2799485837@qq.com;
 helo=out203-205-221-192.mail.qq.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boot a Linux 6.11.9 kernel from TuxBoot with a Yocto initramfs
using the OpenSBI firmware bundled with QEMU and the device tree
generated by QEMU.

Verify that all eight CPUs come online and that uname -a can
be executed from the serial console shell.

Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Chunyao Li <2799485837@qq.com>
---
 MAINTAINERS                                  |  1 +
 tests/functional/riscv64/meson.build         |  2 ++
 tests/functional/riscv64/test_spacemit_k1.py | 48 ++++++++++++++++++++++++++++
 3 files changed, 51 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index e89ed293a40b75c296425757f719998c3f5a7379..dad819fce42716bdd566b4ae8579a9144adc8ee8 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1922,6 +1922,7 @@ F: hw/riscv/spacemit-k1-machine.c
 F: hw/riscv/spacemit-k1.c
 F: include/hw/riscv/spacemit-k1-machine.h
 F: include/hw/riscv/spacemit-k1.h
+F: tests/functional/riscv64/test_spacemit_k1.py
 F: tests/qtest/spacemit-k1-test.c
 
 RX Machines
diff --git a/tests/functional/riscv64/meson.build b/tests/functional/riscv64/meson.build
index 211ea9acfc78201caca966cd096ed065251cd0e9..f62c225a637212402e5cf36d8890040aaac50a7a 100644
--- a/tests/functional/riscv64/meson.build
+++ b/tests/functional/riscv64/meson.build
@@ -4,6 +4,7 @@ test_riscv64_timeouts = {
   'boston' : 120,
   'k230' : 120,
   'server_ref' : 120,
+  'spacemit_k1' : 180,
   'tuxrun' : 120,
 }
 
@@ -18,6 +19,7 @@ tests_riscv64_system_thorough = [
   'k230',
   'server_ref',
   'sifive_u',
+  'spacemit_k1',
   'tt_atlantis',
   'tuxrun',
   'milkv_duo',
diff --git a/tests/functional/riscv64/test_spacemit_k1.py b/tests/functional/riscv64/test_spacemit_k1.py
new file mode 100644
index 0000000000000000000000000000000000000000..f747402dbe9170021ae7f5b8db638fb6121510f3
--- /dev/null
+++ b/tests/functional/riscv64/test_spacemit_k1.py
@@ -0,0 +1,48 @@
+#!/usr/bin/env python3
+#
+# Functional test for the SpacemiT K1 MusePi Pro machine
+#
+# SPDX-License-Identifier: GPL-2.0-or-later
+
+from qemu_test import Asset, QemuSystemTest
+from qemu_test import exec_command_and_wait_for_pattern
+from qemu_test import wait_for_console_pattern
+
+
+class SpacemitK1Test(QemuSystemTest):
+    """Boot a TuxBoot kernel with the default firmware and generated DTB."""
+
+    ASSET_KERNEL = Asset(
+        'https://storage.tuxboot.com/kernels/20241122/6.11.9/riscv64/Image',
+        '174f8bb87f08961e54fa3fcd954a8e31f4645f6d6af4dd43983d5e9841490fb0')
+
+    # Use the same RISC-V userspace as test_k230, bypassing its board init.
+    ASSET_INITRD = Asset(
+        ('https://raw.githubusercontent.com/zevorn/k230-boot-assets/'
+         'c3c32fb46e8307c5063f13e8f367c98bf9273cd1/'
+         'yocto/direct-boot/rootfs.cpio.gz'),
+        '4e1869a99a232ee60324f71f3a9e84a79b03ccabb5b73f8a727c5ff5be5c0914')
+
+    def test_linux_boot(self):
+        self.set_machine('musepi-pro')
+        self.vm.add_args('-kernel', self.ASSET_KERNEL.fetch(),
+                         '-initrd', self.ASSET_INITRD.fetch(),
+                         '-append', 'console=ttyS0,115200 rdinit=/bin/sh',
+                         '-no-reboot')
+        self.vm.set_console()
+        self.vm.launch()
+
+        panic = 'Kernel panic - not syncing'
+        for pattern in ('OpenSBI v',
+                        'Machine model: SpacemiT MusePi Pro',
+                        'SBI implementation ID=0x1',
+                        'smp: Brought up 1 node, 8 CPUs',
+                        '~ #'):
+            wait_for_console_pattern(self, pattern, panic)
+
+        exec_command_and_wait_for_pattern(self, 'uname -a',
+                                         'Linux (none) 6.11.9', panic)
+
+
+if __name__ == '__main__':
+    QemuSystemTest.main()


