Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FD5606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 19:12:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gJGNtayg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xji2p-0007sF-01; Fri, 01 Jan 2027 14:12:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1xji2O-0007bu-A6; Fri, 01 Jan 2027 14:11:47 -0500
Received: from smtp-relay-canonical-1.canonical.com ([185.125.188.121])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1xji2K-0006qt-Qt; Fri, 01 Jan 2027 14:11:40 -0500
Received: from LT03.fritz.box (ip-084-119-040-110.um24.pools.vodafone-ip.de
 [84.119.40.110])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id B479A3F1AA; 
 Fri,  1 Jan 2027 19:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798830693;
 bh=GkXCZSTIWQGflaqLPPyLDjupIIV2fX8WWK7nJPm7kU0=;
 h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
 b=gJGNtayg6lQPdsvr9tGZW7LR3A9ZRgcho2dMzX2PG/38I9yvk11f3muvE5c3LgcU3
 43w8hz76V+RlPGi0v3eMKJkchvT3onkj1GCSRYiXabrvOtRVlpYd3Judytbx6KkRgL
 Agkqo4QaGptbkILuHwTkP4BzsOa6mVwq0Cmbi1vnygq/0XVHgWxMzNneCoPm+jazLY
 On75wqlYTjEBcKQzjaaDvKCiKZclXz1EkB3x2UAFTbFRwoYVoax7ARgALSmVuHR8n4
 +s0mprvt1QK3NXFWzB8j3wc1XbHMqIm8C4l/XwS7vHxiRKBEIO2FCjSOzIzyhw1HHV
 1GU1NSDIHJ7mUUM0JPSsTP/UkI2fUYtBZkWBBFI8jNO49P8qSt3GiwVuueY2IbPLY9
 rZP88/uHePNXVbM7ayHQPzmcwvXoRixGCip9PhVsph1+Pb+6WudxwoGA67HG1M5Fpf
 JpgkEoTtsoCBudPQELzS0XdlblmGHHWU+RwP2jLFoXDY+7wfVVaCpBreB39JNgYV6z
 4gQgN6DPpxhN0UgJl6pialj/OXtE/1uwKDC2ccSki0PROKh0P6mLmFUpRkxllr8wZk
 Lc6FuM4wysEY81llBIc8HRYbeaE1ZfaxZvJg55G71unmXXJOGX7mh+0KA09wXkDhXF
 qyigBGejHEDeoUZkik9wSK1s=
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>
Cc: Weiwei Li <liwei1518@gmail.com>,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>,
 Nicholas Piggin <npiggin@gmail.com>, Tom Rini <trini@konsulko.com>,
 qemu-riscv@nongnu.org, qemu-stable@nongnu.org, qemu-devel@nongnu.org,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/1] hw/riscv/boot: load firmware with load_rom
Date: Fri,  1 Jan 2027 20:11:27 +0100
Message-ID: <20270101191127.2676330-1-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.121;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-canonical-1.canonical.com
X-Spam_score_int: -54
X-Spam_score: -5.5
X-Spam_bar: -----
X-Spam_report: (-5.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.134,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-24.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit 971851b04638 ("hw/riscv/boot: Warn if a ELF format file is loaded as
a binary") changed the invocation of load_elf_ram_sym() to use
load_rom=false instead of load_rom=true.

This change was not described in the commit message. It leads to a CI
failure in U-Boot.

Code loaded with -bios should be handled as ROM.

Link: https://gitlab.com/qemu-project/qemu/-/work_items/5300
Fixes: 971851b04638 ("hw/riscv/boot: Warn if a ELF format file is loaded as a binary")
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: qemu-stable@nongnu.org
Reported-by: Tom Rini <trini@konsulko.com>
Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 hw/riscv/boot.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/riscv/boot.c b/hw/riscv/boot.c
index 4ac0b8ef65..a181e36739 100644
--- a/hw/riscv/boot.c
+++ b/hw/riscv/boot.c
@@ -187,7 +187,7 @@ hwaddr riscv_load_firmware(MachineState *machine,
 
     firmware_size = load_elf_ram_sym(firmware_filename, NULL, NULL, NULL,
                                      &firmware_entry, NULL, &firmware_end,
-                                     NULL, 0, EM_RISCV, 1, 0, NULL, false,
+                                     NULL, 0, EM_RISCV, 1, 0, NULL, true,
                                      sym_cb);
     if (firmware_size > 0) {
         *firmware_load_addr = firmware_entry;
-- 
2.53.0


