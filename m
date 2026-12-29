Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297A0606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=ePOTxtk4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYhH-0004kP-Nq; Tue, 29 Dec 2026 10:01:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYgz-0003bu-EI
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:00:49 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYgx-0007Ru-NL
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:00:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556445; bh=Qw8jJB+ElrTXmqtQkruB8Kh+PDbJES3RACpsr7yPWQU=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=ePOTxtk4/wqbupJzfBzITOMyxy5bTAy2pHssTacilb1JqlaB/VMGSLVeAgOpwQgPB
 fNF0awXMwwfUUY0yi9enotookVCzVBTCvsfKjpy92bRwfO277mOlEAJDx9LS1AeWV4
 SpWR/dcgmf818nNosEDg+FhdVnUOauXRVN84yBkM=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:00:45 +0100 (CET)
X-EA-Auth: FkaGeGDbR1Yfc6QTnJ26aksap34Ij5v+82Y6/i841mkE57Q7d81LaNjLKMEIc5US8QsNnV9hxjY0CJ5/bkD74GiSStMM17vF
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 028/159] hw/i2c/exynos4210_i2c: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:53:19 +0100
Message-ID: <20261229145532.53540-29-philmd@mailo.com>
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
exynos4210_i2c_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Bin Meng <bin.meng@processmission.com>
Message-ID: <20261130-i2c-resettable-v1-2-20fd09c9c35f@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/i2c/exynos4210_i2c.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i2c/exynos4210_i2c.c b/hw/i2c/exynos4210_i2c.c
index 9fac588e82ee..95f558330c78 100644
--- a/hw/i2c/exynos4210_i2c.c
+++ b/hw/i2c/exynos4210_i2c.c
@@ -284,9 +284,9 @@ static const VMStateDescription exynos4210_i2c_vmstate = {
     }
 };
 
-static void exynos4210_i2c_reset(DeviceState *d)
+static void exynos4210_i2c_reset_hold(Object *obj, ResetType type)
 {
-    Exynos4210I2CState *s = EXYNOS4_I2C(d);
+    Exynos4210I2CState *s = EXYNOS4_I2C(obj);
 
     s->i2ccon  = 0x00;
     s->i2cstat = 0x00;
@@ -312,9 +312,10 @@ static void exynos4210_i2c_init(Object *obj)
 static void exynos4210_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &exynos4210_i2c_vmstate;
-    device_class_set_legacy_reset(dc, exynos4210_i2c_reset);
+    rc->phases.hold = exynos4210_i2c_reset_hold;
 }
 
 static const TypeInfo exynos4210_i2c_type_info = {
-- 
2.55.0




