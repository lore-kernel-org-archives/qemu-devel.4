Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD2E2606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=mR7MXHD2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7KS-00047a-Nz; Tue, 22 Dec 2026 16:23:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7KQ-000473-Dl
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:23:26 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xg7KO-0007EF-Ev
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:23:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1797974599; bh=55xfgmZftIPVu8LkedVFHDitHC5whxgt7etKaf4QuRs=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
 MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=mR7MXHD2CfEeSqf7FjbQc0wyuwttV9HqTpoCIZ73w1d8/Td+g0QCS6YBtNvCYuZvA
 V4wGQ3KNtuBZatysYIqSNPVWPmKuPcd1nF7lUSSECs5vVttX402/FQBUPrVx5O1jzc
 aHHEv7oQwai4EUst7LKqjEENwdEVlDibjF6uV3nw=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 22 Dec 2026 22:23:19 +0100 (CET)
X-EA-Auth: d3z6qPUeJHll45RKz8Dnfaa8x8ZT4twniBeyLTf1qNZ6+S/w+snwmvylTU96GAMxzQvpHjAwGbkoO6QBYtBugXf0KYzupwfm
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Cc: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Markus Armbruster <armbru@pond.sub.org>,
 =?UTF-8?q?Oscar=20Alejandro=20S=C3=A1nchez=20Lucero?= <aleszlucero@gmail.com>
Subject: [RFC PATCH v2 00/13] hw: Avoid DeviceState::id clashes with
 user-chosen IDs
Date: Tue, 22 Dec 2026 22:23:05 +0100
Message-ID: <20261222212318.14753-1-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

DeviceState::id belongs to the user, but board and device
code assigns it too. This overwrites or leaks the user's ID,
or gives two devices the same one, e.g. with "-device
edu,id=platform-bus-device" on the arm virt machine.

Reported by Markus after reviewing Oscar Alejandro patch:
https://lore.kernel.org/qemu-devel/87zetxwuar.fsf@pond.sub.org/

Stop assigning it, and name devices with QOM child names
and buses explicitly instead.

. These devices no longer have an ID in "info qtree"
. query-pci omits the qdev_id of the pxb bridge or
  s390x devices created without ID
- Some QOM paths move away from /machine/unattached/.
- bus=/pxb-host/pxb-internal/<id> no longer resolves;
  bus=<id> still does.

Not converted: spapr_vio, vSCSI bus, riscv-iommu-pci.

Oscar Alejandro Sánchez Lucero (1):
  hw/i2c: pca954x: Do not overwrite DeviceState::id in realize

Philippe Mathieu-Daudé (12):
  docs/about/deprecated: Deprecate pca954x "name" property
  system/qdev-monitor: Accept QOM child names in bus= paths
  hw/arm/npcm8xx: Do not assign DeviceState::id to SMBus
  hw/sh4/sh7750: Do not assign DeviceState::id to SCI and SCIF
  hw/core/sysbus-fdt: Pass the platform bus to FDT node creation
  hw/arm/virt: Do not assign an ID to the platform bus
  hw/loongarch/virt: Do not assign an ID to the platform bus
  hw/ppc/e500: Do not assign an ID to the platform bus
  hw/riscv: Do not assign an ID to the platform bus
  hw/pci-bridge/pxb: Do not copy the ID to the internal bridge
  hw/pci-host/astro: Do not assign DeviceState::id to Elroy
  hw/s390x/s390-pci-bus: Do not assign an ID to PCI devices

 docs/about/deprecated.rst           |  6 ++++++
 include/hw/core/sysbus-fdt.h        |  6 ++++--
 hw/arm/npcm8xx.c                    |  1 -
 hw/arm/virt.c                       |  9 +++++++--
 hw/char/sh_serial.c                 | 13 +++++++------
 hw/core/sysbus-fdt.c                |  8 ++------
 hw/i2c/i2c_mux_pca954x.c            | 10 +++++-----
 hw/loongarch/virt-fdt-build.c       |  5 ++++-
 hw/loongarch/virt.c                 |  5 ++++-
 hw/pci-bridge/pci_expander_bridge.c |  3 ++-
 hw/pci-host/astro.c                 | 12 +++++++-----
 hw/ppc/e500.c                       |  5 ++++-
 hw/riscv/device-common.c            |  3 ++-
 hw/riscv/server_platform_ref.c      |  4 +++-
 hw/riscv/virt.c                     |  8 ++++++--
 hw/s390x/s390-pci-bus.c             | 20 ++++++++++++--------
 hw/sh4/sh7750.c                     |  6 ++++--
 system/qdev-monitor.c               |  9 +++++++++
 tests/qtest/npcm7xx_smbus-test.c    | 18 ++++++++++++++++++
 19 files changed, 106 insertions(+), 45 deletions(-)

-- 
2.55.0




