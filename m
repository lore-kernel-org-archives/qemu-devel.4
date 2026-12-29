Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E4A5606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=L59TOeLS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYhs-0005Vm-7X; Tue, 29 Dec 2026 10:01:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYhX-0004wE-R7
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:01:31 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYhW-0001XT-5B
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:01:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556478; bh=n9yv2NuYqNsv6pFlLdMkMGwVH6OUr/YX3hWK4nrQ2Wk=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=L59TOeLSqrFkQOxPNBD3yWuFTawNeGew8OmvGO3j+IFFgYvJsCtBu+3+tjLEdUmFE
 chnqfFqZwN+hVvtp60hQGp5WjOIgO12zM3kG1/SfBs96A+VvIiasXl24rYD4C+nbhc
 AkyTVEZYEUDRjrEUvcNWsCSPZAuI+bdpiUkXl+70=
Received: by be1-8.in.mailobj.net [192.168.91.18] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:01:18 +0100 (CET)
X-EA-Auth: yYOn/Q1KqJehzSX/25E36ebpjJnqC8m2VmMsZ35CFsZ5+b98HUKXWacuooMaDbsBWDNuMNKzwnMGxsWFpqeS3Ag4Sl4OGZp/
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 031/159] hw/i2c/mpc_i2c: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:53:22 +0100
Message-ID: <20261229145532.53540-32-philmd@mailo.com>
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

From: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
mpc_i2c_reset_hold().

Move the reset logic into mpc_i2c_do_reset() so mpc_i2c_soft_reset()
does not invoke the Resettable phase handler directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-i2c-resettable-v1-5-20fd09c9c35f@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/i2c/mpc_i2c.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/hw/i2c/mpc_i2c.c b/hw/i2c/mpc_i2c.c
index abb2240f9f3a..5e87312ce462 100644
--- a/hw/i2c/mpc_i2c.c
+++ b/hw/i2c/mpc_i2c.c
@@ -110,10 +110,8 @@ static bool mpc_i2c_irq_is_enabled(MPCI2CState *s)
     return s->cr & CCR_MIEN;
 }
 
-static void mpc_i2c_reset(DeviceState *dev)
+static void mpc_i2c_do_reset(MPCI2CState *i2c)
 {
-    MPCI2CState *i2c = MPC_I2C(dev);
-
     i2c->address = 0xFF;
     i2c->adr = 0x00;
     i2c->fdr = 0x00;
@@ -122,6 +120,11 @@ static void mpc_i2c_reset(DeviceState *dev)
     i2c->dr =  0x00;
 }
 
+static void mpc_i2c_reset_hold(Object *obj, ResetType type)
+{
+    mpc_i2c_do_reset(MPC_I2C(obj));
+}
+
 static void mpc_i2c_irq(MPCI2CState *s)
 {
     bool irq_active = false;
@@ -142,7 +145,7 @@ static void mpc_i2c_soft_reset(MPCI2CState *s)
 {
     /* This is a soft reset. ADR is preserved during soft resets */
     uint8_t adr = s->adr;
-    mpc_i2c_reset(DEVICE(s));
+    mpc_i2c_do_reset(s);
     s->adr = adr;
 }
 
@@ -337,9 +340,10 @@ static void mpc_i2c_realize(DeviceState *dev, Error **errp)
 static void mpc_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd  = &mpc_i2c_vmstate ;
-    device_class_set_legacy_reset(dc, mpc_i2c_reset);
+    rc->phases.hold = mpc_i2c_reset_hold;
     dc->realize = mpc_i2c_realize;
     dc->desc = "MPC I2C Controller";
 }
-- 
2.55.0




