Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1538D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:56:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=BsBMvCy5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYc4-0005Jz-Kx; Tue, 29 Dec 2026 09:55:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYc0-0005JG-O9
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 09:55:42 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYbw-0008J5-RQ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 09:55:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556133; bh=c9rdN54MuBbngB9HogFz7dkmvZrNNJWYA7amuhDyF88=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
 Content-Type:Content-Transfer-Encoding;
 b=BsBMvCy5Sw/1cDcojWYLWESvgb2ckKy7RMsjPxJcS2072que7aR8z1THHlFiRdjex
 X13PZqWK/WBQLJU0IFTVAQmQe4BI26Ui0z+ZlUW4I8OEMjFvIwKRsBm9AR2j/1zzrF
 igKln7rvvAYjMVdrz4Oq7UVMqs4CmlavRxrmE0nM=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 15:55:33 +0100 (CET)
X-EA-Auth: rO6BdTJ86Zxg89l4iN4yZsRIfKU6UdX0Tl1bloWc4alZfO01tpPRgT5BivUjOx0kZ0qE/rMHPgQ0RcNt2K62rE4rtC1sVhoz
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 000/159] Misc HW patches for 2026-12-29
Date: Tue, 29 Dec 2026 15:52:51 +0100
Message-ID: <20261229145532.53540-1-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

The following changes since commit d8d713c81edf8f2392b8010c1802ef478d6ac118:

  Merge tag 'virtio-snd-reject-pr1' of https://gitlab.com/epilys/qemu into staging (2026-12-29 07:36:19 +1100)

are available in the Git repository at:

  https://github.com/philmd/qemu.git tags/hw-misc-20261229

for you to fetch changes up to 37b28f667160d462d15eacd998e97867ef51b566:

  hw/pci/pcie_host: Make pcie_host_mmcfg_map/unmap() static (2026-12-29 15:51:36 +0100)

----------------------------------------------------------------
Misc HW patches

- Remove the deprecated s390-ccw-virtio-5.1 and 5.2 machines
- Add the 12.0 compat machines
- Convert many devices from legacy reset to the Resettable interface,
  and drop the empty tricore_testdevice reset handler
- Give DMA controllers their own AddressSpace instead of using
  address_space_memory, most of them through a mandatory link property
- Fix i8257 transfers in address decrement mode
- Fix m25p80 write enable latch, page sizes, page program wrapping and
  erase alignment, and add qtests
- Fix lsi53c895a software reset, DFIFO, SFBR, GP timer and selection
  time-out, and add qtests
- Give DesignWare I2C buses unique names and implement Rx FIFO Not-Empty
- Fix a stack overflow in qdev_get_fw_dev_path()
- Remove the dead xen_set_dynamic_sysbus()
- Make pcie_host_mmcfg_map/unmap() static
----------------------------------------------------------------

Anirudh Srinivasan (2):
  m25p80: Clear write_enable after page program and flash erase
    operation
  tests/qtest/aspeed_smc: Send WREN before each page program

Bin Meng (10):
  hw/block: m25p80: Use 512-byte pages for fixed-page Spansion parts
  hw/block: m25p80: Correct AT25 EEPROM page sizes
  hw/block: m25p80: Limit Byte Program commands to one byte
  hw/block: m25p80: Derive FS-S page sizes from reset configuration
  tests/qtest: Cover m25p80 programming geometries
  tests/qtest: Cover SST AAI word programming
  hw/block: m25p80: Wrap page program writes within the page
  tests/qtest: Exercise flash page-program wrapping
  hw/block: m25p80: Align erase addresses to the erase unit
  tests/qtest: Check unaligned flash sector erases

Cornelia Huck (1):
  hw: add compat machines for 12.0

Craig Lalley (7):
  hw/scsi/lsi53c895a: Factor out lsi_reset_operating_registers()
  hw/scsi/lsi53c895a: Do not reset SCSI bus on ISTAT0.SRST
  hw/scsi/lsi53c895a: Keep DFIFO in sync with DBC
  hw/scsi/lsi53c895a: Return SFBR on reads of register 0x08
  hw/scsi/lsi53c895a: Implement the general-purpose timer
  hw/scsi/lsi53c895a: Do not execute Select while STO is latched
  tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST

