Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B56606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JPblqtqI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjzUN-0007KR-8B; Sat, 02 Jan 2027 08:49:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzU3-0007AR-1a; Sat, 02 Jan 2027 08:49:23 -0500
Received: from out162-62-57-252.mail.qq.com ([162.62.57.252])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzU0-0006Rl-OY; Sat, 02 Jan 2027 08:49:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798897756; bh=8U53p/nMlGHVx7pFgkJO93CDCCOz5mHB6a0iviK5e98=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=JPblqtqIHDZnvmX7FdeFRBxUwp+zODuJLzHLeUi7vR1C3djnEgRVjewfNX1x0SWc+
 V3b9OUt7KknnLc7Cj7WT5CdwZG52qzS69Trs6ZGPGHsVOGg3fXkgSwS8dh7dET8m5g
 bZP0egzAkmGtuS8ZP9N4YSyf7CidSCAMwr4KSCvw=
Received: from localhost.localdomain ([223.11.166.218])
 by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
 id C3529034; Sat, 02 Jan 2027 21:48:53 +0800
X-QQ-mid: xmsmtpt1798897753ta7m2aqf6
Message-ID: <tencent_BC61AEFB429E584C3650B30662760991F40A@qq.com>
X-QQ-XMAILINFO: NKnqK68VnJM3uydA1NVlCa0wT6K1wYHmBcspacUOVeiqBu+/q/+N+O9Q2UOdPn
 0Gz+/w4GNqH6DTY/UO+dmfYbnwnfNxKDCET2PKodW0xu/4yxfM7bCM06kUTd99RT7CJvOL69gMT9
 ljlJdbRU4rX5l/fpEpe1eKnikna9w6x1SHRxQ3804T8rwZulnvIK7epSQ8+OKxQzaueMEEgFuN9Z
 nva7lao52kL4HGRWiIsaONdaZM/1dAKU5qukEuqS9BBZOrf0B3yjWWzQx0haJ71xDtcJyAehiCD2
 u/UTGwEL/RmWjuDc8/Mx+fZRLm1P7Crj6OAGmBsXriqnO9FQbSZbkMAO5fcxBFtT7vvsjx31v6X2
 3mFbDQs3Ob4T7F8DpEuxK8HM91iZNDjYsqi9r6KDVoPbChO3YC7uDV/OkpHOynrgZepst3O+wIke
 q6Uwr0Aouuaqcm80PTEkWStugO7fbHQbArVTZewOx0AV0cYgc+/Mh8A23qTtSgX8VnY9GhGXdi15
 vjc+sGXn57OAxkhORRaNY6OEsKVWSUwHlmJ+YftkVvtzyhlZLbuUGdvuWJLExs58a8ICqNgB+s9T
 /oe1Uf6+wIGM2x7+T6jDeXmhxUIxVEE5yCnp0cLNBjqQpKydOaXV2/mXh7S50QLiY5Jc/bzbVdzF
 /QczfQw/uXlimahXVu4++CQub7Gki4jOvdop07YzghNH7X11p9ElRn2UTg+z2ASvDLFiXOzh4Dyp
 Mouk4Db1Gv9qOk/uksn3i9QOHt+ahsme3o+f8aq5VrPoOgIDJrKKKDRKxEvWiVebm6qeEr0eAw8T
 9MDKO+PO2ARsn9VtaISoHPEvHUyeuNe8h0IbcwARIi1Kzug4QTx9v6TmsUXPcIARl8yKO4UaguNN
 NalX8WnJsgG9Oar5AbfeKH8aSzpx4OnyWxZC2NBlFYUUFst1yXllVJIb6UhQDyP0WQ5jOvm8nNoD
 BA8BYUOPrbN7naAI+9rGXUgCi2FI4S56Cb5SuxSmmBPI9Vs5/NNGZNZUyFAg0Ksxg3lXGOR61M1T
 Y4umiRfsCtHTwtNYvmjIsMD9MBAA0bMtarA+6Z4CymLiSZgU0IFl+iZJKVF4mz1Lzd5Ei7kCPBy+
 dufApXP9B8XR9fb8LEGM6xs7tBADWlH5RuySxXQ2LXTn2oBxfImWSBQ7+kIdw4K2aRk40lbVn2Ms
 d3b9y3pcxnmRJhVmzljp1V1Z9x9C0oe3XrOxA=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 daniel.barboza@oss.qualcomm.com, chao.liu@processmission.com,
 asrinivasan@oss.tenstorrent.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>
Subject: [PATCH v3 RESEND 5/5] docs/system/riscv: Document the SpacemiT MusePi
 Pro board
Date: Sat,  2 Jan 2027 21:48:48 +0800
X-OQ-MSGID: <20270102134848.243555-5-2799485837@qq.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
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
 docs/system/riscv/spacemit-k1.rst | 67 +++++++++++++++++++++++++++++++
 docs/system/target-riscv.rst      |  1 +
 3 files changed, 69 insertions(+)
 create mode 100644 docs/system/riscv/spacemit-k1.rst

diff --git a/MAINTAINERS b/MAINTAINERS
index a06a8b44454fe23ec8f8760e87245e05f9d60e22..4c3590fedc79199115c4e85061929a9cd0c5b914 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -1939,6 +1939,7 @@ SpacemiT K1 machines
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
-- 
2.34.1


