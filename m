Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB2F606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=YlJSz6Rc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifBt-0006Bf-Po; Tue, 29 Dec 2026 16:57:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifBj-0005xf-Ug
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:57:01 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifBi-0005Ck-3G
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:56:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798581416; bh=b+6c+TG6NmVLva8oev0kgEGpcl4DXe1ltVRn72yMEs0=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=YlJSz6Rc1j0LB0EsBh6JMYboyzae1Z43Rl+on0GnYOAwf00uvbGxUrn1K1u9pAcd+
 wXQWxcOAf/KdA6P2eRPxJtZjg4pTO7g7H0zKcI2i/0I9X7fqxg+o7KyPButzdWZIPs
 MKAX/p05CAsMZAnrGC8QdmfDX8L7aAr8LQJ/Q7p8=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:56:56 +0100 (CET)
X-EA-Auth: rgNQ5zT58vfeKoSmrMA4yXVx+7Nj7vss7yz6vUt13/KSHHulHOBMsWrdQdH/blEqIAySGc1YCwzriPIcLRATkOlXR8lb5LsQ
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 123/159] tests/qtest: Cover SST AAI word programming
Date: Tue, 29 Dec 2026 22:56:14 +0100
Message-ID: <20261229215622.10048-4-philmd@mailo.com>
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

AAI programs a word at a time and retains the next address between
transactions. Changes to ordinary page or byte programming must not
alter this sequential behaviour.

Add a standalone case for sst25vf040b. Program two consecutive words
across a 256-byte boundary, exit AAI mode, and verify the data and
adjacent bytes.

Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Tested-by: Cédric Le Goater <clg@kaod.org>
Message-ID: <20261209005639.2765223-9-bin.meng@processmission.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/qtest/aspeed-smc-utils.h |  2 ++
 tests/qtest/aspeed-smc-utils.c | 35 ++++++++++++++++++++++++++++++++++
 tests/qtest/aspeed_smc-test.c  | 10 ++++++++++
 3 files changed, 47 insertions(+)

diff --git a/tests/qtest/aspeed-smc-utils.h b/tests/qtest/aspeed-smc-utils.h
index b61cf8ec56e4..4897aa0aa39a 100644
--- a/tests/qtest/aspeed-smc-utils.h
+++ b/tests/qtest/aspeed-smc-utils.h
@@ -49,6 +49,7 @@ enum {
     DOR = 0x3b,
     QOR = 0x6b,
     PP = 0x02,
+    AAI_WP = 0xad,
     WRSR = 0x1,
     WREN = 0x6,
     SRWD = 0x80,
@@ -78,6 +79,7 @@ void aspeed_smc_test_erase_all(const void *data);
 void aspeed_smc_test_write_page(const void *data);
 void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
                                  uint32_t page_size, unsigned int addr_len);
+void aspeed_smc_test_aai_program(const AspeedSMCTestData *data);
 void aspeed_smc_test_read_page_mem(const void *data);
 void aspeed_smc_test_write_page_mem(const void *data);
 void aspeed_smc_test_read_status_reg(const void *data);
diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index b71b1843f921..a8600884a485 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -467,6 +467,41 @@ void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
     }
 }
 
+void aspeed_smc_test_aai_program(const AspeedSMCTestData *data)
+{
+    const uint8_t expected[] = { 0xff, 0x12, 0x34, 0x56, 0x78, 0xff };
+    uint32_t addr = data->page_addr + 0xfe;
+
+    spi_conf(data, 1 << (CONF_ENABLE_W0 + data->cs));
+
+    spi_ctrl_start_user(data);
+    flash_writeb(data, 0, WREN);
+    spi_ctrl_stop_user(data);
+
+    for (int word = 0; word < 2; word++) {
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, AAI_WP);
+        if (word == 0) {
+            flash_write_addr(data, addr, 3);
+        }
+        flash_writeb(data, 0, expected[1 + word * 2]);
+        flash_writeb(data, 0, expected[2 + word * 2]);
+        spi_ctrl_stop_user(data);
+    }
+
+    spi_ctrl_start_user(data);
+    flash_writeb(data, 0, WRDI);
+    spi_ctrl_stop_user(data);
+
+    spi_ctrl_start_user(data);
+    flash_writeb(data, 0, READ);
+    flash_write_addr(data, addr - 1, 3);
+    for (int i = 0; i < ARRAY_SIZE(expected); i++) {
+        g_assert_cmphex(flash_readb(data, 0), ==, expected[i]);
+    }
+    spi_ctrl_stop_user(data);
+}
+
 static void test_read_page_mem(const AspeedSMCTestData *test_data,
                                read_page_mem_fn reader)
 {
diff --git a/tests/qtest/aspeed_smc-test.c b/tests/qtest/aspeed_smc-test.c
index b5ba981440a3..22ae7128b283 100644
--- a/tests/qtest/aspeed_smc-test.c
+++ b/tests/qtest/aspeed_smc-test.c
@@ -308,6 +308,15 @@ static void init_flash(AspeedSMCTestData *data, const char *model,
                          options ?: "");
 }
 
+static void test_flash_aai(void)
+{
+    AspeedSMCTestData data;
+
+    init_flash(&data, "sst25vf040b", 0x1000, NULL);
+    aspeed_smc_test_aai_program(&data);
+    qtest_quit(data.s);
+}
+
 typedef struct FlashPageTestData {
     const char *model;
     uint32_t page_size;
@@ -354,6 +363,7 @@ int main(int argc, char **argv)
     test_ast1030_evb(&ast1030_evb_data);
     test_ast1040_evb(&ast1040_evb_data);
 
+    qtest_add_func("/m25p80/sst25vf040b/aai", test_flash_aai);
     for (int i = 0; i < ARRAY_SIZE(page_program_models); i++) {
         const FlashPageTestData *test = &page_program_models[i];
         g_autofree char *path = g_strdup_printf("/m25p80/%s/page-program-%u",
-- 
2.55.0