Joel Stanley (2):
  hw/i2c/designware: Let qbus name i2c buses
  hw/i2c/designware: Implement Rx FIFO Not-Empty

Oscar Alejandro Sánchez Lucero (114):
  hw/acpi/erst: Convert to Resettable interface
  hw/acpi/piix4: Convert to Resettable interface
  hw/audio/via-ac97: Convert to Resettable interface
  hw/audio/pl041: Convert to Resettable interface
  hw/audio/intel-hda: Convert to Resettable interface
  hw/audio/hda-codec: Convert to Resettable interface
  hw/audio/es1370: Convert to Resettable interface
  hw/audio/cs4231: Convert to Resettable interface
  hw/audio/cs4231a: Convert to Resettable interface
  hw/audio/ac97: Convert to Resettable interface
  hw/block/fdc-isa: Convert to Resettable interface
  hw/block/fdc-sysbus: Convert to Resettable interface
  hw/block/m25p80: Convert to Resettable interface
  hw/block/pflash_cfi01: Convert to Resettable interface
  hw/block/pflash_cfi02: Convert to Resettable interface
  hw/block/swim: Convert to Resettable interface
  hw/char/renesas_sci: Convert to Resettable interface
  hw/char/sh_serial: Convert to Resettable interface
  hw/cxl/switch-mailbox-cci: Convert to Resettable interface
  hw/fsi/fsi-master: Convert to Resettable interface
  hw/fsi/fsi: Convert to Resettable interface
  hw/fsi/lbus: Convert to Resettable interface
  hw/hyperv/hyperv: Convert to Resettable interface
  hw/hyperv/vmbus: Convert to Resettable interface
  hw/i2c/bcm2835_i2c: Convert to Resettable interface
  hw/i2c/exynos4210_i2c: Convert to Resettable interface
  hw/i2c/imx_i2c: Convert to Resettable interface
  hw/i2c/microbit_i2c: Convert to Resettable interface
  hw/i2c/mpc_i2c: Convert to Resettable interface
  hw/i2c/omap_i2c: Convert to Resettable interface
  hw/i2c/ppc4xx_i2c: Convert to Resettable interface
  hw/i386/amd_iommu: Convert to Resettable interface
  hw/ide/ahci-sysbus: Convert to Resettable interface
  hw/ide/cmd646: Convert to Resettable interface
  hw/ide/ich: Convert to Resettable interface
  hw/ide/isa: Convert to Resettable interface
  hw/ide/macio: Convert to Resettable interface
  hw/ide/mmio: Convert to Resettable interface
  hw/ide/piix: Convert to Resettable interface
  hw/ide/sii3112: Convert to Resettable interface
  hw/ide/via: Convert to Resettable interface
  hw/input/adb-kbd: Convert to Resettable interface
  hw/input/adb-mouse: Convert to Resettable interface
  hw/input/pckbd: Convert to Resettable interface
  hw/isa/lpc_ich9: Convert to Resettable interface
  hw/isa/pc87312: Convert to Resettable interface
  hw/isa/piix: Convert to Resettable interface
  hw/isa/vt82c686: Convert to Resettable interface
  hw/misc/allwinner-cpucfg: Convert to Resettable interface
  hw/misc/allwinner-h3-ccu: Convert to Resettable interface
  hw/misc/allwinner-h3-dramc: Convert to Resettable interface
  hw/misc/allwinner-h3-sysctrl: Convert to Resettable interface
  hw/misc/allwinner-r40-ccu: Convert to Resettable interface
  hw/misc/allwinner-r40-dramc: Convert to Resettable interface
  hw/misc/allwinner-sid: Convert to Resettable interface
  hw/misc/allwinner-sramc: Convert to Resettable interface
  hw/nvme/ctrl: Convert to Resettable interface
  hw/pci-bridge: Convert gen_pcie_downstream_port to Resettable interface
  hw/pci-bridge: Convert gen_pcie_upstream_port to Resettable interface
  hw/pci-bridge: Convert xio3130_downstream to Resettable interface
  hw/pci-bridge: Convert xio3130_upstream to Resettable interface
  hw/ppc/pnv_psi: Convert to Resettable interface
  hw/ppc/ppc4xx_devs: Convert to Resettable interface
  hw/ppc/ppc4xx_sdram: Convert to Resettable interface
  hw/ppc/ppce500_spin: Convert to Resettable interface
  hw/ppc/spapr_iommu: Convert to Resettable interface
  hw/ppc/spapr_pci: Convert to Resettable interface
  hw/timer/renesas_cmt: Migrate from legacy_reset to Resettable
  hw/timer/renesas_tmr: Migrate from legacy_reset to Resettable
  hw/s390x/sclpquiesce: Convert to Resettable interface
  hw/s390x/s390-pci-bus: Convert to Resettable interface
  hw/s390x/ipl: Convert to Resettable interface
  hw/s390x/event-facility: Convert to Resettable interface
  hw/scsi/esp-pci: Convert to Resettable interface
  hw/scsi/esp: Convert to Resettable interface
  hw/scsi/lasi_ncr710: Convert to Resettable interface
  hw/scsi/lsi53c895a: Convert to Resettable interface
  hw/scsi/megasas: Convert to Resettable interface
  hw/scsi/mptsas: Convert to Resettable interface
  hw/scsi/scsi-disk: Convert to Resettable interface
  hw/scsi/scsi-generic: Convert to Resettable interface
  hw/scsi/vmw_pvscsi: Convert to Resettable interface
  hw/sd/allwinner-sdhost: Convert to Resettable interface
  hw/sd/bcm2835_sdhost: Convert to Resettable interface
  hw/sd/cadence_sdhci: Convert to Resettable interface
  hw/sd/npcm7xx_sdhci: Convert to Resettable interface
  hw/sd/pl181: Convert to Resettable interface
  hw/sd/sd: Convert to Resettable interface
  hw/sd/sdhci: Convert to Resettable interface
  hw/sd/ssi-sd: Convert to Resettable interface
  hw/tpm/tpm_tis_i2c: Convert to Resettable interface
  hw/tpm/tpm_tis_isa: Convert to Resettable interface
  hw/tpm/tpm_tis_sysbus: Convert to Resettable interface
  hw/tricore/tricore_testdevice: Drop empty legacy reset handler
  hw/uefi/var-service-sysbus: Convert to Resettable interface
  hw/usb/hcd-dwc3: Convert to Resettable interface
  hw/usb/hcd-ehci-pci: Convert to Resettable interface
  hw/usb/hcd-ehci-sysbus: Convert to Resettable interface
  hw/usb/hcd-ohci-pci: Convert to Resettable interface
  hw/usb/hcd-ohci-sysbus: Convert to Resettable interface
  hw/usb/hcd-uhci: Convert to Resettable interface
  hw/usb/hcd-xhci-pci: Convert to Resettable interface
  hw/usb/hcd-xhci-sysbus: Convert to Resettable interface
  hw/usb/hcd-xhci: Convert to Resettable interface
  hw/usb/imx-usb-phy: Convert to Resettable interface
  hw/usb/pc87560-ohci: Convert to Resettable interface
  hw/vfio/ap: Convert to Resettable interface
  hw/vfio/ccw: Convert to Resettable interface
  hw/watchdog/cmsdk-apb-watchdog: Convert to Resettable interface
  hw/watchdog/k230_wdt: Convert to Resettable interface
  hw/watchdog/sbsa_gwdt: Convert to Resettable interface
  hw/watchdog/wdt_ib700: Convert to Resettable interface
  hw/watchdog/wdt_imx2: Convert to Resettable interface
  hw/i386/xen/xen_platform: Convert to Resettable interface

