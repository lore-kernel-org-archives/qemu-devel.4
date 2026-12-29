Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F90606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 15:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=bHZ8AwgN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiYsb-0005wd-6p; Tue, 29 Dec 2026 10:12:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYsL-0005dT-Us
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:12:36 -0500
Received: from msg-2.mailo.com ([213.182.54.12] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xiYsK-0008J9-7S
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 10:12:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798557150; bh=Wb04SlkdEpYxcs7PN5zfvaHGTOKWeabf0BXScIWLXP0=;
 h=X-EA-Auth:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
 b=bHZ8AwgNy4JcaL/JarWhOM6Kr+chX5hZGddvySsNkkc/G1OaDJtOATxxoRu+1PdwS
 0MGCmRwd+JMpoO6rrSpyToiy0KqGSijCm6xOuZLdxyQi/JXi8GLzVIrV/n0kzTCNO6
 8105vVQXO+o4blTyhAspKBtV+BRDTLh2WgAhOq4M=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 16:12:30 +0100 (CET)
X-EA-Auth: EjOdRM+f9wXUnfCfM1++Ph2IFRw5+RtcmtMf0Dpi46rg1VHc1XeMljITHenuX+4rCPoWAEo7cQQ7Uj50VOPgEKar0AjELRay
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
To: qemu-devel@nongnu.org
Subject: [PULL 090/159] hw/sd/sd: Convert to Resettable interface
Date: Tue, 29 Dec 2026 15:54:21 +0100
Message-ID: <20261229145532.53540-91-philmd@mailo.com>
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
Resettable interface by implementing the hold phase in sd_reset_hold().

Move the reset logic into sd_do_reset() so card insertion and CMD0
handlers do not invoke the Resettable phase handler directly.

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
Message-ID: <20261130-sd-resettable-v2-6-865a72f1ec6f@gmail.com>
[PMD: Description wrapped to 72 chars]
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 hw/sd/sd.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/hw/sd/sd.c b/hw/sd/sd.c
index 442a7491096a..c2859eb9ae09 100644
--- a/hw/sd/sd.c
+++ b/hw/sd/sd.c
@@ -911,9 +911,8 @@ static inline uint64_t sd_addr_to_wpnum(uint64_t addr)
     return addr >> (HWBLOCK_SHIFT + SECTOR_SHIFT + WPGROUP_SHIFT);
 }
 
-static void sd_reset(DeviceState *dev)
+static void sd_do_reset(SDState *sd)
 {
-    SDState *sd = SDMMC_COMMON(dev);
     SDCardClass *sc = SDMMC_COMMON_GET_CLASS(sd);
     uint64_t size;
     uint64_t sect;
@@ -958,6 +957,11 @@ static void sd_reset(DeviceState *dev)
     sd->multi_blk_cnt = 0;
 }
 
+static void sd_reset_hold(Object *obj, ResetType type)
+{
+    sd_do_reset(SDMMC_COMMON(obj));
+}
+
 static bool sd_get_inserted(SDState *sd)
 {
     return sd->blk && blk_is_inserted(sd->blk);
@@ -978,7 +982,7 @@ static void sd_cardchange(void *opaque, bool load, Error **errp)
 
     if (inserted) {
         trace_sdcard_inserted(readonly);
-        sd_reset(dev);
+        sd_do_reset(sd);
     } else {
         trace_sdcard_ejected();
     }
@@ -1677,7 +1681,7 @@ static sd_rsp_type_t sd_cmd_GO_IDLE_STATE(SDState *sd, SDRequest req)
     }
     if (sd->state != sd_inactive_state) {
         sd->state = sd_idle_state;
-        sd_reset(DEVICE(sd));
+        sd_do_reset(sd);
     }
 
     return sd_is_spi(sd) ? sd_r1 : sd_r0;
@@ -3255,7 +3259,7 @@ static void sdmmc_common_class_init(ObjectClass *klass, const void *data)
 
     device_class_set_props(dc, sdmmc_common_properties);
     dc->vmsd = &sd_vmstate;
-    device_class_set_legacy_reset(dc, sd_reset);
+    RESETTABLE_CLASS(klass)->phases.hold = sd_reset_hold;
     dc->bus_type = TYPE_SD_BUS;
     set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
 
-- 
2.55.0




