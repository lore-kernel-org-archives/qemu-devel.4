Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5B6606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=k7IIYcm6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJdq-0001Ak-HP; Wed, 23 Dec 2026 05:32:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xgJdn-0000x8-Ef; Wed, 23 Dec 2026 05:32:15 -0500
Received: from out203-205-221-221.mail.qq.com ([203.205.221.221])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xgJdk-0002I4-HR; Wed, 23 Dec 2026 05:32:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798021927; bh=ZKsYt1ApSlyCSALZj3tYejj9EwZynjhnSW/Fu7s+oLk=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=k7IIYcm6o6TVQ12scjfjB/OyU0wBMolBSM0fhJaGl/CgdOxUBJLvLU4cvQ+bOqTVT
 ooR8IRLTis/yxIlXlVBfgikfH02ZSZQoghJLI3LaWCxj6UPl1u5qr98MQwOCia/D0P
 9RsEyW9KW+7f69c0T4tceJ80HcSIYUzl6a89ghDo=
Received: from localhost.localdomain ([240e:325:6ab:c700:d366:3965:ebb0:83c1])
 by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
 id 7EF3F40F; Wed, 23 Dec 2026 18:31:47 +0800
X-QQ-mid: xmsmtpt1798021925tv0cbbrdz
Message-ID: <tencent_884A173EC93A2694AFCE09C2243EB545E006@qq.com>
X-QQ-XMAILINFO: MaaIYtAFx2QD0IADlN36ohFr3GTiWRXvKCz5Bg2rx3u+T3wDvCJ+9btYankzpU
 GcBpRkH0fhqdsatph6vZbFEKrAL0amgUhsoLdUC+45HXN46vAHfuwCAEvqh/KdMiRMHZBV6ulDAj
 1UBb9UPmTF2hEpyD5LdOlJMM405SrdngOqKshgMitVXSmzwIoBMMT+qHojbu2aXEHPKeBPN0eQ3V
 s4MuebzY5AWQ16ogsKttJWXeCUGqMrE6s2FkLyRYctJQUCHSJiicxRxJq3wd+aTWG5IOU2f9dzk2
 pc/bAN33K7v+8HgbQ1j2KIVbBS79SuVHhaYwWRjDL9eZns6J+r9BpHhEiXzZPeP1gDwFHQE19WND
 KOUXOWGRpclB0OHHstmX3VJorUn4tJvAkhJSyHwOPMk5xIe7q9nKutVrHMuHC6NzGD011Irft+x2
 00v1bzoQ/FRcWMI5KRTVP8fDZEUNZNCVE3kTXyKivexbQKb6YTrrAGVEqmbcb/X9SGmNPfF7E4hU
 MzTMFXwXtuz3hD0hY+AD1swsjPqKC6Or08VP5A1KquRZKSveCc42jak+HSo7dUBYB6tKiFrxMOuE
 UkI3UD6UnsYfSLt9FBVPVMaKKIWMeshSfVQv1aV/bt1nDyVPujdHlCD1eTr8xeiX5/VZ5QIWMh11
 ez1nZQKOer2EkZb3kXqAML/ARLBy4zWqQYsIRsLxnJlXZN0rjXSNtPQzYG8v32pnXdkf8cqyhan2
 dAtNMHAhIsn3vZXSS4iJtt6NoVkEx6lYVvAlLG0zhfnhusOvEt7mNL2jMijY/uU4gD3gnTmsPoI1
 K51sYvAj7wSqnwm5tdb2zVf9x5Sk/M4rMUtSCVwUq8XmFP9I2MVe8vwKDnvxhLJbUEs4gLUhk25q
 cDpU0xHftxzu7oZrTTZqQssv7oBwgZ8uq8SB5SccQS4KD9/utsyv5trcfjIm1MYFbnE19oMvPHO/
 CxJGq18/hsi0PeGuhmekBdUReq0yyY/VieJ3gvO1rjs28NMQMLbZH0EU69osudzkTfE1Sqq+Cc4M
 r9SOrQURbX6EL1Fy4dlJXXqtl4eIc78gLABf9JHcJGFw0MZbDLz5f38pwQE1NWpHNNTrWxZB7B+i
 gbQJ2h
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 daniel.barboza@oss.qualcomm.com, chao.liu@processmission.com,
 asrinivasan@oss.tenstorrent.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PATCH v2 5/5] docs/system/riscv: Document the SpacemiT MusePi Pro
 board
Date: Wed, 23 Dec 2026 18:31:41 +0800
X-OQ-MSGID: <20261223103141.3534259-5-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_0DA6A1EFC009E4A403B5752056573F492C06@qq.com>
References: <tencent_0DA6A1EFC009E4A403B5752056573F492C06@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.221; envelope-from=2799485837@qq.com;
 helo=out203-205-221-221.mail.qq.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the supported hardware, memory layout and limitations
of the MusePi Pro machine.

Explain how to boot Linux using the bundled OpenSBI firmware
and the device tree generated by QEMU. Document the differences
in hart startup between the emulated machine and real K1 hardware.

