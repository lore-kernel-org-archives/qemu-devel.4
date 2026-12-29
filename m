Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42499606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=XGabMER2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifCa-000733-Os; Tue, 29 Dec 2026 16:57:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifCG-0006cf-El
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:57:33 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifCE-0003yj-O7
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:57:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798581449; bh=hcEd/KrW5NGJF76bSRI7F3c9pcSk2Mcb9OCW8I67FRA=;
 h=X-EA-Auth:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=XGabMER2v5Odwk6/lk0Sa/VG+1/RBVYkDE08+wx75g+OTfSSEf53LpVUw2UOr1hyu
 WMY8AAparvPDWZSndlmSkgtFIspUnhzsEYzGbQe0hW6iEaxSNXH1q5pfVoSG6UNaBn
 FVrEaQSH1GSuWmaomsQR2mffi8V4Wzr57AiNMswU=
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:57:29 +0100 (CET)
X-EA-Auth: W4bpO3TMsnZSh2hqEevnlOMaJyaY4gL2YpaqgvAw+WzxPrt3GnEmsUHRHfTX40/DkSX4Bw1TyWmwU9HGVo/fVptyJ4g5vfx/
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: 
Cc: qemu-devel@nongnu.org
Subject: [PULL 126/159] hw/block: m25p80: Align erase addresses to the erase
 unit
Date: Tue, 29 Dec 2026 22:56:17 +0100
Message-ID: <20261229215622.10048-7-philmd@mailo.com>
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bin Meng <bin.meng@processmission.com>

Sector and block erase commands accept any address within the selected
erase unit. The model uses that address directly, leaving the beginning
of the unit untouched and erasing data beyond its end.

Align the address to the erase size before accessing the flash array
or updating its backend. Apply the existing die erase alignment to all
erase commands.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4049
Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash device")
Signed-off-by: Bin Meng <bin.meng@processmission.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Tested-by: Cédric Le Goater <clg@kaod.org>
Message-ID: <20261209005639.2765223-12-bin.meng@processmission.com>
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/block/m25p80.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
index 7ba2cf61d52d..5d09b79abfc9 100644
--- a/hw/block/m25p80.c
+++ b/hw/block/m25p80.c
@@ -648,7 +648,6 @@ static void flash_erase(Flash *s, int offset, FlashCMD cmd)
     case DIE_ERASE:
         if (s->pi->die_cnt) {
             len = s->size / s->pi->die_cnt;
-            offset = offset & (~(len - 1));
         } else {
             qemu_log_mask(LOG_GUEST_ERROR, "M25P80: die erase is not supported"
                           " by device\n");
@@ -659,6 +658,9 @@ static void flash_erase(Flash *s, int offset, FlashCMD cmd)
         abort();
     }
 
+    assert(is_power_of_2(len));
+    offset = QEMU_ALIGN_DOWN(offset, len);
+
     trace_m25p80_flash_erase(s, offset, len);
 
     if ((s->pi->flags & capa_to_assert) != capa_to_assert) {
-- 
2.55.0




