Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D0D9606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=J3w/JgLL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifBw-0006Gs-3u; Tue, 29 Dec 2026 16:57:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifBu-0006Dz-QX
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:57:10 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifBt-0007jQ-6C
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:57:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798581427; bh=paC9ZHK3pp4DMyR+RSIXsfrtxg6rsCvh8MQg0EQagFE=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=J3w/JgLLW+Uk6U64WoMOAwZbGhEhmpcUR+xGvZvCGMUmMoIKeQ1WTrxrnUE5UDg5x
 Qw7llQ31N38UNJF6KA1CqXJtym3YQVstR+1CFkjk4pmsDDN3/e89lRGZlbbX3YxE5j
 HDaN2Qdwas9UjyV9yhfaV++WplXZAXA8Umvh0zpc=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:57:07 +0100 (CET)
X-EA-Auth: rkGHGiKnLAEUXfdr8cpu26acviQyH5LgUDcRuPVMja/5pGUmowlqbuohy/DyBbv0L7+Huba+2oGExx1wEjQceeResmnHpCdo
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 124/159] hw/block: m25p80: Wrap page program writes within the
 page
Date: Tue, 29 Dec 2026 22:56:15 +0100
Message-ID: <20261229215622.10048-5-philmd@mailo.com>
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

A page program command only increments the address within the current
page. The model instead advances into the next page, so a transfer
crossing a page boundary corrupts data outside the selected page.

Wrap the offset using the device's fixed or configured page size while
preserving the page address.

Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
Tested-by: Cédric Le Goater <clg@kaod.org>
Message-ID: <20261209005639.2765223-10-bin.meng@processmission.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/block/m25p80.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index e188a2c22a0d..7ba2cf61d52d 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -1659,10 +1659,13 @@ static uint32_t m25p80_transfer8(SSIPeripheral *ss, uint32_t tx)
         }
         trace_m25p80_page_program(s, s->cur_addr, (uint8_t)tx);
         flash_write8(s, s->cur_addr, (uint8_t)tx);
-        if (s->cmd_in_progress != AAI_WP && page_size == 1) {
+        if (s->cmd_in_progress == AAI_WP) {
+            s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+        } else if (page_size == 1) {
             s->state = STATE_IGNORING_DATA;
         } else {
-            s->cur_addr = (s->cur_addr + 1) & (s->size - 1);
+            s->cur_addr = (s->cur_addr & ~(page_size - 1)) |
+                         ((s->cur_addr + 1) & (page_size - 1));
         }
 
         if (get_man(s) == MAN_SST && s->aai_enable && s->cur_addr == 0) {
-- 
2.55.0




