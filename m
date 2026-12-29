Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C30E606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H592oq20
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidxq-0003Ln-1t; Tue, 29 Dec 2026 15:38:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidxN-0003BG-Lf
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:38:07 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidxM-0007H6-5A
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:38:05 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 78D1360CF6;
 Tue, 29 Dec 2026 20:38:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4C4A1F000D9;
 Tue, 29 Dec 2026 20:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798576683;
 bh=XFqgw8ru4Vewv4n/LiYQBkFRpU1AEY5Qi9mSoA54k74=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=H592oq20XNRq1YRYV/p9UfHqZbizgfnl3g1A83ELhzlu951rVewTeibJpflzmdCHe
 Fp0L8FTps6B9uh34XhXyX33Xgpn/lv1toNE7sNaKP+VPnGbJy1U4PVHff/PU0Uq6J9
 OG1ebmJTXJi1pdYDuf5Akk85JE2pb8BHPI2z01faSkxs1SarPCLj8eFsKzhSFJU7/Z
 6TSSBEXxQ6r/japfFYKS1mYi+Y5affeUCPhcVQUCyWEbxF62yOLXLyeQ+SkskXrO+J
 SBqx7yXCkvkO8zmiZUsv3VVJ/qQW4m1vfU6ZZHtqPRNFgHEOB6GbC9WSF3tL9aTpe6
 K8va+H+SEJozA==
From: Helge Deller <deller@kernel.org>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Darren Kenny <darren.kenny@oracle.com>,
 Laurent Vivier <lvivier@redhat.com>, Craig Lalley <mr_lalley@yahoo.com>,
 Jens von Bulow <jens@tnt.co.za>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 Helge Deller <deller@gmx.de>
Subject: [PULL 3/7] hw/scsi/lsi53c895a: Keep DFIFO in sync with DBC
Date: Tue, 29 Dec 2026 21:37:46 +0100
Message-ID: <20261229203750.48144-4-deller@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229203750.48144-1-deller@kernel.org>
References: <20261229203750.48144-1-deller@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=deller@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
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
Message-ID: <20261216214817.24679-3-deller@kernel.org>
[PMD: Split patch, reworded description]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@mailo.com>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/lsi53c895a.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index a61703b346..dc72e7ab31 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -555,6 +555,19 @@ static void lsi_bad_selection(LSIState *s, uint32_t id)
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
@@ -592,6 +605,7 @@ static void lsi_do_dma(LSIState *s, int out)
     s->csbc += count;
     s->dnad += count;
     s->dbc -= count;
+    lsi_sync_dfifo(s);
     if (p->dma_buf == NULL) {
         p->dma_buf = scsi_req_get_buf(req);
     }
@@ -1222,6 +1236,7 @@ again:
             s->dsp += 4;
             s->ia = s->dsp - 12;
         }
+        lsi_sync_dfifo(s);
         if ((s->sstat1 & PHASE_MASK) != ((insn >> 24) & 7)) {
             trace_lsi_execute_script_blockmove_badphase(
                     scsi_phase_name(s->sstat1),
@@ -1260,8 +1275,7 @@ again:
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
2.98.0


