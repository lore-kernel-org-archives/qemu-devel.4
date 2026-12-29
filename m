Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5194D606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:07:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=PWzmk9NU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYnK-0006ng-4o; Tue, 29 Dec 2026 10:07:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYln-0005eK-IK
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:05:48 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYll-0006tL-Ur
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:05:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798556744; bh=rB3Tps96WO7jQ4jJTZU63yzcfghIVHSULGImQhBkHEY=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=PWzmk9NUQhBlCGJpxoPY55T7VUkugQ1ltJYUN4i0aNOqlb054Esl0JwZiadavPRnY
 9Ud7CWcPpRuyJlCWrFCF7NRWLcZrKAfEVO6CXobV/fnFq1ugHiDwhs0J4R9XP2vJz6
 SPgqCTMTmf65W34ggkTnf9tTbQJ8/YeDgz1btnkA=
Received: by be1-6.in.mailobj.net [192.168.91.16] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:05:43 +0100 (CET)
X-EA-Auth: ghJgtqgNcfZ2h58/VYSGb4gGuStTByTb5p3ivpzexpOlqwpRwekot/yP9TfDhzsBniBxUhoALuqZDEdXZdn3Q3AmimyKZcA3
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 054/159] hw/misc/allwinner-h3-sysctrl: Convert to Resettable
 interface
Date: Tue, 29 Dec 2026 15:53:45 +0100
Message-ID: <20261229145532.53540-55-philmd@mailo.com>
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

Convert hw/misc/allwinner-h3-sysctrl.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Reviewed-by: Niek Linnenbank <nieklinnenbank@gmail.com>
Message-ID: <20261204-misc-resettable-allwinner-v1-4-1810f5380311@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/misc/allwinner-h3-sysctrl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-h3-sysctrl.c b/hw/misc/allwinner-h3-sysctrl.c
index d37c0a6e260a..c49f4eb01622 100644
--- a/hw/misc/allwinner-h3-sysctrl.c
+++ b/hw/misc/allwinner-h3-sysctrl.c
@@ -86,9 +86,9 @@ static const MemoryRegionOps allwinner_h3_sysctrl_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_h3_sysctrl_reset(DeviceState *dev)
+static void allwinner_h3_sysctrl_hold_reset(Object *obj, ResetType type)
 {
-    AwH3SysCtrlState *s = AW_H3_SYSCTRL(dev);
+    AwH3SysCtrlState *s = AW_H3_SYSCTRL(obj);
 
     /* Set default values for registers */
     s->regs[REG_INDEX(REG_VER)] = REG_VER_RST;
@@ -120,8 +120,9 @@ static void allwinner_h3_sysctrl_class_init(ObjectClass *klass,
                                             const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_h3_sysctrl_reset);
+    rc->phases.hold = allwinner_h3_sysctrl_hold_reset;
     dc->vmsd = &allwinner_h3_sysctrl_vmstate;
 }
 
-- 
2.55.0




