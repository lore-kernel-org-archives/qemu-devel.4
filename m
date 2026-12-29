Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EFE606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=OzfXMvu3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifso-0007Ao-V7; Tue, 29 Dec 2026 17:41:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifsi-00076A-5m
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:41:24 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifsb-0004VU-60
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:41:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798584074; bh=/7XrcyuX9uPbI9pkMBIyhNGvWTCZKwJF6uE7frIoQXk=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=OzfXMvu3AjhGk0GxNbTGGOADSGwyb7XFoN6oC/4yq9eXoE1Ok8+qsfwhqG8M3gSXs
 RfgWCAbdUtQYy8ch+pmXxwrvUfaujajweDDzP3dYSZW+32S7dXmzduEo9cji0MyUI1
 bxoLcYv9jsfHxHe/VLiZhB7+3EwrV0cz4zVnb6eE=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:41:14 +0100 (CET)
X-EA-Auth: XGk6evQPwrCZYySeR3mTP2jvKoRn99jiffH7JAmEaOvsAyTeRCMh5Sx2waCtsgwX9UrF8Qfp03ob7Fg8ogi9rzU9WSZkgo0Y
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 148/159] hw/i2c/designware: Implement Rx FIFO Not-Empty
Date: Tue, 29 Dec 2026 23:39:41 +0100
Message-ID: <20261229223945.22596-9-philmd@mailo.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
References: <20261229145532.53540-1-philmd@mailo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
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

From: Joel Stanley <joel@jms.id.au>

The IC_STATUS register has a RFNE bit that was not implemented.

U-Boot's driver for this hardware polls the bit to know when a byte has
been received. Without it the driver fails to read the incoming byte
from the FIFO and times out.

The bit is cleared if the FIFO is empty after popping, and set after a
byte is pushed. Both of these only happen once in the driver.

Fixes: 8dd2e138bec7 ("hw/i2c: Add DesignWare I2C Controller")
Signed-off-by: Joel Stanley <joel@jms.id.au>
Reviewed-by: Portia Stephens <portias@oss.tenstorrent.com>
Tested-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Message-ID: <20261209021026.11731-3-joel@jms.id.au>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/i2c/designware_i2c.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/hw/i2c/designware_i2c.c b/hw/i2c/designware_i2c.c
index 4aa4e01d327d..efca0bf59f72 100644
--- a/hw/i2c/designware_i2c.c
+++ b/hw/i2c/designware_i2c.c
@@ -192,7 +192,12 @@ static uint64_t dw_ic_data_cmd_reg_post_read(RegisterInfo *reg, uint64_t value)
         dw_i2c_update_irq(s);
     }
 
-    return fifo8_pop(&s->rx_fifo);
+    value = fifo8_pop(&s->rx_fifo);
+    if (fifo8_is_empty(&s->rx_fifo)) {
+        s->regs[R_DW_IC_STATUS] &= ~R_DW_IC_STATUS_RFNE_MASK;
+    }
+
+    return value;
 }
 
 static uint64_t dw_ic_clr_intr_reg_post_read(RegisterInfo *reg, uint64_t value)
@@ -299,6 +304,7 @@ static void dw_i2c_reset_to_idle(DesignWareI2CState *s)
     s->regs[R_DW_IC_RAW_INTR_STAT] &= ~DW_IC_INTR_RX_OVER_MASK;
     s->regs[R_DW_IC_RXFLR] = 0;
     fifo8_reset(&s->rx_fifo);
+    s->regs[R_DW_IC_STATUS] &= ~R_DW_IC_STATUS_RFNE_MASK;
     s->regs[R_DW_IC_STATUS] &= ~R_DW_IC_STATUS_ACTIVITY_MASK;
     s->status = DW_I2C_STATUS_IDLE;
     dw_i2c_update_irq(s);
@@ -383,6 +389,7 @@ static void dw_ic_data_cmd_reg_post_write(RegisterInfo *reg, uint64_t value)
         if (!fifo8_is_full(&s->rx_fifo)) {
             fifo8_push(&s->rx_fifo, i2c_recv(s->bus));
             s->regs[R_DW_IC_RXFLR]++;
+            s->regs[R_DW_IC_STATUS] |= R_DW_IC_STATUS_RFNE_MASK;
         } else {
             s->regs[R_DW_IC_RAW_INTR_STAT] |= DW_IC_INTR_RX_OVER_MASK;
             dw_i2c_update_irq(s);
-- 
2.55.0




