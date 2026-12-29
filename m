Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AC6606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=AYvXjSYM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifBj-0005v7-By; Tue, 29 Dec 2026 16:57:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifBO-0005lc-E9
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:56:39 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifBM-0000T5-ME
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:56:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798581394; bh=KuSCoSImh4lePOpSofVHkxPiuy9gyE2Pu3HxLNufqcY=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=AYvXjSYMuRf7tiQxbpV4l05W/DeSSgBuWz6WI7esEWoV3LTUsRs1XMjO5FjCj8mUD
 QbvZET2BDUbGVTGOgZUrAVWYe/TKl8uX4eLG2f74AGDmtyXJIvCJF1i3ZvjBVi9V2x
 5SOgY4GW0v+T0vvf+2897OL1ilqz02XK3JPTySVg=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:56:34 +0100 (CET)
X-EA-Auth: p4XiEr8Aoo4nvneg0ug3vF+yidBCjFSck/sAuzWIgr+6bVWLvruQCMByjECeN5/6BHQa6KNu5+JfW0QdMvzQWkpDAR4tHD1y
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 121/159] hw/block: m25p80: Derive FS-S page sizes from reset
 configuration
Date: Tue, 29 Dec 2026 22:56:12 +0100
Message-ID: <20261229215622.10048-2-philmd@mailo.com>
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

S25FS512S and S70FS01GS select a 256-byte or 512-byte programming page
with configuration register bit 4. The model exposes the reset setting
through spansion-cr3nv but does not derive the selected page size.

Identify these entries and calculate their active programming geometry.

Fixes: dadb2f9078f6 ("m25p80: New flash devices.")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
Tested-by: Cédric Le Goater <clg@kaod.org>
Message-ID: <20261209005639.2765223-7-bin.meng@processmission.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/block/m25p80.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 4918af001581..e188a2c22a0d 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -51,6 +51,7 @@ enum spi_flash_option_flags {
     EEPROM                 = BIT(2),
     HAS_SR_TB              = BIT(3),
     HAS_SR_BP3_BIT6        = BIT(4),
+    HAS_PAGE_SIZE_CFG      = BIT(5),
 };
 
 typedef struct FlashPartInfo {
@@ -313,8 +314,10 @@ static const FlashPartInfo known_devices[] = {
     { INFO("s25fl064k",   0xef4017,      0,  64 << 10, 128, ER_4K | ER_32K) },
 
     /* Spansion --  boot sectors support  */
-    { INFO6("s25fs512s",    0x010220, 0x4d0081, 256 << 10, 256, 0) },
-    { INFO6("s70fs01gs",    0x010221, 0x4d0081, 256 << 10, 512, 0) },
+    { INFO6("s25fs512s",    0x010220, 0x4d0081, 256 << 10, 256,
+            HAS_PAGE_SIZE_CFG) },
+    { INFO6("s70fs01gs",    0x010221, 0x4d0081, 256 << 10, 512,
+            HAS_PAGE_SIZE_CFG) },
 
     /* SST -- large erase sizes are "overlays", "sectors" are 4<< 10 */
     { INFO("sst25vf040b", 0xbf258d,      0,  64 << 10,   8, ER_4K),
@@ -1648,10 +1651,15 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
 
     switch (s->state) {
 
-    case STATE_PAGE_PROGRAM:
+    case STATE_PAGE_PROGRAM: {
+        uint32_t page_size = s->pi->page_size;
+
+        if (s->pi->flags & HAS_PAGE_SIZE_CFG) {
+            page_size <<= extract32(s->spansion_cr3nv, 4, 1);
+        }
         trace_m25p80_page_program(s, s->cur_addr, (uint8_t)tx);
         flash_write8(s, s->cur_addr, (uint8_t)tx);
-        if (s->cmd_in_progress != AAI_WP && s->pi->page_size == 1) {
+        if (s->cmd_in_progress != AAI_WP && page_size == 1) {
             s->state = STATE_IGNORING_DATA;
         } else {
             s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
@@ -1668,6 +1676,7 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
         }
 
         break;
+    }
 
     case STATE_READ:
         r = s->storage[s->cur_addr];
-- 
2.55.0




