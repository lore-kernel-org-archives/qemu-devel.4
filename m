Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74022606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CRMeYPwR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWem-0000qy-ED; Tue, 29 Dec 2026 07:50:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chee.yin.wong@intel.com>)
 id 1xiVv4-0005wI-Bi
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:03:10 -0500
Received: from mgamail.intel.com ([192.198.163.14])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chee.yin.wong@intel.com>)
 id 1xiVv2-0008Ss-JL
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:03:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798545789; x=1830081789;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=9D2Etq8XM3wm18PeOcgaZXc57e/PukMba3gTFJbjNYM=;
 b=CRMeYPwRyoiIpDwsZm4YiOXOBD5VZO5oTsYC/ZrKeIy+Oa8ER9wZ8Sif
 JGraMZA2apL63ROcvJd05G5IsWaFNAVdsmU5vSsb/oXIkpXA4BAeDLKFa
 u0FV98TS20+S066MrAwqhwwSzYl+zyema2kScwfHfui9n7FvKa1Gj3eUE
 tsS23WPRs8oCxrIm5irlScEM8cugwSAgfiv2mDfz98PPwU18QqgnCJ21Q
 yhxNX9zEMrymYOL1vcjHrXrkcqUPZD5ynhqJDNqvFk7vcUUVxYDQ04Sb2
 n8bk4OOWqlJ1ziLIYz6F4S8JC5uAbyIj+UO5k6dejNK7c/SuifQ7RlyxT w==;
X-CSE-ConnectionGUID: GuY9HaAKQPWFkgSpn3prPA==
X-CSE-MsgGUID: 5xGbyvRPQnCN59EZGmflHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7443566"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7443566"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 04:03:07 -0800
X-CSE-ConnectionGUID: IU/9rY21SsGPWCUYTGdaKQ==
X-CSE-MsgGUID: s8ILS0Z4SiOVmMiAANDwqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17262054"
Received: from unknown (HELO localhost.png.intel.com) ([10.158.71.81])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 04:03:05 -0800
From: "Wong, Chee Yin" <chee.yin.wong@intel.com>
To: qemu-devel@nongnu.org
Cc: Dongwon Kim <dongwon.kim@intel.com>
Subject: [PATCH 1/2] hw/usb/hcd-xhci: Avoid ~2s isoch stall when main loop is
 delayed
Date: Tue, 29 Dec 2026 19:50:19 +0800
Message-ID: <20261229115020.1514872-1-chee.yin.wong@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229114608.1514535-1-chee.yin.wong@intel.com>
References: <20261229114608.1514535-1-chee.yin.wong@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=192.198.163.14;
 envelope-from=chee.yin.wong@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -52
