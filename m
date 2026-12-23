Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7DF606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 16:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=DNBarTn+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPYF-00014k-RX; Wed, 23 Dec 2026 11:50:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xgPY0-0000y0-88
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:50:46 -0500
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <den@openvz.org>) id 1xgPXx-0006I6-MR
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 11:50:39 -0500
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so18752865e9.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 08:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvz.org; s=google; t=1798044634; x=1798649434; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oQbUVN563FWIXLA2QJ+JMGKgP9bsy79ISAo/mVp1VqQ=;
 b=DNBarTn+qqMRQ9tkshpS9O6Et4b02ry3aYzxHUnu1K2mIsS6j990fr8RG5GO1UVhhm
 EtRKeW40tOJKjwl3epy8BFx/mu5MaR6uNPZTeg2le4nRjwjCgDnXwWklBg3wtryQaEfJ
 OkOhmbBlCePRB6IHeLTNSSe8/fP1w5b+vC9gk9XZQuELpkB/SXdYm4qiacC1EDTo5b8t
 /6AvVOj8BpP/eBp9ECCovAWH8HIGbKGiRXKPuR9k8hhIkuAqMHB/B4J6gGpLrjJrRSg1
 6N+OeDUKtj94OLDd6j8pCDt2NcTMZCMaZ0UmLygVSZjuXhyjtcDWwv4Da3Gg82DwnpRZ
 qTEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798044634; x=1798649434;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oQbUVN563FWIXLA2QJ+JMGKgP9bsy79ISAo/mVp1VqQ=;
 b=vtihzi9l9rlzAmOpH0RVy8QGIAWgZs39xhp6doo3Gpg/CsekLBiHn5dW8QhEFGhqlE
 Htj1H/3nGY6DyELuC2N0s8wujhnR+DOvhlGbbn/kPbkMSHEBidicFe0UgVYodFsCN10e
 XtOsu/WvzCBfs2sWRW8URaYKc1PoTytz8z79lh85rhhXE+2F3CRkOCTleP5Rmrw17MaF
 QYsoOIv6EXMcTshQWNyB87clIh6wPflUnV4YVHCbN/x4wESFjCAr1KvlaFmkC3KbUmg+
 83LrfOzntgnb9Omrx9I4X6DrOLzMdxfILjVUnocXz/evYAiZ1vlAARKnc0fD8b9QPJ+g
 QU2g==
X-Gm-Message-State: AB4q+uH2cZExiUyJRlc02123sQEmK+YrA9k/D73/RsUMCsd13p1+eNz3
 utyJVGhJBqoEuQKevfnR8NfN299OrVfw3RJn/0tM8Wfa76JY5sB9Hi5IOkdD6GOruM3I1fEkYhK
 xwUk3
X-Gm-Gg: AZFdTZf+y6nDqJTeZEdXAyGQGudLEOuOLKmabDU+YJETrI1zgoK9BAl+HTWgN5DKNlv
 oS6kntlvBTaKuflas2/Hr1l1FlB7wXrMIaqgYSqvlNfXmdMv2UlcGpYSyd4KC/wfzY7u2CPxKji
 OFaXnEgbz6TxoPDC7gdo9XI1GwmmdW/APBBU30dA1FpiJkuS7fAZRE0jGVt498WoSUjGz1c4oGT
 CYH71IrhyDSENiCxos9G7k4bzfA+03a9cjG9K5fdmrnymapRN/Fs+ENC5o6aDmdopFE9ycFCj6p
 cq7l+qYezox7F3EZlGH0R9tFJS94eEKxc/fkfGWFZNpS+oJFQwqGNq9w+wuSHdw+2L2gNnEwCqT
 K0hcNsalEtaCRM5RLbdxPgFewNCtFmFP2r6DwTRlEFlOsaPXUAy0L/RZut/32gTLBXs2MLd3Qtg
 /mtQ1eBx2rnP2CYT4xUT4k+ELGftv63NCJpyPL9YfrWwg+feqPrbFBeNLsRIBRCnJO2xMPXUBBA
 PeYRscAldzapx0Cdp/goephjyjnHaER6NRFCUKfgZTFCPCKcEHEWB3iKxZv4nK5wDmK0YSajhmQ
 V0B8yteKYMWZDkh83lvQdnjHpNRfJPIvUxgYd/jqaXsPIuBAlyuHuNgoyVc+eD3yuuXlKg==
X-Received: by 2002:a05:600c:1d07:b0:4bd:bae4:b9b7 with SMTP id
 5b1f17b1804b1-4bdcf85c5dbmr112194845e9.3.1798044634627; 
 Wed, 23 Dec 2026 08:50:34 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:c68c:7997:cf31:4baa])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdc96c7b69sm78491875e9.3.2026.12.23.08.50.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:50:34 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: qemu-devel@nongnu.org
Cc: den@openvz.org,
	Richard Henderson <richard.henderson@linaro.org>
Subject: [PULL 0/3] IDE patches
Date: Wed, 23 Dec 2026 17:50:29 +0100
Message-ID: <20261223165032.2946860-1-den@openvz.org>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=den@openvz.org; helo=mail-wm1-x32d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-29.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following changes since commit 096b0687e608d8b29fb16768af27c46bb4a44da1:

  Merge tag 'pull-riscv-to-apply-20261222' of https://github.com/alistair23/qemu into staging (2026-12-22 18:48:38 +1100)

are available in the Git repository at:

  https://gitlab.com/dlunev/qemu.git tags/pull-ide-2026-12-23

for you to fetch changes up to 0db80653c221ef69a9dfef32ff6dce5230ca5dfc:

  ahci: Check Bus Master before starting DMA/FIS engines (2026-12-23 17:32:22 +0100)

----------------------------------------------------------------
IDE patches

- fix two crashes on a division by zero in ATAPI PIO reads, both 11.2
  regressions: one after a migration in the middle of a read, one after
  a reset with a read in flight
- do not start the AHCI engines after migration while PCI bus mastering
  is disabled, which corrupted guest memory or failed the migration

Signed-off-by: Denis V. Lunev <den@openvz.org>
CC: Richard Henderson <richard.henderson@linaro.org>

----------------------------------------------------------------
Abhisek Panda (1):
      ahci: Check Bus Master before starting DMA/FIS engines

Denis V. Lunev (2):
      hw/ide/atapi: fix division by zero in cd_read_sector after migration
      hw/ide: fix crash on reset during an ATAPI PIO read

 hw/ide/ahci.c         | 17 ++++++++++++++---
 hw/ide/atapi.c        |  4 +++-
 hw/ide/core.c         |  7 +++++++
 hw/ide/ich.c          |  8 ++++++++
 include/hw/ide/ahci.h |  1 +
 5 files changed, 33 insertions(+), 4 deletions(-)

