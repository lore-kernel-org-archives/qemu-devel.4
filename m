Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7894B606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=Jq6meaoF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifBq-0005yu-Vo; Tue, 29 Dec 2026 16:57:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifBZ-0005t0-I8
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:56:54 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifBX-0002lz-AP
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:56:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798581405; bh=4AirkZTWjWF+Vk391tcaUK4ytnjqlWQDlp7ByKsEz0Y=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=Jq6meaoF0i7w9+J1Vt2AqCTK0B9SOOMdIMl05/a3Rbu1jpwpeRuvNcu6Boblv0y0s
 G6Jc/qEAsYkyz1RSpefQuw01Bpl82zu9AEsa9VcVjsSSYV8BZYA5aBW9QlhUNfXXAx
 U0DmZII69B3OWTqt4PKQNg4qVQueqeCzVO8nxZC8=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:56:45 +0100 (CET)
X-EA-Auth: 9+9Vi2lU6c40mnN6swPZM4q62/l+AlU1VtWWqniJ6/Q6Yi/CuDzy2NDkiYhCWiK9tfWyJjs9x8C2BzeRlMOWFBFTZXMV62yw
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 122/159] tests/qtest: Cover m25p80 programming geometries
Date: Tue, 29 Dec 2026 22:56:13 +0100
Message-ID: <20261229215622.10048-3-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Meng <bin.meng@processmission.com>

The board tests exercise 256-byte NOR pages but leave other programming
geometries and Byte Program commands uncovered.

Add a common flash fixture with representative cases for a 64-byte
EEPROM, a fixed 512-byte Spansion part, Atmel and SST byte-program
devices, and both FS-S page configurations. Check aligned writes and
the untouched following page. Exercise s25fl512s at 20 MiB with
four-byte addresses, and check its 24-bit alias for unintended writes.

Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Tested-by: Cédric Le Goater <clg@kaod.org>
Message-ID: <20261209005639.2765223-8-bin.meng@processmission.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/qtest/aspeed-smc-utils.h |  2 ++
 tests/qtest/aspeed-smc-utils.c | 66 ++++++++++++++++++++++++++++++++++
 tests/qtest/aspeed_smc-test.c  | 49 +++++++++++++++++++++++++
 3 files changed, 117 insertions(+)

diff --git a/tests/qtest/aspeed-smc-utils.h b/tests/qtest/aspeed-smc-utils.h
index e4f538e5794b..b61cf8ec56e4 100644
--- a/tests/qtest/aspeed-smc-utils.h
+++ b/tests/qtest/aspeed-smc-utils.h
@@ -76,6 +76,8 @@ void aspeed_smc_test_read_jedec(const void *data);
 void aspeed_smc_test_erase_sector(const void *data);
 void aspeed_smc_test_erase_all(const void *data);
 void aspeed_smc_test_write_page(const void *data);
+void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
+                                 uint32_t page_size, unsigned int addr_len);
 void aspeed_smc_test_read_page_mem(const void *data);
 void aspeed_smc_test_write_page_mem(const void *data);
 void aspeed_smc_test_read_status_reg(const void *data);
diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index 146332240d66..b71b1843f921 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -401,6 +401,72 @@ void aspeed_smc_test_write_page(const void *data)
     test_write_page(data, read_page);
 }
 