X-Spam_score: -5.3
X-Spam_bar: -----
X-Spam_report: (-5.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.914,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 29 Dec 2026 07:50:15 -0500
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

Isochronous transfers without SIA set can stall for nearly 2 seconds if
the QEMU main loop experiences a delay longer than 32 ms.

In xhci_calc_iso_kick(), the target MFINDEX is reconstructed from the
TRB's 11-bit Frame ID and the upper bits of the current MFINDEX.  Any
result more than 0x100 microframes (32 ms) in the past is treated as a
Frame ID wrap, causing 0x4000 microframes (2048 ms) to be added.  When
the TD is actually late rather than wrapped, this pushes execution into
the next epoch.

Replace the epoch heuristic with modulo-2048 frame distance checks as
defined in xHCI 4.11.2.5:

  * 0..895 frames ahead: schedule at the target frame.
  * 1..32 frames late: execute immediately to absorb timer jitter.
  * >32 frames late: skip the transfer and report Missed Service Error
    (xHCI 4.10.3.2) on the TD's interrupter target.

The guest then drops the late data and resynchronizes its Frame IDs
with MFINDEX, as it does on real hardware.

Signed-off-by: Wong, Chee Yin <chee.yin.wong@intel.com>
Cc: Dongwon Kim <dongwon.kim@intel.com>
---
 hw/usb/hcd-xhci.c   | 51 ++++++++++++++++++++++++++++++++++++++-------
 hw/usb/trace-events |  1 +
 2 files changed, 45 insertions(+), 7 deletions(-)

diff --git a/hw/usb/hcd-xhci.c b/hw/usb/hcd-xhci.c
index aac7f6788e..f7cb97810e 100644
--- a/hw/usb/hcd-xhci.c
+++ b/hw/usb/hcd-xhci.c
@@ -174,6 +174,11 @@ enum {
 #define TRB_TR_FRAMEID_MASK 0x7ff
 #define TRB_TR_SIA          (1<<31)
 
+/* Isoch Frame ID scheduling window in frames, xHCI 4.11.2.5 */
+#define XHCI_ISO_FRAMEID_WINDOW 895
+/* Late isoch TDs within this many frames are still executed */
+#define XHCI_ISO_LATE_FRAMES    32
+
 #define TRB_TR_DIR          (1<<16)
 
 #define TRB_CR_SLOTID_SHIFT     24
@@ -1780,7 +1785,11 @@ static void xhci_calc_intr_kick(XHCIState *xhci, XHCITransfer *xfer,
     xfer->mfindex_kick = MAX(asap, kick);
 }
 
-static void xhci_calc_iso_kick(XHCIState *xhci, XHCITransfer *xfer,
+/*
+ * Returns false if the TD's Frame ID has already passed and the TD must be
+ * skipped with a Missed Service Error instead of being scheduled.
+ */
+static bool xhci_calc_iso_kick(XHCIState *xhci, XHCITransfer *xfer,
                                XHCIEPContext *epctx, uint64_t mfindex)
 {
     if (xfer->trbs[0].control & TRB_TR_SIA) {
@@ -1792,13 +1801,38 @@ static void xhci_calc_iso_kick(XHCIState *xhci, XHCITransfer *xfer,
             xfer->mfindex_kick = asap;
         }
     } else {
-        xfer->mfindex_kick = ((xfer->trbs[0].control >> TRB_TR_FRAMEID_SHIFT)
-                              & TRB_TR_FRAMEID_MASK) << 3;
-        xfer->mfindex_kick |= mfindex & ~0x3fff;
-        if (xfer->mfindex_kick + 0x100 < mfindex) {
-            xfer->mfindex_kick += 0x4000;
+        /*
+         * Frame ID is MFINDEX bits 13:3.  Taking the distance modulo 2048
+         * frames handles the wrap without guessing the epoch.
+         */
+        uint32_t frame_id = (xfer->trbs[0].control >> TRB_TR_FRAMEID_SHIFT)
+                            & TRB_TR_FRAMEID_MASK;
+        uint64_t cur_frame = mfindex >> 3;
+        uint32_t ahead = (frame_id - cur_frame) & TRB_TR_FRAMEID_MASK;
+        uint32_t late = TRB_TR_FRAMEID_MASK + 1 - ahead;
+
+        if (ahead <= XHCI_ISO_FRAMEID_WINDOW) {
+            xfer->mfindex_kick = (cur_frame + ahead) << 3;
+        } else if (late <= XHCI_ISO_LATE_FRAMES) {
+            xfer->mfindex_kick = mfindex;
+        } else {
+            trace_usb_xhci_xfer_iso_missed(xfer, frame_id,
+                                           cur_frame & TRB_TR_FRAMEID_MASK,
+                                           late);
+            return false;
         }
     }
+    return true;
+}
+
+/* 4.10.3.2: the TD missed its service interval, skip it and tell the guest */
+static void xhci_xfer_missed_service(XHCITransfer *xfer)
+{
+    xfer->running_async = false;
+    xfer->running_retry = false;
+    xfer->complete = true;
+    xfer->status = CC_MISSED_SERVICE_ERROR;
+    xhci_xfer_report(xfer);
 }
 
 static void xhci_check_intr_iso_kick(XHCIState *xhci, XHCITransfer *xfer,
@@ -1849,7 +1883,10 @@ static int xhci_submit(XHCIState *xhci, XHCITransfer *xfer, XHCIEPContext *epctx
         xfer->iso_xfer = true;
         xfer->timed_xfer = true;
         mfindex = xhci_mfindex_get(xhci);
-        xhci_calc_iso_kick(xhci, xfer, epctx, mfindex);
+        if (!xhci_calc_iso_kick(xhci, xfer, epctx, mfindex)) {
+            xhci_xfer_missed_service(xfer);
+            return 0;
+        }
         xhci_check_intr_iso_kick(xhci, xfer, epctx, mfindex);
         if (xfer->running_retry) {
             return -1;
diff --git a/hw/usb/trace-events b/hw/usb/trace-events
index 15f2d27dbf..6c2af82129 100644
--- a/hw/usb/trace-events
+++ b/hw/usb/trace-events
@@ -192,6 +192,7 @@ usb_xhci_xfer_nak(void *xfer) "%p"
 usb_xhci_xfer_retry(void *xfer) "%p"
 usb_xhci_xfer_success(void *xfer, uint32_t bytes) "%p: len %d"
 usb_xhci_xfer_error(void *xfer, uint32_t ret) "%p: ret %d"
+usb_xhci_xfer_iso_missed(void *xfer, uint32_t frame_id, uint32_t cur_frame, uint32_t late) "%p: frame_id 0x%03x cur_frame 0x%03x late %u frames"
 usb_xhci_unimplemented(const char *item, int nr) "%s (0x%x)"
 usb_xhci_enforced_limit(const char *item) "%s"
 
-- 
2.43.0


