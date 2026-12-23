Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE087606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 19:39:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgSAe-0007Aa-BI; Wed, 23 Dec 2026 14:38:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mps@arvanta.net>)
 id 1xgSAG-00079l-00; Wed, 23 Dec 2026 14:38:23 -0500
Received: from 93-87-244-166.static.isp.telekom.rs ([93.87.244.166]
 helo=fx.arvanta.net) by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mps@arvanta.net>)
 id 1xgSAD-0000nc-0e; Wed, 23 Dec 2026 14:38:18 -0500
Received: from air (m1pro.arvanta.net [10.5.1.11])
 by fx.arvanta.net (Postfix) with ESMTP id 98E5442F;
 Wed, 23 Dec 2026 20:38:11 +0100 (CET)
Date: Wed, 23 Dec 2026 20:38:11 +0100
From: Milan =?utf-8?Q?P=2E_Stani=C4=87?= <mps@arvanta.net>
To: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org,
 Jeuk Kim <jeuk20.kim@samsung.com>,
 Alistair Francis <alistair@alistair23.me>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 tgamblin@baylibre.com, w1355457260@gmail.com,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>
Subject: Re: [PATCH v3 0/9] Add Spacemit K3 Machine
Message-ID: <20261223193811.GA235510@air>
References: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221-spacemit_k3-v3-0-aa515cbd887b@oss.tenstorrent.com>
Received-SPF: pass client-ip=93.87.244.166; envelope-from=mps@arvanta.net;
 helo=fx.arvanta.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, TVD_RCVD_IP=0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested-by: Milan P. Stanić <mps@arvanta.net>

On Mon, 2026-12-21 at 16:09, Anirudh Srinivasan wrote:
> This series adds a spacemit-k3 machine to QEMU. The main intended usage
> of this machine is for firmware develeopment. This series models 8 X100
> harts, has SMP support, uart output, minimal implementation of syscons/
> clock controllers needed to boot, 4 types of boot media (SPI NOR, SD
> EMMC, UFS) and boot mode selection.
> 
> The machine allows the user to boot with the bootrom dumped from real
> spacemit k3 hardware. If the user doesn't supply this, QEMU emulates the
> bootrom and loads the next stage from boot media in the same manner in
> which the bootrom would.
> 
> SMP support was somewhat complicated to implement because the K3 doesn't
> have one clear way to do so. A single hart is released at reset, and the
> remaining can be woken up by M-mode IPIs or writes to a wakeup register.
> One of the syscons applies an overlay over the M-IMSIC to intercept IPIs
> while in reset and wake up the non-boot harts.
> 
> If there are better ways to implement the bootrom emultion/boot media
> loading and the SMP support patch, please let me know.
> 
> The model does not implement the 8 A100 harts, I2C, PCIe, networking.
> 
> UFS doesn't work properly in linux yet, and requires some fixes to
> QEMU's UFS implementation, which will be sent separately.
> 
> This series[1] is needed for the SPI controller to work in EDK2
> properly.
> 
> A sample boot log is here[2].
> 
> [1] https://lore.kernel.org/qemu-devel/20261123-m25p80_write_enable_fix-v2-0-0ac94f99e91f@oss.tenstorrent.com/
> [2] https://gist.github.com/asrinivasanTT/77e692e00d305051533c828fbb2d1ecc
> 
> Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> ---
> Changes in v3:
> - Added missing CPU extensions to x100 cpu definition
> - Updated SPDX copyright header for all files to have TT copyright
> - Renamed spacemit_k3_spi controller -> fsl_qspi controller. The linux/u-boot driver is called that
> - Fixed AHB reads in QSPI controller in linux/upstream u-boot (and implemented additional LUT15 needed for that)
> - Updated syscon model to return early on log unimp
> - Remove short lived contexts/moved variable declarations to top in spacemit_k3_machine_init()
> - Added read op for mimsic_overlay region to match imsic's implementation
> - Moved boot mode/boot dev register selection to machine code. syscon code only handles setting the register.
> - Rebase on master latest master (that has incorporated UFS fixes to enable num-lanes=2 in k3 UFS controller)
> - Set num-lanes=2 in UFS controller
> - Link to v2: https://lore.kernel.org/qemu-devel/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com
> 
> Changes in v2:
> - Fixed a bug where BOOT_DEV_FLAG_REG wasn't set properly, resulting in boot not working when bootrom wasn't supplied
> - Improved SPI controller to support interrupts for transfer completion
> - Add docs on how to boot linux and a linux boot test
> - Limit memory selection to 16G as boot fw defaults to that without an EEPROM to read DDR info from
> - Added sdtrig ext to cpu definition
> - Link to v1: https://lore.kernel.org/qemu-devel/20261126023501.460848-1-w1355457260@gmail.com
> 
> ---
> Anirudh Srinivasan (9):
>       target/riscv: Add Spacemit X100 CPU type
>       hw/ufs: Add Spacemit K3 UFS controller
>       hw/ssi: Add Freescale QSPI controller
>       hw/misc: Add a model for Spacemit K3 syscons
>       riscv: Add Spacemit K3 machine
>       hw/riscv/spacemit-k3: Load next stage from boot media if bootrom is not supplied
>       hw/riscv/spacemit-k3: SMP support for Spacemit K3 machine
>       docs: Document spacemit-k3 machine
>       tests/functional/riscv64: Add spacemit-k3 tests
> 
>  MAINTAINERS                                  |  15 +
>  docs/system/riscv/spacemit_k3.rst            | 283 ++++++++++
>  docs/system/target-riscv.rst                 |   1 +
>  hw/misc/meson.build                          |   1 +
>  hw/misc/spacemit_k3_syscon.c                 | 499 ++++++++++++++++
>  hw/misc/trace-events                         |  11 +
>  hw/riscv/Kconfig                             |  16 +
>  hw/riscv/meson.build                         |   1 +
>  hw/riscv/spacemit_k3.c                       | 817 +++++++++++++++++++++++++++
>  hw/ssi/Kconfig                               |   4 +
>  hw/ssi/fsl_qspi.c                            | 339 +++++++++++
>  hw/ssi/meson.build                           |   1 +
>  hw/ssi/trace-events                          |   5 +
>  hw/ufs/meson.build                           |   1 +
>  hw/ufs/spacemit_k3_ufs.c                     | 114 ++++
>  hw/ufs/spacemit_k3_ufs.h                     |  28 +
>  hw/ufs/trace-events                          |   4 +
>  include/hw/misc/spacemit_k3_syscon.h         |  86 +++
>  include/hw/riscv/spacemit_k3.h               | 121 ++++
>  include/hw/ssi/fsl_qspi.h                    |  56 ++
>  target/riscv/cpu-qom.h                       |   1 +
>  target/riscv/cpu.c                           |  92 +++
>  target/riscv/cpu_vendorid.h                  |   4 +
>  target/riscv/tcg/csr.h                       |   3 +
>  target/riscv/tcg/meson.build                 |   1 +
>  target/riscv/tcg/spacemit_csr.c              |  83 +++
>  tests/functional/riscv64/meson.build         |   1 +
>  tests/functional/riscv64/test_spacemit_k3.py | 140 +++++
>  28 files changed, 2728 insertions(+)
> ---
> base-commit: a9b089acb7d35d7966896e3ce227a8213b9c48d0
> change-id: 20261122-spacemit_k3-6f93beeb114a
> 
> Best regards,
> --  
> Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
> 

