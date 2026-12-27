Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C24606A31F
	for <qemu-devel@archiver.kernel.org>; Sun, 27 Dec 2026 22:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=HsAaUrEY;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=siemens.com header.i=adrian.freihofer@siemens.com header.a=rsa-sha256 header.s=fm2 header.b=Ui7yOqd2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:To:MIME-Version:Subject:Date:in-reply-to:
	references; bh=u55PVzWexSedCrWhoe1Kz6t/xrkVtE0VN1faF7iFqA4=; b=HsAaUrEYnBbRki
	LcJnGLlTt9YCQvSOCmzHSdz35CovH/Re5Ck0nRYwvGQ9LIc4vT6TfIrRAMGXCYt6/XCh7wgTc4B9d
	HETMpEc3vgRM+aq9XVLDChZiuvDqw+miWJ0B+ysqcNIXdPmO29oUTki7zYj5j4lHMbPv9M0NU4fHw
	2sIkP8HIHz7pyXMNXyLxtSsMV2FnqRJM2Wg3/Bl04oVOhnv1rTFzDxyqAspbql9FDhSJ1uuoRVeRd
	52n/HzHavuKZBqmFdhVz08tAeLUEBzbVkvsKZDbLplxNEOBfx/Q+hUDeKPqfu1//Z9yNE0gW+U8G+
	ORRlEKuDP3maxsLvl/jQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhx5f-0001V9-CF; Sun, 27 Dec 2026 17:51:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122722413527cce837590002072f-XVlcZ5@rts-flowmailer.siemens.com>)
 id 1xhx5e-0001Uy-9c
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 17:51:46 -0500
Received: from mta-65-228.siemens.flowmailer.net ([185.136.65.228])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <fm-1329275-2026122722413527cce837590002072f-XVlcZ5@rts-flowmailer.siemens.com>)
 id 1xhx5b-0003CH-0s
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 17:51:45 -0500
Received: by mta-65-228.siemens.flowmailer.net with ESMTPSA id
 2026122722413527cce837590002072f for <qemu-devel@nongnu.org>;
 Sun, 27 Dec 2026 23:41:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=u55PVzWexSedCrWhoe1Kz6t/xrkVtE0VN1faF7iFqA4=;
 b=Ui7yOqd2WA+AQoohvZ6aBkOm5oyD364gPgTahu6HCUYIoW57lUClA5SI89n5WWLriCZL/Z
 jeJFGUdFtZRLefZpwnMdAK5r8bavHNliSxCsHUX3qQQWFmcJRiSoEJHh0ABkEXbfelDJhpyF
 4/INxORikHY0tJNZsoHsjX3eGaIJvd4WohMkXU0vLnOqQAm+ZY158iZeVq+3GTCMniSUBX41
 7qJ+NfoGyv7tIyhBFgg2LypsIPaxqTBegV0fc41vJvtC/RP+b9BxpnYAL61wwHXJYbn52djl
 Hlap0J2o/LlCNHxedIe+uFj47o73jZoSpF3UgiqUaj+Hbci7HOyACTjw==;
Date: Sun, 27 Dec 2026 23:41:08 +0100
Subject: [PATCH v2] Define MAP_SYNC and MAP_SHARED_VALIDATE on needed linux
 systems
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-map-sync-mips-v2-1-084aadaa1438@siemens.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MPQqAMAxA4atIZgMaf/Eq4iBtqhmspQFRpHe3O
 H7Dey8oR2GFqXgh8iUqp8+gsgCzr35jFJsNVFFfEw14rAH18QYPCYqD7Wl0pmpc20FuQmQn9/+
 bl5Q+1b7KAV8AAAA=
X-Change-ID: 20261227-map-sync-mips-7d628fc03f45
To: =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Khem Raj <raj.khem@gmail.com>, 
 Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
Received-SPF: pass client-ip=185.136.65.228;
 envelope-from=fm-1329275-2026122722413527cce837590002072f-XVlcZ5@rts-flowmailer.siemens.com;
 helo=mta-65-228.siemens.flowmailer.net
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H5=-1, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_PASS=-0.001,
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
Reply-to:  Adrian Freihofer <adrian.freihofer@siemens.com>
From:  Adrian Freihofer via qemu development <qemu-devel@nongnu.org>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Khem Raj <raj.khem@gmail.com>

The fallback definitions of MAP_SYNC and MAP_SHARED_VALIDATE are only
provided for non-Linux hosts, on the assumption that <linux/mman.h>
always provides both.

That holds for MAP_SHARED_VALIDATE, which <linux/mman.h> defines for
all architectures. MAP_SYNC however lives in
<asm-generic/mman-common.h>, which mips does not include from its
<asm/mman.h>. As a result the build fails on Linux/mips (e.g. with
musl).

Include <linux/mman.h> on Linux and then provide the 0x0 fallbacks
for whichever flag is still undefined, regardless of host OS. Move
the "qemu/osdep.h" include first, as required by QEMU coding style.

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>
Signed-off-by: Khem Raj <raj.khem@gmail.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
Resend of Khem's patch from 2022, which still applies unchanged and is
needed to build QEMU on Linux/mips with musl.

v1: https://lists.nongnu.org/archive/html/qemu-devel/2022-03/msg05557.html

Changes in v2:
- Reworded the commit message following Richard's review: only MAP_SYNC
  is missing (on mips); MAP_SHARED_VALIDATE is defined on all arches
  and powerpc is not affected.
- Collected Reviewed-by from Richard and Acked-by from Michael.
- Rebased on current master; code unchanged.

Michael asked in v1 which tree this should go through; since this patch
only affects Linux/mips, it is sent to this tree.
---
 util/mmap-alloc.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/util/mmap-alloc.c b/util/mmap-alloc.c
index ed14f9c64d..038f5b4b55 100644
--- a/util/mmap-alloc.c
+++ b/util/mmap-alloc.c
@@ -10,14 +10,18 @@
  * later.  See the COPYING file in the top-level directory.
  */
 
+#include "qemu/osdep.h"
 #ifdef CONFIG_LINUX
 #include <linux/mman.h>
-#else  /* !CONFIG_LINUX */
+#endif  /* CONFIG_LINUX */
+
+#ifndef MAP_SYNC
 #define MAP_SYNC              0x0
+#endif /* MAP_SYNC */
+#ifndef MAP_SHARED_VALIDATE
 #define MAP_SHARED_VALIDATE   0x0
-#endif /* CONFIG_LINUX */
+#endif /* MAP_SHARED_VALIDATE */
 
-#include "qemu/osdep.h"
 #include "qemu/mmap-alloc.h"
 #include "qemu/host-utils.h"
 #include "qemu/cutils.h"

---
base-commit: 90f510207ed9b3dbef2ac81bd89fcbe0e8b07093
change-id: 20261227-map-sync-mips-7d628fc03f45

Best regards,
-- 
Adrian Freihofer <adrian.freihofer@siemens.com>


