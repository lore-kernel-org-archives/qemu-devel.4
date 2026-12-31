Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8FE606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 07:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=QiJ9k25a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjAEY-0006zL-MP; Thu, 31 Dec 2026 02:05:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wang.yechao255@zte.com.cn>)
 id 1xjAET-0006y9-NJ; Thu, 31 Dec 2026 02:05:54 -0500
Received: from mxhk.zte.com.cn ([160.30.148.34])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wang.yechao255@zte.com.cn>)
 id 1xjAEQ-0001eN-D4; Thu, 31 Dec 2026 02:05:53 -0500
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mxhk.zte.com.cn (FangMail) with ESMTPS id 4k0Hyq4b01z4yjjb;
 Thu, 31 Dec 2026 15:05:39 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
 s=z202610; t=1798700739;
 bh=psx8CSQTHm6G5bf74nOB7PF0HGsL345FgztLT3X854w=;
 h=From:To:Cc:Subject:Date;
 b=QiJ9k25avJx7me/IPnbXN+FBtVjF7khtB6OhOzZmhYZmJ6Rwk53M75hY8SfSaWq5p
 PbZT0drUtQ0SBNBrrwyhW5V8tXw8edoDq4VFmOHyUGBYr/p50ww+7VsHz2ugt+E140
 V2llEIAJrVlQ2huKPbQlzmMWGaPZg85WsVrmdRbUkCKPl6nY9ZslDfpmJaFj3PHAUr
 ObnSRNuOqpaItZAAOLx6Hw4ZMBWV46sQUPiBTHMyxxmmdAJYksQgZmcW9Z/CljSgbN
 dtk3fexKmky91WdMs757Yi51lchl2LUQFpJOdYTEpeRw5E3uiijJAcRYQFg4kf32zN
 YiHwuaRnx4QAg==
Received: from szxl2zmapp05.zte.com.cn ([10.1.32.37])
 by mse-fl2.zte.com.cn with SMTP id 6BV75OJW081432;
 Thu, 31 Dec 2026 15:05:24 +0800 (+08)
 (envelope-from wang.yechao255@zte.com.cn)
Received: from localhost.localdomain (unknown [10.234.74.162])
 by smtp (Zmail) with SMTP; Thu, 31 Dec 2026 15:05:26 +0800
X-Zmail-TransId: 3e816b35feb503e-22dbf
X-Zmail-LocalSMTP: 1
X-ZMAIL-USEORIGINALEMLTOOUTBOUND: 1
X-Zmail-RealSender: wang.yechao255@zte.com.cn
From: Wang Yechao <wang.yechao255@zte.com.cn>
To: qemu-devel@nongnu.org, qemu-riscv@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Wang Yechao <wang.yechao255@zte.com.cn>
Subject: [PATCH 0/4] target/riscv/kvm: Add SBI FWFT state sync and migration
 support
Date: Thu, 31 Dec 2026 14:57:10 +0800
Message-ID: <20261231065727.374618-1-wang.yechao255@zte.com.cn>
X-Mailer: git-send-email 2.41.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-MAIL: mse-fl2.zte.com.cn 6BV75OJW081432
X-TLS: YES
X-ENVELOPE-SENDER: wang.yechao255@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 31 Dec 2026 15:05:39 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B35FEC3.001/4k0Hyq4b01z4yjjb
Received-SPF: pass client-ip=160.30.148.34;
 envelope-from=wang.yechao255@zte.com.cn; helo=mxhk.zte.com.cn
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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

KVM exposes the SBI FWFT extension and per-feature state (enable, flags
and value) through the one-reg interface, but QEMU does not consume it.
As a result, the guest-configured FWFT state is not kept in sync between
KVM and QEMU and is lost on migration, breaking FWFT for the guest after
live migration.

This series updates the Linux headers from v7.4, probes for SBI FWFT
support via get-reg-list, synchronizes each supported feature's
enable/flags/value registers between KVM and QEMU (skipping the put at
reset, since the state is configured by the guest), and appends the
state to the existing cpu/kvm-sbi-state vmstate subsection so FWFT keeps
working after live migration.

Wang Yechao (4):
  linux-headers: Update to Linux v7.4
  target/riscv/kvm: Detect SBI FWFT extension support
  target/riscv/kvm: Sync SBI FWFT state registers with KVM
  target/riscv: Add SBI FWFT state to vmstate

 include/standard-headers/asm-x86/setup_data.h |   4 +-
 include/standard-headers/drm/drm_fourcc.h     | 233 ++++++++++++++++--
 include/standard-headers/linux/ethtool.h      |   2 +
 include/standard-headers/linux/fuse.h         | 212 +++++++++++++---
 .../linux/input-event-codes.h                 |   6 +
 include/standard-headers/linux/virtio_spi.h   |   2 +-
 linux-headers/asm-arm64/kvm.h                 |  16 ++
 linux-headers/asm-loongarch/kvm.h             |   1 +
 linux-headers/asm-loongarch/kvm_para.h        |   1 +
 linux-headers/asm-riscv/kvm.h                 |  17 ++
 linux-headers/asm-x86/kvm.h                   |   2 -
 linux-headers/linux/iommufd.h                 |  12 +-
 linux-headers/linux/kvm.h                     |  17 ++
 linux-headers/linux/psp-sev.h                 |  26 +-
 linux-headers/linux/vduse.h                   |   6 +-
 target/riscv/cpu.h                            |   1 +
 target/riscv/kvm/kvm-cpu.c                    | 204 ++++++++++++++-
 target/riscv/kvm/kvm_riscv.h                  |   1 +
 target/riscv/machine.c                        |  29 ++-
 19 files changed, 712 insertions(+), 80 deletions(-)

-- 
2.27.0


