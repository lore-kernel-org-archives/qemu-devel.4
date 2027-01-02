Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87D0606A31F
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 13:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=cP7szZpu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjzQ4-0005In-AY; Sat, 02 Jan 2027 08:45:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzQ0-0005Hz-Ah; Sat, 02 Jan 2027 08:45:12 -0500
Received: from out162-62-57-49.mail.qq.com ([162.62.57.49])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xjzPv-0001Lx-WE; Sat, 02 Jan 2027 08:45:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798897501; bh=n5WRl+POu228zgX+wf/hs3uaFt9KE5t4zigOXu8y278=;
 h=From:To:Cc:Subject:Date;
 b=cP7szZpuKfJDgA7TaiC28GwF3rlWyKH6XpmgI2TS7My9+R/zHI/JH7e3z6iwPr0Jl
 akbX28rRE99v1W3HlojgT/8PeweUFgqQxRwbUH+qjIcEDv/1EWpWcGRC33pNAas41u
 TsdBgADN4POMigKt7E6FEycJ1EHI6a90D9Sdvh+Y=
Received: from localhost.localdomain ([223.11.166.218])
 by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
 id B3225446; Sat, 02 Jan 2027 21:44:50 +0800
X-QQ-mid: xmsmtpt1798897490t4k1va3ik
Message-ID: <tencent_A26052869A3B30AF6B83441B33D377E60405@qq.com>
X-QQ-XMAILINFO: N5LB9JmDIoyRPBJ3LfcfQB9nQq0crZAM0Ql+I+spPa+4+ZowQS1183JvDvtHEt
 3Kh1bSDItI5Q714K6K80qIuj5z8jS+TR0gxU/HRheU5ZN+Q/SrQb+uR1UvoulxBoxSqC6k61siMr
 1epfyD5imWKjgBJ7asHREWqyetkk8olm4w83osVRFG5qsfAQPeZdlaNfQwQxQtf8W2RioRGJzMvH
 fDBj5rLHODbUYdN6QBWB81/hZdeQ4J8XrP6Wbh0JyVY6trTODbc5+FAhpwcasiyjRruuKRgw8jSf
 +tbspXgC/PxQoLc/7vGOzva5n6j4FspfY4Z7d+u62JCFL+XuCN/swgwM4cITuf//9O65OhdgtcAE
 G8bLA/SzHgwc14mGQUoogI4GjuKSFQajk/G8v90xJotO1IQNF7+Ow8S2FeDQGiPR9t47asQ6S4Gt
 lfo9/ydtzkCXMONGGQdqNEzx3oSeSQcyQSh3orBnmUxnGpp9fZatiYo8rTv+IRXOjvsPqUOgRHXe
 yvSc/uTq7NM9wsYpQp1cU6+/YnADU8qI85VFTEByYnChM6c8n0OY7epaojM6DWoB88cSl/CQ89xs
 9HvZg/A67UOJQIQNWA1gtzQt1Y8B45ptkQ1ER0GhqEFhiQOCnLuofqTXc+FB12BuJkNn/DcXr4kt
 eab7dwRXRNH0KDvz4H+1t1SocFzL4yqfUNH7KXaLp1bkKdQr4QFi/nxbG49xPPuRkOgmeLsyAA2Q
 ad25d77fg1BN/AeRAi9+E+AjVIvyx4GS1HfYOFGK91/AyePC/28Ixi+WHYmlw3b4z4i5XuUrdbJW
 AsbCM5oCJAsNXYaOeWnzP8IO459KKjyR6YjqiOoqE7pKrA4wysNFm8ZVSlcUuplKteXiS4GuPNFo
 b8fViOsb4c5e98VF/BIjDVmtFD1Henno+FjLwNMHP2AgFm4PscgbV0AO3ETmJZ+O8ffgfsEbgTZs
 ejyo+oktsvLLWdxpuQMYAGtqFPl3xVm5ssd/YtwkvBPBxZ2r7dGsAKRJY1pTyTkGV9wcleFhRvQW
 Vp/SJk/alAgOPFrC9N80+k78MbfbEnsJGEE4EbJnZDT/krc438ZXTwn8HshDwv9EDAC3nWBSqkg5
 aVZYKBM+XifBpnkN7iGuBSI6ASlNYU+S8P1n/7WKCfoyDphLjNaPywqCiwJ5jiUFenn6en1KAk2b
 +fnGUeGs8uTlaxbc94xvRIzj7w
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Chunyao Li <2799485837@qq.com>
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, palmer@dabbelt.com, alistair.francis@wdc.com,
 daniel.barboza@oss.qualcomm.com, chao.liu@processmission.com,
 asrinivasan@oss.tenstorrent.com,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Fabiano Rosas <farosas@suse.de>,
 Laurent Vivier <lvivier@redhat.com>