Co-developed-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Yapeng Wang <snowmantin@foxmail.com>
Signed-off-by: Chunyao Li <2799485837@qq.com>
---
 MAINTAINERS                       |  1 +
 docs/system/riscv/spacemit-k1.rst | 67 +++++++++++++++++++++++++++++++++++++++
 docs/system/target-riscv.rst      |  1 +
 3 files changed, 69 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index dad819fce42716bdd566b4ae8579a9144adc8ee8..49d30d5ae772a7bbd5e854181ba79cf1bc5ddce3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1917,6 +1917,7 @@ SpacemiT K1 machines
 M: Chunyao Li <2799485837@qq.com>
 L: qemu-riscv@nongnu.org
 S: Maintained
+F: docs/system/riscv/spacemit-k1.rst
 F: hw/riscv/musepi.c
 F: hw/riscv/spacemit-k1-machine.c
 F: hw/riscv/spacemit-k1.c
diff --git a/docs/system/riscv/spacemit-k1.rst b/docs/system/riscv/spacemit-k1.rst
new file mode 100644
index 0000000000000000000000000000000000000000..99fe9f2e89dab3116ea38768b50a2d7adbbc4f06
--- /dev/null
+++ b/docs/system/riscv/spacemit-k1.rst
@@ -0,0 +1,67 @@
+.. SPDX-License-Identifier: GPL-2.0-or-later
+
+SpacemiT MusePi Pro board (``musepi-pro``)
+==========================================
+
+The ``musepi-pro`` machine models the Linux-visible subset of the SpacemiT K1
+SoC used on the MusePi Pro board.  It provides eight generic RV64 harts in two
+clusters of four.  It does not model the X60-specific ISA extensions or the
+board's complete peripheral set.
+
+Supported devices
+-----------------
+
+The current model provides:
+
+* Eight generic RV64 harts in a fixed 1-socket, 2-cluster, 4-core topology;
+* 8 GiB of RAM by default, or 16 GiB with ``-m 16G``; the first 2 GiB starts
+  at ``0x0`` and the remaining RAM starts at ``0x100000000``;
+* 256 KiB of on-chip SRAM at ``0xc0800000`` for the reset vector;
+* A SiFive-compatible PLIC at ``0xe0000000`` with 159 interrupt sources;
+* An ACLINT software interrupt and machine timer block at ``0xe4000000`` with
+  a 24 MHz timebase; and
+* The 32-bit-access 8250-compatible UART0 at ``0xd4017000`` on interrupt 42.
+
+Omit ``-smp`` to use the fixed topology, or specify it explicitly with
+``-smp 8,sockets=1,clusters=2,cores=4,threads=1``.  With ``-smp 8``
+alone, QEMU infers a single cluster and the machine rejects the layout.
+
+Booting Linux
+-------------
+
+QEMU generates a device tree for the emulated hardware and uses its
+bundled generic OpenSBI firmware by default.  For example, boot a
+RISC-V Linux kernel and an initramfs containing a shell with:
+
+.. code-block:: bash
+
+   $ qemu-system-riscv64 \
+       -machine musepi-pro \
+       -kernel Image \
+       -initrd rootfs.cpio.gz \
+       -append "console=ttyS0,115200 rdinit=/bin/sh" \
+       -nographic
+
+See ``tests/functional/riscv64/test_spacemit_k1.py`` for a TuxBoot
+kernel and a Yocto initramfs that work with this command.
+
+Firmware and device tree
+------------------------
+
+All harts enter firmware at reset.  Generic OpenSBI uses IPIs to start
+secondary harts.  This does not exercise the K1 hart state management
+driver, which uses hardware power management registers.
+
+The generated tree identifies the board as ``spacemit,musepi-pro``.
+It omits the ``spacemit,k1`` fallback because that selects OpenSBI
+platform code that accesses X60-specific CSRs.  To try another generic
+OpenSBI build, pass ``-bios fw_dynamic.bin`` together with ``-kernel``.
+
+An external ``-dtb`` overrides the generated tree.  It must match the
+emulated CPUs, RAM size and devices.  The physical board's Linux DTB
+enables unmodelled devices including the clock controller, which can
+cause a guest access fault.  Use the generated tree as a starting point:
+
+.. code-block:: bash
+
+   $ qemu-system-riscv64 -machine musepi-pro,dumpdtb=musepi-pro.dtb
diff --git a/docs/system/target-riscv.rst b/docs/system/target-riscv.rst
index cc0ef4b64f42dec98d1650dbc1b77bb30901fb10..4bd4e661cfbd1f91b09fd508327d2e69bbff52cc 100644
--- a/docs/system/target-riscv.rst
+++ b/docs/system/target-riscv.rst
@@ -74,6 +74,7 @@ undocumented; you can get a complete list by running
    riscv/riscv-server-ref
    riscv/shakti-c
    riscv/sifive_u
+   riscv/spacemit-k1
    riscv/tt_atlantis
    riscv/virt
    riscv/xiangshan-kunminghu