Philippe Mathieu-Daudé (7):
  hw/s390x/ccw: Remove deprecated s390-ccw-virtio-5.1 machine
  hw/s390x/ccw: Remove deprecated s390-ccw-virtio-5.2 machine
  hw/dma/i8257: Factor i8257_dma_addr() out
  hw/dma/i8257: Factor i8257_dma_rw() out
  hw/dma/i8257: Fix transfers in address decrement mode
  hw/qdev: Fix stack overflow in qdev_get_fw_dev_path()
  hw/xen: Remove dead xen_set_dynamic_sysbus()

Pierrick Bouvier (15):
  hw/dma/k230_gsdma: use own AddressSpace for DMA
  hw/dma/k230_gsdma: add a mandatory dma link property
  hw/dma/pl330: always create an AddressSpace for DMA
  hw/dma/xlnx_dpdma: use own AddressSpace for DMA
  hw/dma/xlnx_dpdma: add a mandatory dma-axi link property
  hw/dma/xlnx-zynq-devcfg: use own AddressSpace for DMA
  hw/dma/xlnx-zynq-devcfg: add a mandatory dma link property
  hw/dma/i8257: Use own AddressSpace for DMA
  hw/dma/i8257: Add a mandatory 'dma' link property
  hw/dma/sifive_pdma: use own AddressSpace for DMA
  hw/dma/sifive_pdma: add a mandatory dma link property
  hw/dma/rc4030: use own AddressSpace as DMA translation target
  hw/dma/rc4030: rename the rc4030_dma typedef to Rc4030Dma
  hw/dma/rc4030: add a mandatory memory link property
  hw/dma/soc_dma: use own AddressSpace for DMA

