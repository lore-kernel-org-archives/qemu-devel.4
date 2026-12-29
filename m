Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D8B606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=duusF7ku
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYgH-00029x-Lh; Tue, 29 Dec 2026 10:00:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYfw-0001fO-QM
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 09:59:51 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYft-0002Ja-LU
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 09:59:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556378; bh=Anddd3ei+vD4zjsKENvPke3kJ6r2j1xSrROOeJ3Vqas=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=duusF7kufJ8ObVZb4/MsNWyHO7f1W0wI/vz+W0tLo3HC4l8WFjwPGhJIJhxFJcVmq
 pd2IhhefKY8nHxklX/0UVr69eHqNdSeih98UMBE2oyv+2abMH1mxA+PLWTqxTYMpvp
 YVO8L1V4zbCNs1muilKDmMf+j6C+YfqHwmI35mPg=
Received: by be1-6.in.mailobj.net [192.168.91.16] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 15:59:38 +0100 (CET)
X-EA-Auth: ztb4mvks9ZsKOQ92RQ6N+iiISVHURsX26FfVLjH1b1DlPD97ngQEbNXbpRUfgZyvSSZ2GZfhYzd93mohOZCc4WBoXLx3UJmd
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 022/159] hw/fsi/fsi-master: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:53:13 +0100
Message-ID: <20261229145532.53540-23-philmd@mailo.com>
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

From: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
fsi_master_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Cédric Le Goater <clg@kaod.org>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-fsi-resettable-v1-1-199ff0ffb3d9@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/fsi/fsi-master.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/fsi/fsi-master.c b/hw/fsi/fsi-master.c
index 083a5507abcd..0aba7b764b15 100644
--- a/hw/fsi/fsi-master.c
+++ b/hw/fsi/fsi-master.c
@@ -133,9 +133,9 @@ static void fsi_master_realize(DeviceState *dev, Error **errp)
     memory_region_add_subregion(&s->opb2fsi, 0, &s->cfam.mr);
 }
 
-static void fsi_master_reset(DeviceState *dev)
+static void fsi_master_reset_hold(Object *obj, ResetType type)
 {
-    FSIMasterState *s = FSI_MASTER(dev);
+    FSIMasterState *s = FSI_MASTER(obj);
 
     /* Initialize registers */
     memset(s->regs, 0, sizeof(s->regs));
@@ -147,11 +147,12 @@ static void fsi_master_reset(DeviceState *dev)
 static void fsi_master_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->bus_type = TYPE_OP_BUS;
     dc->desc = "FSI Master";
     dc->realize = fsi_master_realize;
-    device_class_set_legacy_reset(dc, fsi_master_reset);
+    rc->phases.hold = fsi_master_reset_hold;
 }
 
 static const TypeInfo fsi_master_info = {
-- 
2.55.0