Subject: [PATCH v3 RESEND 0/5] hw/riscv: Add support for the SpacemiT MusePi
 Pro board
Date: Sat,  2 Jan 2027 21:44:47 +0800
X-OQ-MSGID: <20270102134447.243273-1-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Resending v3 because the archived copy of patch 5/5 lost its final
newline. I restored the Git footer. No code changes.

Thanks to Daniel for pointing out the build failure on master.
I rebased the series onto 38fd24469c8d and updated the UART call
to match the new riscv_create_fdt_uart() signature.

This series adds support for the MusePi Pro board based on the
SpacemiT K1 SoC. It models eight generic RV64 harts arranged in
two clusters of four, along with the memory layout, PLIC, ACLINT
and UART0.

The machine can now boot Linux using the OpenSBI firmware bundled
with QEMU, with all eight CPUs online.

The unmodified board DTB enables peripherals that are not yet
modelled, including the clock controller, causing Linux to fail
during boot. QEMU now generates a device tree for the emulated
hardware while retaining support for an external DTB.

Since the machine uses generic RV64 CPUs and does not yet model
X60-specific CSRs or power management registers, the generated
device tree omits the "spacemit,k1" compatible string to avoid
triggering OpenSBI's K1-specific initialization.

All harts enter firmware at reset, and generic OpenSBI uses IPIs
to start secondary harts.

Changes in v3:
- Rebase onto QEMU master and resolve conflicts in MAINTAINERS
  and tests/qtest/meson.build.
- Pass a base baud rate of 115200 to riscv_create_fdt_uart() and
  let it set clock-frequency to 1843200 Hz.

v2: https://patchew.org/QEMU/tencent._5F0DA6A1EFC009E4A403B5752056573F492C06@qq.com/

Changes in v2:
- Split the implementation into the K1 SoC, a common K1 machine
  class and the MusePi Pro board.
- Fix qom-test and test-hmp failures.
- Generate the device tree in QEMU.
- Describe interrupts according to the actual PLIC configuration.
- Support the OpenSBI firmware bundled with QEMU.
- Use a TuxBoot kernel and a Yocto initramfs for the Linux boot
  test.
- Update the qtests.
- Simplify the documentation and move it to the end of the series.

Testing:
- Built riscv64-softmmu with --enable-werror after each patch.
- Ran make check: 334 passed, 15 skipped, 1 timed out.
  io-qcow2-041 timed out after 300 seconds, including on a separate
  run. I also saw this timeout on unmodified QEMU at 096b0687e608.
- All six MusePi Pro qtests passed.
- Booted Linux 6.11.9 and 7.3.7 with OpenSBI v1.8.1 and v1.9
  using both 8 GiB and 16 GiB of RAM. All eight CPUs came online
  in each configuration, and uname -a was successfully executed
  over the serial console.
- Also booted Linux 6.11.9 with an external DTB dumped from QEMU
  and 8 GiB of RAM using both firmware versions.

I plan to continue adding support for K1 peripherals, starting
with SDHCI and eMMC.

Thanks,
Chunyao Li

Chunyao Li (5):
  hw/riscv: Add the SpacemiT K1 SoC
  hw/riscv: Add the SpacemiT MusePi Pro machine
  tests/qtest: Add tests for the SpacemiT K1 machine
  tests/functional: Test Linux boot on MusePi Pro
  docs/system/riscv: Document the SpacemiT MusePi Pro board

 MAINTAINERS                                  |  13 ++
 docs/system/riscv/spacemit-k1.rst            |  67 ++++++
 docs/system/target-riscv.rst                 |   1 +
 hw/riscv/Kconfig                             |  10 +
 hw/riscv/meson.build                         |   2 +
 hw/riscv/musepi.c                            |  49 ++++
 hw/riscv/spacemit-k1-machine.c               | 291 ++++++++++++++++++++++++
 hw/riscv/spacemit-k1.c                       | 121 ++++++++++
 include/hw/riscv/spacemit-k1-machine.h       |  24 ++
 include/hw/riscv/spacemit-k1.h               |  52 +++++
 tests/functional/riscv64/meson.build         |   2 +
 tests/functional/riscv64/test_spacemit_k1.py |  48 ++++
 tests/qtest/meson.build                      |   3 +
 tests/qtest/spacemit-k1-test.c               | 325 +++++++++++++++++++++++++++
 14 files changed, 1008 insertions(+)

base-commit: 38fd24469c8da0a5bbe12d2dc5e85c774fc49e07
-- 
2.34.1


