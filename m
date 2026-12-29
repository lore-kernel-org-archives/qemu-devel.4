Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89849606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=VplLbsPa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifCC-0006TI-2x; Tue, 29 Dec 2026 16:57:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifC5-0006Ok-Sg
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:57:22 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifC3-0001XN-Ka
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:57:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798581438; bh=JZlxVlyUZyx7cculC5wy/JnFBHYvOMCwLpWCz21r5cM=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=VplLbsPa0hHoKLl/92r1BNqMGqWuARGDuz1cXSmfZ3zpI3d8hg3cgbUhC1Uwn1Eqc
 8YVAEm9PvdriLdK/AFog2we+3Bs7sQ7862qDTfjHSbN+gO+sncvaLfPif+82AWGuGd
 t9I+ghUwOYOT7Y/LWINO+BOKA6BE6LQJzgkN4HGQ=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:57:18 +0100 (CET)
X-EA-Auth: NrwAja8p2BK+6LI9Ii/pivUdpyvY/nGrhv7mMA45NanqYpesvib+3thQP5vaf662hzIUb3+gGYdU39zZwUyVqF389QgGlV61
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 125/159] tests/qtest: Exercise flash page-program wrapping
Date: Tue, 29 Dec 2026 22:56:16 +0100
Message-ID: <20261229215622.10048-6-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.12; envelope-from=philmd@mailo.com;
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

Aligned writes do not detect a model that advances into the following
page instead of wrapping the program address within the selected page.

Start the existing 256-byte board tests at the final word of a page.
Add final-byte starts to the shared geometry tests, covering 64-byte
EEPROM pages, fixed 512-byte Spansion pages at 20 MiB, and both FS-S
configurations. Keep aligned writes and verify the following page and
the low-address alias used by the four-byte address tests.

Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Tested-by: Cédric Le Goater <clg@kaod.org>
Message-ID: <20261209005639.2765223-11-bin.meng@processmission.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/qtest/aspeed-smc-utils.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index a8600884a485..13fcb99aea4f 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -364,6 +364,7 @@ static void test_write_page(const AspeedSMCTestData *test_data,
 {
     uint32_t my_page_addr = test_data->page_addr;
     uint32_t some_page_addr = my_page_addr + FLASH_PAGE_SIZE;
+    uint32_t start_addr = my_page_addr + FLASH_PAGE_SIZE - 4;
     uint32_t page[FLASH_PAGE_SIZE / 4];
     int i;
 
@@ -373,10 +374,11 @@ static void test_write_page(const AspeedSMCTestData *test_data,
     flash_writeb(test_data, 0, EN_4BYTE_ADDR);
     flash_writeb(test_data, 0, WREN);
     flash_writeb(test_data, 0, PP);
-    flash_writel(test_data, 0, make_be32(my_page_addr));
+    flash_writel(test_data, 0, make_be32(start_addr));
 
-    /* Fill the page with its own addresses */
-    for (i = 0; i < FLASH_PAGE_SIZE / 4; i++) {
+    /* Fill the page with its own addresses, wrapping at the page boundary */
+    flash_writel(test_data, 0, make_be32(start_addr));
+    for (i = 0; i < FLASH_PAGE_SIZE / 4 - 1; i++) {
         flash_writel(test_data, 0, make_be32(my_page_addr + i * 4));
     }
     spi_ctrl_stop_user(test_data);
@@ -412,7 +414,7 @@ static void flash_write_addr(const AspeedSMCTestData *data, uint32_t addr,
 void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
                                  uint32_t page_size, unsigned int addr_len)
 {
-    uint32_t offsets[] = { 0 };
+    uint32_t offsets[] = { 0, page_size - 1 };
 
     spi_conf(data, 1 << (CONF_ENABLE_W0 + data->cs));
     if (addr_len == 4) {
-- 
2.55.0




