Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F015D606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:34:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=GASeApys
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjzEg-0001jm-8Z; Sat, 02 Jan 2027 08:33:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzEV-0001hc-HG; Sat, 02 Jan 2027 08:33:23 -0500
Received: from out162-62-57-49.mail.qq.com ([162.62.57.49])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzER-0000uJ-D3; Sat, 02 Jan 2027 08:33:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798896790; bh=we7fmjs17CrQ9a2IsU1/0EVMJKGbvsEt1ObswjPnAXU=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=GASeApysy0Futd0cMAdao8f/JmoRZzo4690RuvD2BAwP6XWx9l/ulSdgICu67H9AB
 DtRKzuNo5QPmwsdxNof3ggVCOZj6ZP/7uXN8/DiG/Uxq9iOXwbG0gafvnPs0dT1g+B
 j963B1on6EgxtTpnv2bZH1pw6UQP7wu+HyNTAzMg=
Received: from localhost.localdomain ([240e:325:6ab:c700:87d2:fe15:7dfa:1547])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 835A140D; Sat, 02 Jan 2027 21:32:53 +0800
X-QQ-mid: xmsmtpt1798896788tqok1hbqs
Message-ID: <tencent_CD93CDB7E32464D28CBA2970B2CB94C40C05@qq.com>
X-QQ-XMAILINFO: OATpkVjS499uL2TWbxEEsFkkxu7hqoTM0JdfOnOlV2uzTPZhX5QT7ODPa6gllJ
 P5BnAZoVnJAQeQYkcjrxGIQgQut5Ha9XqwA4e9PD7DgHY4Srn+ksz/vOt1hoRU3Ovf6ZPQldoZcO
 tdaVYxZWHcred77TCBeAumwaVeCMLpNQz9nysb6FQVOHxjDEpluZ0Lv4Ysgz5Nbl2PmNo1raMVoR
 oF/DLfm+cGOraG4UY2c1tGPf27V49pHLiW0TMIv5wpJ0xDdslMi5/bDYt65svYkl+hmGZZUmAs9s
 0mRfD+lWHFRPnU44pXYZ9un7AqDqb6If1KIYXJLeJjhtwxC4H66eMfFG8+CkI5NT4QiTNWqOhbTY
 i26N5/6pXDReHR/8CujrQE5iVq+LzsuC5lDDFsp7aQ9iTFwm6xBpfGRcbYvB6vfRtS0LcQFOCtj+
 aVv3LlXmvfLaWrSC6MSUc3U/dE6/EIiqOslRm2AHd3zsxTNeuRx4KE9eGBDD2hBV9W1NPWsRrD9+
 iMTxKgriTsCGDHV3wd+GWQMorDlCzUkUpNU1EOQ3OOJBqRWhlo8S6B9azxg9XtXaL0dP+yaHJkvI
 e1CoKkZwjS4wLmKcqXpC6lEEtxwDMvTwfSvIgkagEqO+R8GT0Q+DnlI2+qxwIYcsoPfxVYDJbTd9
 JeEpy4dq/2kU0xzdF+Sfau2e8dkW4DE7diAFAwFuEpPv0KhfQzJceUukprQALrkBX51+uOj4cwY0
 O/J7MGZriaP8Th1aDBikOWWIksbnWdPVRMl5ld2m2RQGghm/Kw3l8+5FJNkhHPUAa8Hb7aryOD4y
 XyrQSg83n3B82e1ZTzKj7cdRPKvgLdem9nCTx3NTcYTAWArDfLs5d1POKQaAZA0FDWhsYEmNpRMn
 jl+Btb2vRFstaRHM6PXhP4AR5KSDz3zpdMw6UvcqFpmSPRYVDIDlOATcNfTEnceHnLeBI9BMzFgE
 bbEUbyTMc7h6HTzc2xS6yn9Srtgz6FZGL5eHxD4djcFpx2AZXmQO7t2xFu+5n5OdCFrIdUZlOiFH
 XXIwrhnqiwMOwu7ZMx1flZZ4RvvoLTKisM0VkCyAF75Iaop+/PTz5REz3hyWKm4swGY+viFDq4YQ
 OCB0rYVkO8kNk5TtjljNshrrNxVXt/NSUs/0moFAORdIdaY2l74mOcUu4hCDJhJzux8OdC
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 daniel.barboza@oss.qualcomm.com, chao.liu@processmission.com,
 asrinivasan@oss.tenstorrent.com, Weiwei Li <liwei1518@gmail.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PATCH v3 4/5] tests/functional: Test Linux boot on MusePi Pro
Date: Sat,  2 Jan 2027 21:32:48 +0800
X-OQ-MSGID: <20270102133249.241311-4-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_EA604902303F7CBD4F8A26C3A8E90215BA09@qq.com>
References: <tencent_EA604902303F7CBD4F8A26C3A8E90215BA09@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=162.62.57.49; envelope-from=2799485837@qq.com;
 helo=out162-62-57-49.mail.qq.com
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


