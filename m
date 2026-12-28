Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C69606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 08:11:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi5o1-0006Ic-R4; Mon, 28 Dec 2026 03:10:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xi5my-00069U-6z
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 03:09:04 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xi5mu-0003Z4-9C
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 03:09:03 -0500
Received: from loongson.cn (unknown [10.40.46.54])
 by gateway (Coremail) with SMTP id _____8BxuLUVGTJrw+QsAA--.26877S3;
 Mon, 28 Dec 2026 16:08:54 +0800 (CST)
Received: from fedora.loongson.cn (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJCxe84SGTJrbTZDAA--.61970S2;
 Mon, 28 Dec 2026 16:08:50 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: qemu-devel@nongnu.org
Subject: [PULL 00/24] pull-loongarch-20261228 queue
Date: Mon, 28 Dec 2026 16:10:08 +0800
Message-ID: <20261228081032.2627954-1-maobibo@loongson.cn>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJCxe84SGTJrbTZDAA--.61970S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxAFWxJrW8tF48Xw13JFyDXFc_yoW5Zw47pr
 W3Cr13tF48tFZrArn3Xa45Xrn8Xrs7Gr42v3WxtryxCF45Ary5Zr18t3s2gFyUJa48Gry0
 qr18Cw1UZF47X3XCm3ZEXasCq-sJn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
 xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
 1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv
 67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
 Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
 6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1j6r15MIIYrxkI7VAKI48JMIIF0x
 vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
 42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
 kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUzsqWUUUUU
Received-SPF: pass client-ip=114.242.206.163; envelope-from=maobibo@loongson.cn;
 helo=mail.loongson.cn
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 90f510207ed9b3dbef2ac81bd89fcbe0e8b07093:

  Merge tag 'target-misc-20261224' of https://github.com/philmd/qemu into staging (2026-12-26 08:58:35 +1100)

are available in the Git repository at:

  https://github.com/bibo-mao/qemu.git tags/pull-loongarch-20261228

for you to fetch changes up to 1185d225fb7c31516409be7785611421d04b42df:

  target/loongarch: Report the 3A6000 identity for LA664 (2026-12-28 16:06:34 +0800)

----------------------------------------------------------------
pull-loongarch-20261228 queue

----------------------------------------------------------------
Bibo Mao (23):
      target/loongarch: Remove csrrd_cpuid() helper
      target/loongarch: Remove debug exception support
      target/loongarch: Remove some unused CSR registers
      target/loongarch: Move field definition of some CSR register to cpu-csr.h
      target/loongarch: Move CSR_TLBRERA FIELD definition next to LOONGARCH_CSR_TLBRERA
      target/loongarch: Fix BADV for BCE exception
      target/loongarch: Fix CSR.MISC being incorrectly marked read-only
      target/loongarch: Set register CSR_MSGIS as read-only
      target/loongarch: Do not raise exception on read-only CSR write
      target/loongarch: Add CSRFL_WIDTH64 flag for some CSR registers
      target/loongarch: Return sign-extended value when reading 32-bit CSR registers
      target/loongarch: Add write mask to CSRInfo
      target/loongarch: Add reserved fields to CSR_MISC
      target/loongarch: Fix CSR_ECFG field definitions
      target/loongarch: Add fine-grained write masks for CSRs
      target/loongarch: Add generic csrwr helper
      target/loongarch: Call generic csrwr helper for part read-only bits
      target/loongarch: Define some csrwr helper functions static
      bios-tables-test-allowed-diff.h: Allow LoongArch DSDT.*
      hw/loongarch/virt-acpi-build: Enable PCIE native hotplug if ACPI PCI Hotplug is disabled
      target/loongarch: Move PCI device definition to system bus scope
      tests/data/acpi/loongarch64: Update expected DSDT.*
      target/loongarch: Add ACPI PCI hotplug support

Xinyu Li (1):
      target/loongarch: Report the 3A6000 identity for LA664

 hw/loongarch/Kconfig                               |   2 +
 hw/loongarch/virt-acpi-build.c                     |  34 ++++-
 hw/loongarch/virt.c                                |   9 ++
 include/hw/loongarch/virt.h                        |   1 +
 target/loongarch/cpu-csr.h                         | 108 ++++++++++----
 target/loongarch/cpu.c                             |  21 ++-
 target/loongarch/cpu.h                             |  20 +--
 target/loongarch/csr.c                             | 165 ++++++++++++---------
 target/loongarch/csr.h                             |   9 ++
 target/loongarch/disas.c                           |   4 -
 target/loongarch/tcg/csr_helper.c                  |  67 ++++++---
 target/loongarch/tcg/helper.h                      |   9 +-
 .../tcg/insn_trans/trans_privileged.c.inc          | 139 +++++++++++++----
 target/loongarch/tcg/op_helper.c                   |   3 +-
 target/loongarch/tcg/tcg_cpu.c                     |  25 +---
 target/loongarch/tcg/tlb_helper.c                  |   4 +-
 tests/data/acpi/loongarch64/virt/DSDT              | Bin 4351 -> 4358 bytes
 tests/data/acpi/loongarch64/virt/DSDT.memhp        | Bin 5572 -> 5579 bytes
 tests/data/acpi/loongarch64/virt/DSDT.numamem      | Bin 4357 -> 4364 bytes
 tests/data/acpi/loongarch64/virt/DSDT.topology     | Bin 4653 -> 4660 bytes
 20 files changed, 416 insertions(+), 204 deletions(-)


