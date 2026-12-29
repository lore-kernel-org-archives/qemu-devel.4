Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E952F606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:57:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=YpcIKhmL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xig7N-0005xC-71; Tue, 29 Dec 2026 17:56:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig7D-0005ua-Dg
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:56:23 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xig7B-00068W-Pn
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:56:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798584980; bh=FGB3tqoinmhKFlguMbvjTsA9SKbwOqMOjaVh5XdA4lc=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=YpcIKhmLV8soBiegqRIPC7ZYMkS4yS5M/VncvvMDaQqRIxhdRHRcUbuv3oLOW9k1E
 fInpeS2frybhLZTATffa9+pXfwnWTWm6eDWkIC7c1SdMYpW63gBiZS/wR/adKJ5GxS
 csJPlsXgaFB5EB8v/vpk+Y3RvtUmbhXaQTvrGQYA=
Received: by be1-4.in.mailobj.net [192.168.91.14] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:56:20 +0100 (CET)
X-EA-Auth: pKYA3n3PfkiHUFkUfqpbHVeOTrGCPWfG3rJseqoMrovfY/jaJaTLw3iV66ck+9nVyGJeZYj+j7Ihk5RPzIE4sPJKGHqLtLFL
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 152/159] hw/scsi/lsi53c895a: Factor out
 lsi_reset_operating_registers()
Date: Tue, 29 Dec 2026 23:55:46 +0100
Message-ID: <20261229225555.29645-3-philmd@mailo.com>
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

From: Craig Lalley <mr_lalley@yahoo.com>

Move the register reset code to its own function, so a software
reset can use it without going through lsi_soft_reset().

No functional change.

Reported-by: Jens von Bulow <jens@tnt.co.za>
Signed-off-by: Craig Lalley <mr_lalley@yahoo.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Message-ID: <20261216214817.24679-3-deller@kernel.org>
[PMD: Split patch, reworded description]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Message-ID: <20261221140639.16586-2-philmd@mailo.com>
---
 hw/scsi/lsi53c895a.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/hw/scsi/lsi53c895a.c b/hw/scsi/lsi53c895a.c
index c0b4fe176c06..1702d3daff5f 100644
--- a/hw/scsi/lsi53c895a.c
+++ b/hw/scsi/lsi53c895a.c
@@ -271,9 +271,13 @@ static lsi_request *get_pending_req(LSIState *s)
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
@@ -340,9 +344,15 @@ static void lsi_soft_reset(LSIState *s)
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
2.55.0