+static void flash_write_addr(const AspeedSMCTestData *data, uint32_t addr,
+                             unsigned int addr_len)
+{
+    for (int i = addr_len - 1; i >= 0; i--) {
+        flash_writeb(data, 0, addr >> (i * 8));
+    }
+}
+
+void aspeed_smc_test_page_program(const AspeedSMCTestData *data,
+                                 uint32_t page_size, unsigned int addr_len)
+{
+    uint32_t offsets[] = { 0 };
+
+    spi_conf(data, 1 << (CONF_ENABLE_W0 + data->cs));
+    if (addr_len == 4) {
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, EN_4BYTE_ADDR);
+        spi_ctrl_stop_user(data);
+    }
+
+    for (int test = 0; test < ARRAY_SIZE(offsets); test++) {
+        uint32_t addr = data->page_addr + test * page_size * 3;
+
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, WREN);
+        spi_ctrl_stop_user(data);
+
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, PP);
+        flash_write_addr(data, addr + offsets[test], addr_len);
+        for (uint32_t i = 0; i < page_size; i++) {
+            uint32_t offset = (offsets[test] + i) % page_size;
+
+            flash_writeb(data, 0, 0xa5 ^ offset);
+        }
+        if (page_size == 1) {
+            /* Extra bytes must not modify the byte or its neighbours */
+            flash_writeb(data, 0, 0);
+            flash_writeb(data, 0, 0);
+        }
+        spi_ctrl_stop_user(data);
+
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, READ);
+        flash_write_addr(data, addr, addr_len);
+        for (uint32_t i = 0; i < page_size; i++) {
+            g_assert_cmphex(flash_readb(data, 0), ==, (uint8_t)(0xa5 ^ i));
+        }
+        for (uint32_t i = 0; i < page_size; i++) {
+            g_assert_cmphex(flash_readb(data, 0), ==, 0xff);
+        }
+        spi_ctrl_stop_user(data);
+
+        if (addr_len == 4 && addr >= 0x1000000) {
+            /* Catch truncation to a 24-bit address */
+            spi_ctrl_start_user(data);
+            flash_writeb(data, 0, READ);
+            flash_write_addr(data, addr & 0xffffff, addr_len);
+            for (uint32_t i = 0; i < page_size; i++) {
+                g_assert_cmphex(flash_readb(data, 0), ==, 0xff);
+            }
+            spi_ctrl_stop_user(data);
+        }
+    }
+}
+
 static void test_read_page_mem(const AspeedSMCTestData *test_data,
                                read_page_mem_fn reader)
 {
diff --git a/tests/qtest/aspeed_smc-test.c b/tests/qtest/aspeed_smc-test.c
index 34010e283f25..b5ba981440a3 100644
--- a/tests/qtest/aspeed_smc-test.c
+++ b/tests/qtest/aspeed_smc-test.c
@@ -296,8 +296,49 @@ static void test_ast1040_evb(AspeedSMCTestData *data)
                         data, aspeed_smc_test_write_page_qor);
 }
 
+static void init_flash(AspeedSMCTestData *data, const char *model,
+                       uint32_t page_addr, const char *options)
+{
+    *data = (AspeedSMCTestData) {
+        .flash_base = 0x20000000,
+        .spi_base = 0x1E620000,
+        .page_addr = page_addr,
+    };
+    data->s = qtest_initf("-machine ast2500-evb,fmc-model=%s %s", model,
+                         options ?: "");
+}
+
+typedef struct FlashPageTestData {
+    const char *model;
+    uint32_t page_size;
+    unsigned int addr_len;
+    uint32_t page_addr;
+    const char *options;
+} FlashPageTestData;
+
+static void test_flash_page_program(const void *opaque)
+{
+    const FlashPageTestData *test = opaque;
+    AspeedSMCTestData data;
+
+    init_flash(&data, test->model, test->page_addr, test->options);
+    aspeed_smc_test_page_program(&data, test->page_size, test->addr_len);
+    qtest_quit(data.s);
+}
+
 int main(int argc, char **argv)
 {
+    static const FlashPageTestData page_program_models[] = {
+        /* Exercise four-byte addressing at 20 MiB */
+        { "s25fl512s", 512, 4, 0x1400000, NULL },
+        { "at25128a-nonjedec", 64, 2, 0x1000, NULL },
+        { "at26f004", 1, 3, 0x1000, NULL },
+        { "sst25vf040b", 1, 3, 0x1000, NULL },
+        { "s25fs512s", 256, 3, 0x1000,
+          "-global s25fs512s.spansion-cr3nv=0x2" },
+        { "s25fs512s", 512, 3, 0x1000,
+          "-global s25fs512s.spansion-cr3nv=0x12" },
+    };
     AspeedSMCTestData palmetto_data;
     AspeedSMCTestData ast2500_evb_data;
     AspeedSMCTestData ast2600_evb_data;
@@ -312,6 +353,14 @@ int main(int argc, char **argv)
     test_ast2600_evb(&ast2600_evb_data);
     test_ast1030_evb(&ast1030_evb_data);
     test_ast1040_evb(&ast1040_evb_data);
+
+    for (int i = 0; i < ARRAY_SIZE(page_program_models); i++) {
+        const FlashPageTestData *test = &page_program_models[i];
+        g_autofree char *path = g_strdup_printf("/m25p80/%s/page-program-%u",
+                                               test->model, test->page_size);
+
+        qtest_add_data_func(path, test, test_flash_page_program);
+    }
     ret = g_test_run();
 
     qtest_quit(palmetto_data.s);
-- 
2.55.0




