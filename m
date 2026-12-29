Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30F73606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:58:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=S+FjKFu4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifCi-0007Bu-4X; Tue, 29 Dec 2026 16:58:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifCT-0006x8-9g
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:57:46 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifCP-00068s-Qn
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:57:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798581459; bh=L+uzuWWWaAoC0n5kJZ8z9BdGWhQbqy+sjfPQ3KZzuY4=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=S+FjKFu4aH+kFR6fSu36Dj8kZIE20JBVHPrEy5CIO9qqecDN00hCmAgIJ5EVXAfEa
 k06Qk3SlHmYVPgpWUsZ0oLPKUHsNG8rIYa0YyDE2sJMYlUNfl09rKSg4rvxK/hFyXf
 rCxM8j8siGAsb/TDehABki3soT0F/nNzFkuPi8S0=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:57:39 +0100 (CET)
X-EA-Auth: FdW8oN1Gf6OMj2HOVYxxer+2inRggqMuC0KkyXjtVHV7Nx59guRYqiaifQMS9HoZ6d/zYcUmlPFKcWSqAxYygycAO50Gt0k6
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 127/159] tests/qtest: Check unaligned flash sector erases
Date: Tue, 29 Dec 2026 22:56:18 +0100
Message-ID: <20261229215622.10048-8-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Meng <bin.meng@processmission.com>

A sector erase must select the entire containing sector even when its
address is not aligned. It must preserve data beyond that sector.

Use an address one byte into the sector in the Aspeed erase test.

Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Tested-by: Cédric Le Goater <clg@kaod.org>
Message-ID: <20261209005639.2765223-13-bin.meng@processmission.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/qtest/aspeed-smc-utils.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index 13fcb99aea4f..18b2ba8389cd 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -261,6 +261,7 @@ void aspeed_smc_test_erase_sector(const void *data)
 {
     const AspeedSMCTestData *test_data = (const AspeedSMCTestData *)data;
     uint32_t some_page_addr = test_data->page_addr;
+    uint32_t next_sector_addr = some_page_addr + 65536;
     uint32_t page[FLASH_PAGE_SIZE / 4];
     int i;
 
@@ -293,11 +294,19 @@ void aspeed_smc_test_erase_sector(const void *data)
         g_assert_cmphex(page[i], ==, some_page_addr + i * 4);
     }
 
+    /* Mark the first byte outside the sector to check that it is preserved */
+    spi_ctrl_start_user(test_data);
+    flash_writeb(test_data, 0, WREN);
+    flash_writeb(test_data, 0, PP);
+    flash_writel(test_data, 0, make_be32(next_sector_addr));
+    flash_writeb(test_data, 0, 0);
+    spi_ctrl_stop_user(test_data);
+
     spi_ctrl_start_user(test_data);
     flash_writeb(test_data, 0, WREN);
     flash_writeb(test_data, 0, EN_4BYTE_ADDR);
     flash_writeb(test_data, 0, ERASE_SECTOR);
-    flash_writel(test_data, 0, make_be32(some_page_addr));
+    flash_writel(test_data, 0, make_be32(some_page_addr + 1));
     spi_ctrl_stop_user(test_data);
 
     /* Check the page is erased */
@@ -306,6 +315,9 @@ void aspeed_smc_test_erase_sector(const void *data)
         g_assert_cmphex(page[i], ==, 0xffffffff);
     }
 
+    read_page(test_data, next_sector_addr, page);
+    g_assert_cmphex(page[0], ==, 0x00ffffff);
+
     flash_reset(test_data);
 }
 
-- 
2.55.0