Shraavasti Bhat (1):
  hw/pci/pcie_host: Make pcie_host_mmcfg_map/unmap() static

 include/hw/core/boards.h                 |   3 +
 include/hw/cxl/cxl_device.h              |   5 +
 include/hw/dma/i8257.h                   |   5 +-
 include/hw/dma/k230_gsdma.h              |   2 +
 include/hw/dma/sifive_pdma.h             |   2 +
 include/hw/dma/soc_dma.h                 |   4 +-
 include/hw/dma/xlnx-zynq-devcfg.h        |   2 +
 include/hw/dma/xlnx_dpdma.h              |   2 +
 include/hw/i386/pc.h                     |   3 +
 include/hw/mips/mips.h                   |   5 +-
 include/hw/pci/pcie_host.h               |   2 -
 tests/qtest/aspeed-smc-utils.h           |   4 +
 hw/acpi/erst.c                           |   6 +-
 hw/acpi/piix4.c                          |   6 +-
 hw/arm/virt.c                            |  11 +-
 hw/arm/xilinx_zynq.c                     |   2 +
 hw/arm/xlnx-zynqmp.c                     |   4 +
 hw/audio/ac97.c                          |  10 +-
 hw/audio/cs4231.c                        |  10 +-
 hw/audio/cs4231a.c                       |   8 +-
 hw/audio/es1370.c                        |   8 +-
 hw/audio/hda-codec.c                     |   8 +-
 hw/audio/intel-hda.c                     |   8 +-
 hw/audio/pl041.c                         |   8 +-
 hw/audio/via-ac97.c                      |   8 +-
 hw/block/fdc-isa.c                       |   8 +-
 hw/block/fdc-sysbus.c                    |   8 +-
 hw/block/m25p80.c                        |  92 ++++++++---
 hw/block/pflash_cfi01.c                  |   8 +-
 hw/block/pflash_cfi02.c                  |   8 +-
 hw/block/swim.c                          |   8 +-
 hw/char/renesas_sci.c                    |   7 +-
 hw/char/sh_serial.c                      |   7 +-
 hw/core/machine.c                        |   3 +
 hw/core/qdev-fw.c                        |  41 ++---
 hw/cxl/switch-mailbox-cci.c              |  15 +-
 hw/dma/i82374.c                          |   3 +-
 hw/dma/i8257.c                           |  89 +++++++----
 hw/dma/k230_gsdma.c                      |  43 +++--
 hw/dma/omap_dma.c                        |  17 +-
 hw/dma/pl330.c                           |  26 +--
 hw/dma/rc4030.c                          |  38 +++--
 hw/dma/sifive_pdma.c                     |  35 ++++-
 hw/dma/soc_dma.c                         |  14 +-
 hw/dma/xlnx-zynq-devcfg.c                |  33 +++-
 hw/dma/xlnx_dpdma.c                      |  42 ++++-
 hw/fsi/fsi-master.c                      |   7 +-
 hw/fsi/fsi.c                             |   7 +-
 hw/fsi/lbus.c                            |   7 +-
 hw/hyperv/hyperv.c                       |   6 +-
 hw/hyperv/vmbus.c                        |   6 +-
 hw/i2c/bcm2835_i2c.c                     |   7 +-
 hw/i2c/designware_i2c.c                  |  11 +-
 hw/i2c/exynos4210_i2c.c                  |   7 +-
 hw/i2c/imx_i2c.c                         |  14 +-
 hw/i2c/microbit_i2c.c                    |   7 +-
 hw/i2c/mpc_i2c.c                         |  14 +-
 hw/i2c/omap_i2c.c                        |  16 +-
 hw/i2c/ppc4xx_i2c.c                      |  15 +-
 hw/i386/amd_iommu.c                      |   7 +-
 hw/i386/isapc.c                          |   2 +-
 hw/i386/pc.c                             |   3 +
 hw/i386/pc_piix.c                        |  13 +-
 hw/i386/pc_q35.c                         |  13 +-
 hw/i386/xen/xen_platform.c               |   7 +-
 hw/ide/ahci-sysbus.c                     |   6 +-
 hw/ide/cmd646.c                          |   6 +-
 hw/ide/ich.c                             |   6 +-
 hw/ide/isa.c                             |   6 +-
 hw/ide/macio.c                           |   6 +-
 hw/ide/mmio.c                            |   6 +-
 hw/ide/piix.c                            |   8 +-
 hw/ide/sii3112.c                         |   6 +-
 hw/ide/via.c                             |   8 +-
 hw/input/adb-kbd.c                       |   8 +-
 hw/input/adb-mouse.c                     |   8 +-
 hw/input/pckbd.c                         |  14 +-
 hw/isa/lpc_ich9.c                        |   9 +-
 hw/isa/pc87312.c                         |   7 +-
 hw/isa/piix.c                            |  10 +-
 hw/isa/vt82c686.c                        |  40 ++---
 hw/loongarch/virt.c                      |  11 +-
 hw/m68k/virt.c                           |  11 +-
 hw/mips/jazz.c                           |   6 +-
 hw/misc/allwinner-cpucfg.c               |   7 +-
 hw/misc/allwinner-h3-ccu.c               |   7 +-
 hw/misc/allwinner-h3-dramc.c             |   7 +-
 hw/misc/allwinner-h3-sysctrl.c           |   7 +-
 hw/misc/allwinner-r40-ccu.c              |   7 +-
 hw/misc/allwinner-r40-dramc.c            |   7 +-
 hw/misc/allwinner-sid.c                  |   7 +-
 hw/misc/allwinner-sramc.c                |   7 +-
 hw/nvme/ctrl.c                           |   8 +-
 hw/pci-bridge/gen_pcie_downstream_port.c |  10 +-
 hw/pci-bridge/gen_pcie_upstream_port.c   |  10 +-
 hw/pci-bridge/xio3130_downstream.c       |  10 +-
 hw/pci-bridge/xio3130_upstream.c         |  10 +-
 hw/pci/pcie_host.c                       |   5 +-
 hw/ppc/pnv_psi.c                         |  26 ++-
 hw/ppc/ppc4xx_devs.c                     |  27 ++--
 hw/ppc/ppc4xx_sdram.c                    |  17 +-
 hw/ppc/ppce500_spin.c                    |   9 +-
 hw/ppc/spapr.c                           |  17 +-
 hw/ppc/spapr_iommu.c                     |   8 +-
 hw/ppc/spapr_pci.c                       |  14 +-
 hw/riscv/k230.c                          |   4 +
 hw/riscv/microchip_pfsoc.c               |   4 +
 hw/riscv/sifive_u.c                      |   4 +
 hw/s390x/event-facility.c                |   8 +-
 hw/s390x/ipl.c                           |   8 +-
 hw/s390x/s390-pci-bus.c                  |   8 +-
 hw/s390x/s390-virtio-ccw.c               |  38 ++---
 hw/s390x/sclpquiesce.c                   |   8 +-
 hw/scsi/esp-pci.c                        |   8 +-
 hw/scsi/esp.c                            |   8 +-
 hw/scsi/lasi_ncr710.c                    |   8 +-
 hw/scsi/lsi53c895a.c                     | 192 +++++++++++++++++++++--
 hw/scsi/megasas.c                        |   8 +-
 hw/scsi/mptsas.c                         |   8 +-
 hw/scsi/scsi-disk.c                      |   8 +-
 hw/scsi/scsi-generic.c                   |   8 +-
 hw/scsi/vmw_pvscsi.c                     |   9 +-
 hw/sd/allwinner-sdhost.c                 |   7 +-
 hw/sd/bcm2835_sdhost.c                   |   7 +-
 hw/sd/cadence_sdhci.c                    |  14 +-
 hw/sd/npcm7xx_sdhci.c                    |   7 +-
 hw/sd/pl181.c                            |   7 +-
 hw/sd/sd.c                               |  14 +-
 hw/sd/sdhci.c                            |   7 +-
 hw/sd/ssi-sd.c                           |   7 +-
 hw/timer/renesas_cmt.c                   |   7 +-
 hw/timer/renesas_tmr.c                   |   7 +-
 hw/tpm/tpm_tis_i2c.c                     |   9 +-
 hw/tpm/tpm_tis_isa.c                     |   9 +-
 hw/tpm/tpm_tis_sysbus.c                  |   9 +-
 hw/tricore/tricore_testdevice.c          |  12 --
 hw/uefi/var-service-sysbus.c             |   7 +-
 hw/usb/hcd-dwc3.c                        |   7 +-
 hw/usb/hcd-ehci-pci.c                    |   8 +-
 hw/usb/hcd-ehci-sysbus.c                 |   8 +-
 hw/usb/hcd-ohci-pci.c                    |   8 +-
 hw/usb/hcd-ohci-sysbus.c                 |   7 +-
 hw/usb/hcd-uhci.c                        |  16 +-
 hw/usb/hcd-xhci-pci.c                    |   7 +-
 hw/usb/hcd-xhci-sysbus.c                 |   8 +-
 hw/usb/hcd-xhci.c                        |  13 +-
 hw/usb/imx-usb-phy.c                     |   7 +-
 hw/usb/pc87560-ohci.c                    |   8 +-
 hw/vfio/ap.c                             |   8 +-
 hw/vfio/ccw.c                            |   8 +-
 hw/watchdog/cmsdk-apb-watchdog.c         |   7 +-
 hw/watchdog/k230_wdt.c                   |   7 +-
 hw/watchdog/sbsa_gwdt.c                  |  14 +-
 hw/watchdog/wdt_ib700.c                  |   7 +-
 hw/watchdog/wdt_imx2.c                   |   7 +-
 hw/xen/xen-legacy-backend.c              |  12 --
 tests/qtest/aspeed-smc-utils.c           | 147 +++++++++++++++--
 tests/qtest/aspeed_smc-test.c            |  59 +++++++
 tests/qtest/fuzz-lsi53c895a-test.c       | 133 ++++++++++++++++
 hw/scsi/trace-events                     |   4 +
 160 files changed, 1589 insertions(+), 649 deletions(-)

-- 
2.55.0




