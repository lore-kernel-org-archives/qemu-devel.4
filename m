Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0817F606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=WqWLr+mO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifBN-0005jT-BC; Tue, 29 Dec 2026 16:56:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifBE-0005gL-4g
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:56:29 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifBB-0006L7-SJ
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:56:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798581383; bh=zFkk7uFYXn1PGcnkXQjvEAonmfBd2DtyDm0weHUE/Kg=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=WqWLr+mObDUMMcnysm+f8xTyxQgEmjyrz/RTyokQ6NwGuAe/FPE3WfdsMFQvRcPY/
 NEZNltNn+/5EzNS9h1aKM1ybjPeN8E2TX17+LqhBW7VVJtbc/e/DACsiu7R78L6+V1
 6B9JujVk6exrG81xqwbbglZI2b82gENNK07o3p0g=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:56:23 +0100 (CET)
X-EA-Auth: rQQzkV5+ouI22TzvuYsOooetSuOBhWb1drLAbn+zGfTzx1wqDkgIqUkNMK5sZdoUJk3f+9EB6rIPrE8khXr7OBcEDjqSUm4O
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 120/159] hw/block: m25p80: Limit Byte Program commands to one
 byte
Date: Tue, 29 Dec 2026 22:56:11 +0100
Message-ID: <20261229215622.10048-1-philmd@mailo.com>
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

AT26F004 and the supported SST25 devices program one byte with opcode
0x02. Treating them as 256-byte page devices writes additional payload
into neighbouring bytes.

Set their program unit to one byte and ignore remaining payload until
chip select is released. This follows AT26F004's specified behaviour.

Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
Tested-by: Cédric Le Goater <clg@kaod.org>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Message-ID: <20261209005639.2765223-6-bin.meng@processmission.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/block/m25p80.c | 43 +++++++++++++++++++++++++++++++------------
 1 file changed, 31 insertions(+), 12 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 26f8ddb99e85..4918af001581 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -184,7 +184,8 @@ static const FlashPartInfo known_devices[] = {
     { INFO("at25df321a",  0x1f4701,      0,  64 << 10,  64, ER_4K) },
     { INFO("at25df641",   0x1f4800,      0,  64 << 10, 128, ER_4K) },
 
-    { INFO("at26f004",    0x1f0400,      0,  64 << 10,   8, ER_4K) },
+    { INFO("at26f004",    0x1f0400,      0,  64 << 10,   8, ER_4K),
+      .page_size = 1 },
     { INFO("at26df081a",  0x1f4501,      0,  64 << 10,  16, ER_4K) },
     { INFO("at26df161a",  0x1f4601,      0,  64 << 10,  32, ER_4K) },
     { INFO("at26df321",   0x1f4700,      0,  64 << 10,  64, ER_4K) },
@@ -316,15 +317,24 @@ static const FlashPartInfo known_devices[] = {
     { INFO6("s70fs01gs",    0x010221, 0x4d0081, 256 << 10, 512, 0) },
 
     /* SST -- large erase sizes are "overlays", "sectors" are 4<< 10 */
-    { INFO("sst25vf040b", 0xbf258d,      0,  64 << 10,   8, ER_4K) },
-    { INFO("sst25vf080b", 0xbf258e,      0,  64 << 10,  16, ER_4K) },
-    { INFO("sst25vf016b", 0xbf2541,      0,  64 << 10,  32, ER_4K) },
-    { INFO("sst25vf032b", 0xbf254a,      0,  64 << 10,  64, ER_4K) },
-    { INFO("sst25wf512",  0xbf2501,      0,  64 << 10,   1, ER_4K) },
-    { INFO("sst25wf010",  0xbf2502,      0,  64 << 10,   2, ER_4K) },
-    { INFO("sst25wf020",  0xbf2503,      0,  64 << 10,   4, ER_4K) },
-    { INFO("sst25wf040",  0xbf2504,      0,  64 << 10,   8, ER_4K) },
-    { INFO("sst25wf080",  0xbf2505,      0,  64 << 10,  16, ER_4K) },
+    { INFO("sst25vf040b", 0xbf258d,      0,  64 << 10,   8, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25vf080b", 0xbf258e,      0,  64 << 10,  16, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25vf016b", 0xbf2541,      0,  64 << 10,  32, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25vf032b", 0xbf254a,      0,  64 << 10,  64, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf512",  0xbf2501,      0,  64 << 10,   1, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf010",  0xbf2502,      0,  64 << 10,   2, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf020",  0xbf2503,      0,  64 << 10,   4, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf040",  0xbf2504,      0,  64 << 10,   8, ER_4K),
+      .page_size = 1 },
+    { INFO("sst25wf080",  0xbf2505,      0,  64 << 10,  16, ER_4K),
+      .page_size = 1 },
 
     /* ST Microelectronics -- newer production may have feature updates */
     { INFO("m25p05",      0x202010,      0,  32 << 10,   2, 0) },
@@ -467,6 +477,7 @@ typedef enum {
     STATE_COLLECTING_VAR_LEN_DATA,
     STATE_READING_DATA,
     STATE_READING_SFDP,
+    STATE_IGNORING_DATA,
 } CMDState;
 
 typedef enum {
@@ -1611,7 +1622,8 @@ static int m25p80_cs(SSIPeripheral *ss, bool select)
             complete_collecting_data(s);
         }
         /* Deassert WEL at the end of a non-AAI page program */
-        if (s->state == STATE_PAGE_PROGRAM && !s->aai_enable) {
+        if ((s->state == STATE_PAGE_PROGRAM ||
+             s->state == STATE_IGNORING_DATA) && !s->aai_enable) {
             s->write_enable = false;
         }
         s->len = 0;
@@ -1639,7 +1651,11 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
     case STATE_PAGE_PROGRAM:
         trace_m25p80_page_program(s, s->cur_addr, (uint8_t)tx);
         flash_write8(s, s->cur_addr, (uint8_t)tx);
-        s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+        if (s->cmd_in_progress != AAI_WP && s->pi->page_size == 1) {
+            s->state = STATE_IGNORING_DATA;
+        } else {
+            s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+        }
 
         if (get_man(s) == MAN_SST && s->aai_enable && s->cur_addr == 0) {
             /*
@@ -1709,6 +1725,9 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
         s->cur_addr = (s->cur_addr + 1) & (M25P80_SFDP_MAX_SIZE - 1);
         break;
 
+    case STATE_IGNORING_DATA:
+        break;
+
     default:
     case STATE_IDLE:
         decode_new_cmd(s, (uint8_t)tx);
-- 
2.55.0




