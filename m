Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F4F606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kx+qtUVB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidxr-0003Na-3R; Tue, 29 Dec 2026 15:38:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidxJ-00039u-Gh
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:38:01 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@kernel.org>) id 1xidxH-0006ph-S8
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:38:01 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CF7C460F12;
 Tue, 29 Dec 2026 20:37:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2721A1F000D9;
 Tue, 29 Dec 2026 20:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798576677;
 bh=JGq6SQtd3LpvXU6Mw9MyFFwPW0Kj1WEkc8Iq/bplDSs=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=kx+qtUVBXefwlg8EPPWzTWitu/SwGv0zo9dQQQD0SyvtY79X6y1UfSvnkyT/LjjyQ
 nxJREcdz/y5kHEO8iIPrrypyP8+/poIJcPgU976zHIb5ZZv+H6iNDesJzv4FFMMdW3
 EWyH3TPTxfSggsKr7zbQPkFXAU81fjpoO5Pwq3/+JnK/5AfNNeIyzxPbw7LosOhaKt
 ZOtm7WSO4ey/01qlsmT1NXupOfXd7XqyPrKRjdaWI11/SVw5UBgcGxtkbp3a6OgEbn
 IozeKHXPlFkNZtJDzJfCBYMuaocAbD0MWdi5d9KGEPJzukNmSy6BgKwdFtnTT0PIl8
 fan2O5jTTLzvg==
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
Subject: [PULL 1/7] hw/scsi/lsi53c895a: Factor out
 lsi_reset_operating_registers()
Date: Tue, 29 Dec 2026 21:37:44 +0100
Message-ID: <20261229203750.48144-2-deller@kernel.org>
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

Move the register reset code to its own function, so a software
reset can use it without going through lsi_soft_reset().

No functional change.

Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@mailo.com>
Signed-off-by: Helge Deller <deller@gmx.de>
---
 hw/scsi/lsi53c895a.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index 2a7c6e9c8d..ebc83cc60d 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -270,9 +270,13 @@ static lsi_request *get_pending_req(LSIState *s)
     return NULL;
 }
 
-static void lsi_soft_reset(LSIState *s)
+/*
+ * Reset the controller's own operating registers and sequencer state to
+ * their defaults without touching PCI configuration space, the SCSI bus,
+ * or attached SCSI devices.
+ */
+static void lsi_reset_operating_registers(LSIState *s)
 {
-    trace_lsi_reset();
     s->carry = 0;
 
     s->msg_action = LSI_MSG_ACTION_COMMAND;
@@ -339,9 +343,15 @@ static void lsi_soft_reset(LSIState *s)
     s->sbc = 0;
     s->csbc = 0;
     s->sbr = 0;
+    timer_del(s->scripts_timer);
+}
+
+static void lsi_soft_reset(LSIState *s)
+{
+    trace_lsi_reset();
+    lsi_reset_operating_registers(s);
     assert(QTAILQ_EMPTY(&s->queue));
     assert(!s->current);
-    timer_del(s->scripts_timer);
 }
 
 static int lsi_dma_40bit(LSIState *s)
-- 
2.98.0


