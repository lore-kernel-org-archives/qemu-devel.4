Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB62606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=Wl343arw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xig7c-00060p-FR; Tue, 29 Dec 2026 17:56:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig7a-000606-6u
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:56:46 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig7Y-00018X-Gb
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:56:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798585002; bh=WaJugTzt5jFRyo+WdX79qKZQNdtj+g/fm7FZEp3XW1U=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=Wl343arwSUw8X34gqX/lLhRoGlCu2/vD+mlvR643Lvp/bW3ArvPxJpOVtR2LUsLsS
 ajMAQq/JKMo6RtrvgC5Io4i3VtJNZk3LTjiA/kfNDYgJ8Nd2wAW0LuE83yKb0n9QHl
 fMp6PA2mWSQQITC5Cd0vSl/K3Jkx48rtGrHd0X98=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:56:42 +0100 (CET)
X-EA-Auth: zLHAbHw5Xv7x0IVfAEM10qhs61qEQ0roR594PJEiRmDTXBe4+cJW82QP1Yu02eeWYVoR4CPrgZCxVJgXJcwXNEtwFoYwpcbe
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 154/159] hw/scsi/lsi53c895a: Keep DFIFO in sync with DBC
Date: Tue, 29 Dec 2026 23:55:48 +0100
Message-ID: <20261229225555.29645-5-philmd@mailo.com>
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

From: Craig Lalley <mr_lalley@yahoo.com>

Drivers compute (DFIFO - DBC) & 0x3ff to get the number of bytes
left in the DMA FIFO, which this model does not have. DFIFO and
CTEST5[1:0] were only updated after the phase check, so a phase
mismatch left them stale. Update them on each DBC load and in
lsi_do_dma().

Fixes: 7d8406be69ce ("PCI SCSI HBA emulation.")
Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Message-ID: <20261216214817.24679-3-deller@kernel.org>
[PMD: Split patch, reworded description]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261221140639.16586-4-philmd@mailo.com>
---
 hw/scsi/lsi53c895a.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index 9d1761973e41..ba120b16b37e 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -556,6 +556,19 @@ static void lsi_bad_selection(LSIState *s, uint32_t id)
     lsi_disconnect(s);
 }
 
+/*
+ * This model has no DMA FIFO, so keep DFIFO and CTEST5[1:0] equal to the
+ * low 10 bits of DBC whenever a guest can observe them. Per the LSI53C895A
+ * Technical Manual (DFIFO 0x20), "(DFIFO - DBC) & 0x3ff" reports residual
+ * bytes remaining in the DMA FIFO; keeping them synchronized ensures a
+ * phase-mismatch handler never reads stale bytes from an earlier transfer.
+ */
+static void lsi_sync_dfifo(LSIState *s)
+{
+    s->dfifo = s->dbc & 0xff;
+    s->ctest5 = (s->ctest5 & 0xfc) | ((s->dbc >> 8) & 3);
+}
+
 /* Initiate a SCSI layer data transfer.  */
 static void lsi_do_dma(LSIState *s, int out)
 {
@@ -593,6 +606,7 @@ static void lsi_do_dma(LSIState *s, int out)
     s->csbc += count;
     s->dnad += count;
     s->dbc -= count;
+    lsi_sync_dfifo(s);
     if (p->dma_buf == NULL) {
         p->dma_buf = scsi_req_get_buf(req);
     }
@@ -1223,6 +1237,7 @@ again:
             s->dsp += 4;
             s->ia = s->dsp - 12;
         }
+        lsi_sync_dfifo(s);
         if ((s->sstat1 & PHASE_MASK) != ((insn >> 24) & 7)) {
             trace_lsi_execute_script_blockmove_badphase(
                     scsi_phase_name(s->sstat1),
@@ -1261,8 +1276,7 @@ again:
             qemu_log_mask(LOG_UNIMP, "lsi_scsi: Unimplemented phase %s\n",
                           scsi_phase_name(s->sstat1));
         }
-        s->dfifo = s->dbc & 0xff;
-        s->ctest5 = (s->ctest5 & 0xfc) | ((s->dbc >> 8) & 3);
+        lsi_sync_dfifo(s);
         s->sbc = s->dbc;
         s->rbc -= s->dbc;
         s->ua = addr + s->dbc;
-- 
2.55.0




