Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42636606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=vGqab26H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjzUE-0007CX-9t; Sat, 02 Jan 2027 08:49:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzU1-0007A9-S7; Sat, 02 Jan 2027 08:49:22 -0500
Received: from out162-62-58-211.mail.qq.com ([162.62.58.211])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzTy-00061L-VT; Sat, 02 Jan 2027 08:49:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798897753; bh=9PxJ/qjzlSLBxB3qsNk0Bx+OYgtlINGgtUXPHpP9xLI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=vGqab26HOMMdNHip9MToZAALABf3GIL7oo6rTc2hQ0FQwIzeP/QmVGQRHVA1HNrw8
 mNN5ShagmVm/GckutCy2UhmxcfWTUqvUPEza1dxKjQpvH7Zzh2pNPnxkSG0XhCBhI6
 iNR85ANFFuO4St1fg7iVHy6Aaxxo0rtUmzAOSYZI=
Received: from localhost.localdomain ([223.11.166.218])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id C3529034; Sat, 02 Jan 2027 21:48:53 +0800
X-QQ-mid: xmsmtpt1798897751tb5p58a0m
Message-ID: <tencent_5681F55DA924509807BEE6272A9363D40908@qq.com>
X-QQ-XMAILINFO: MhuDRcyZD1zbV7HKsr5GGNboDvEcWwfjdt2/xYYHMofF7qDd2fWy02GToVq8FM
 E8H5+pYDdsYq7xsoxAW2PLvWD6nkR8Rf/Om+Xy1jQ1gqQbZ87P8q17tX/HuvOwq4u2KGWGu8c3c6
 yCkB1vb/CwSdrDHJc7UALZcJV5WHHERGDxCOrBKBf1Ex/OId4cBpVezjwa2JG0LcgPcinPR6cTfD
 voonD/HwB5KkPDxhbpcrChDSq2UqxJRmIZobdmw76iQ+8jBt3fgBJzOak/I1corgn0gFC8Thujfc
 Ao3cnEgoeTiHH6FbVTB5hHt6Opw43fn0TzHnq+5rzOGuDxaXfmXbni719VH3oja2GnSKiWLrTORw
 XFcWAMs07pcuX1WPq974jcaTpiQij6zYsEemASmBKRb7dgeCEFp3aMAOTuBw++THQLTOScPb12zD
 Dg+ftYyBPjd+kCNZ4RkgaWusYiQXn6l6e9lErRH3QLNS4eTQ2ZMi1mnD70XSEdQYyQQCYjKfVOT2
 T9fcLkN/eS+pr3onGhB4aZwtayZxzL021bE4InuYl4g45fyCEqeljdHwYRCTo8ll0/rkX37CVMiZ
 YuduT2+iGWVM+qv8eorhwXbKNw84sKXPQIq7QjrYbY9oNOHisZNhtJTRHr18Eh1O7/XjZQoUGgKy
 bMKv3lv3t4QQeczcZFdYh5UuQDr5vCaZoIWoglTEVf/g3JPprG8wzYhd6GJ1K6q5PSCN9WhlGpfS
 aAkNDoaJ/AxBGvQP6m/lymhZb7qW94L5pU1OCqa6WeFtR04EBYlShc4i1qYUoRyHduBI7E1ccVc+
 hquv9/rgqLSJW9qfipNzZaVxLd/Tcgydp2So73oAZVqxlpco6YzlS732ID+P54dUvkNMHnUaWeX1
 zImlGyshRQDjZhrzV7q3qjS9vSKjuZ2eIjzgMxdVYdEuOL9wxo7SFXyvdnbnUglVomGyIHA/jbA9
 7sXzrsyNUBhEbGxGynIV5lyChdL/Xt0GF0VENhW5Mm8Q36nkj1WEjEKtx9Ga+UM2CTcYh5Biz6VY
 c8CViTH5hJH7+he1QbssxlOug5SSK6LeE10SY1FjUCeET2+5fgGHfOCt0iRm7/DWwLKpHdHQX0st
 iShW1PYneVJkSDLCOouaV6v+ivt7t9WJKOP+QNEEKK+SWoT8SZwi1hFkKjPHjIub10tZnR9uRE41
 B78JRiRrSlVWW1vxdWPK4livOd
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 daniel.barboza@oss.qualcomm.com, chao.liu@processmission.com,
 asrinivasan@oss.tenstorrent.com, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PATCH v3 RESEND 4/5] tests/functional: Test Linux boot on MusePi Pro
Date: Sat,  2 Jan 2027 21:48:47 +0800
X-OQ-MSGID: <20270102134848.243555-4-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_A26052869A3B30AF6B83441B33D377E60405@qq.com>
References: <tencent_A26052869A3B30AF6B83441B33D377E60405@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.58.211; envelope-from=2799485837@qq.com;
 helo=out162-62-58-211.mail.qq.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
 tests/functional/riscv64/meson.build         |  2 +
 tests/functional/riscv64/test_spacemit_k1.py | 48 ++++++++++++++++++++
 3 files changed, 51 insertions(+)
 create mode 100644 tests/functional/riscv64/test_spacemit_k1.py

diff --git a/MAINTAINERS b/MAINTAINERS
index 10c9b22d9d74ba3e58e8a3637fa1daf72dc4e99c..a06a8b44454fe23ec8f8760e87245e05f9d60e22 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1944,6 +1944,7 @@ F: hw/riscv/spacemit-k1-machine.c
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
-- 
2.34.1


