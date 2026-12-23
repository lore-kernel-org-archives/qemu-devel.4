Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97EB606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xJe34PGE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJZj-0005wi-S7; Wed, 23 Dec 2026 05:28:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xgJZi-0005wR-Mi; Wed, 23 Dec 2026 05:28:02 -0500
Received: from out203-205-221-236.mail.qq.com ([203.205.221.236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <2799485837@qq.com>)
 id 1xgJZd-0002tV-Fi; Wed, 23 Dec 2026 05:28:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
 t=1798021668; bh=F68wKWcueuMe+CfwZqqHPq8Xq9Nl4uuv3TrR7kF1aLU=;
 h=From:To:Cc:Subject:Date;
 b=xJe34PGEoE/FaacAQ9FBCXxPNp0NIKIeH7KzWFPjs4xV0OpHxYv6XxVWTFOWORK+t
 +YwF7sqcmoN6/nd8lfXaHI81oGOY0KnpLBVEujweeuFSAKUb+mhIqN5qFg/rvWnv7J
 YVOP+AqTdYWQnVzxj1WKvJ58/WU8FvLUzgmfeqig=
Received: from localhost.localdomain ([240e:325:6ab:c700:d366:3965:ebb0:83c1])
 by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
 id 6E40E41E; Wed, 23 Dec 2026 18:27:36 +0800
X-QQ-mid: xmsmtpt1798021656tly7epeae
Message-ID: <tencent_0DA6A1EFC009E4A403B5752056573F492C06@qq.com>
X-QQ-XMAILINFO: M1rD3f8svNzn1wpCF4WcH486MQCcP+H6Y215QUD2R9j1IDHf4feve2y0pULtry
 4Nr5ZoqI2HyCFgccOqbxaaMWDgoWgI7Al8LsSvSxKDPWYuNya95BWeZ9WtvLaGp5OezCTFhYzs/N
 Z4iH1Sq/2ojqQ/+r0GVv5epx63/hgkU0gLTHM5u9iRMjQNh57WN9hgTIQ3dxHcmNDfqTLMaOAmrN
 MSzBGUcWxtdb/XsEM3bgcuuVmMGXlQIvM8ncqe49x8GjLVKg7S8G0zyf2p4XNt+IJUx8N0oYYVMv
 /y9NbI5d6R77bPfiSDulcJxOh55ycOYv2ISkQa4Hzo5DfDn3hrtMlQwQJ1m8Y4/wCrEi+ee7Qkip
 xbxd+Mir9L/f2OoNBnq99DxnOKdkuj105Ss3WC+L2XoplPDPHGOsQVhMjCltgAWnO3cvtBs7x9uy
 fVb758uw4bLWs93/RIdoeZVbDZtYTb2NzfTL955FMjd4XsEmpnxx2jpPlsGFkJQAxiOQAjiI8ZVq
 MIGX1AWcfhiVm+stBvgDNT3Getb4hWauL1FL/T4v8WqErDjE9QWjZ8E19pTIe2Mh62j4eECaDPFa
 UA9LHKsY4d54LoL0b/YDWuDw4Vu0o26mugCaVYXoSuMWpsonMXNZczCeimashuc2y90Kay7zS1Ah
 /NOj7DAXOKMyun1HKScOaEWpAylGH+Hqvu/jzLC9Ve56f4yybF436CW8mgjtwh2RJ4Emqi0a5POe
 VYOaRY6kqSoM3i4iMPQNMvRny30ogdcgA1R88CCOntl62q1JDNWmf6wyu6AVVko3ZjNYZ17LaH4W
 s9b5bU53O/eXlPtc1/DRPgFMx9LSJba1zTNIRu53OVzus7/1kYNObJp9qiomob1d2iamHT6rnWEO
 pIlLlI4KcTqt1w7Zqte2Qp3wzCnMZX/XVlXglwgmmxvRaBVoHzvLFDQLuTrHc7dU9CZWJBIn5w8C
 +FgekSZTrpwn1vQNLFIOo/SS5EbqyZGjNXDJb6j8rq8btnIkDCW19svRPJfxJcDEeh/0F6IqKiQA
 6Qsr61p1zz3mc691g+FY9edffsWniQvSlhfea5diQibM7/vwBP01KKr6v0mzexXAXVquUrv8Nxm8
 elvwW7GrUU0Q/rN/pLUgHCD7exSw==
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
Subject: [PATCH v2 0/5] hw/riscv: Add support for the SpacemiT MusePi Pro board
Date: Wed, 23 Dec 2026 18:27:29 +0800
X-OQ-MSGID: <20261223102729.3533804-1-2799485837@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=203.205.221.236; envelope-from=2799485837@qq.com;
 helo=out203-205-221-236.mail.qq.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HELO_STATIC_HOST=-0.001,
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Thanks to Daniel, Anirudh and Chao Liu for reviewing v1 and
providing valuable feedback. This second version of the series
updates the MusePi Pro implementation based on your suggestions.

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
- Ran make check: 330 passed, 0 failed, 16 skipped.
- All six MusePi Pro qtests passed.
- Booted Linux 6.11.9 and 7.3.7 with OpenSBI v1.8.1 and v1.9
  using both 8 GiB and 16 GiB of RAM. All eight CPUs came online
  in each configuration, and uname -a was successfully executed
  over the serial console.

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
 hw/riscv/spacemit-k1-machine.c               | 292 ++++++++++++++++++++++++
 hw/riscv/spacemit-k1.c                       | 121 ++++++++++
 include/hw/riscv/spacemit-k1-machine.h       |  24 ++
 include/hw/riscv/spacemit-k1.h               |  52 +++++
 tests/functional/riscv64/meson.build         |   2 +
 tests/functional/riscv64/test_spacemit_k1.py |  48 ++++
 tests/qtest/meson.build                      |   3 +
 tests/qtest/spacemit-k1-test.c               | 325 +++++++++++++++++++++++++++
 14 files changed, 1009 insertions(+)

base-commit: 6138b8cfc6ac981daf750add0df09f933259186b


