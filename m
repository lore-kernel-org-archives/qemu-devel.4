Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B9B606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LJND1uEf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWem-0000rK-Ft; Tue, 29 Dec 2026 07:50:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chee.yin.wong@intel.com>)
 id 1xiVv5-0005wr-Lb
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:03:11 -0500
Received: from mgamail.intel.com ([192.198.163.14])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chee.yin.wong@intel.com>)
 id 1xiVv3-00009H-QD
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 07:03:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798545790; x=1830081790;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=JOPiDYC0Ccwjc4MBBUtU7fDMJY/hgDKx2i+UGEJ0Eq4=;
 b=LJND1uEfav3P4Jv+QjHT6Y3H23bGQ9MMQ5l4v6CVspyX94b/pFU0P6oV
 NLwabfK8FpZ0iTPg+s2qk6umK1MVJxJ1Dyjke8UfXCzPhlEXcC/rJ5Rtm
 qImz7Na8/zO+6G29pcdZ9TVa6QjrKzZeAmqTYIQg0x1+iMCpkVrexwX8t
 jUKrAOTHfqna+X4DZoQ+0ZH3SymJUGBSuDz3WCA08fHhnNRWE7fEdF/yM
 +Cz5fLfiH1I8MLE7kc1QglNpkZR9KHTiFUjsXq5etMwgNtF1//EYC5u79
 cQZtAO3R4VYlnZ2YCHe0t1F6DL/iNt7BX1WPIJjOvpEbxCsZmm3FaT/tr A==;
X-CSE-ConnectionGUID: zZwBn/RGQPqJlqwRaukeeg==
X-CSE-MsgGUID: H//03AoPTYOtpu0OKrhC6w==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7443568"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7443568"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 04:03:09 -0800
X-CSE-ConnectionGUID: LAVn+J/WRXGyp2ph9mwByA==
X-CSE-MsgGUID: ApwkrFxmTlaj91FSam3NfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17262063"
Received: from unknown (HELO localhost.png.intel.com) ([10.158.71.81])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 04:03:06 -0800
From: "Wong, Chee Yin" <chee.yin.wong@intel.com>
To: qemu-devel@nongnu.org
Cc: Dongwon Kim <dongwon.kim@intel.com>
Subject: [PATCH 2/2] hw/usb/hcd-xhci: Avoid spurious isoch Ring
 Underrun/Overrun events
Date: Tue, 29 Dec 2026 19:50:20 +0800
Message-ID: <20261229115020.1514872-2-chee.yin.wong@intel.com>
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

A guest that queues one isochronous TD per completion receives a Ring
Underrun (OUT) or Ring Overrun (IN) Transfer Event for nearly every TD.

xhci_kick_epctx() sends the event as soon as a kick finds an isoch
Transfer Ring empty.  However, the kick loop also runs right after a TD
completes, when the guest still has until the next service interval to
queue the next TD, so the ring is reported empty before the endpoint is
actually serviced.

Report the event only at a service point, as defined in xHCI 4.10.3.1:

  * Ring empty before the next service point (mfindex_last + interval):
    arm the endpoint kick timer for that point and send nothing.  A
    doorbell for a new TD in the meantime schedules the TD and re-arms
    or deletes the timer as before.
  * Ring still empty when the timer fires: send the event to the slot's
    interrupter target as before.

Since the kick timer can now be armed without a retry transfer, also
delete it in xhci_ep_nuke_xfers().  Otherwise a late timer could kick
an endpoint that a Stop Endpoint or Reset Endpoint command has just
stopped, and set it back to Running.

Signed-off-by: Wong, Chee Yin <chee.yin.wong@intel.com>
Cc: Dongwon Kim <dongwon.kim@intel.com>
---
 hw/usb/hcd-xhci.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/hw/usb/hcd-xhci.c b/hw/usb/hcd-xhci.c
index f7cb97810e..f20596cbf6 100644
--- a/hw/usb/hcd-xhci.c
+++ b/hw/usb/hcd-xhci.c
@@ -1298,6 +1298,8 @@ static int xhci_ep_nuke_xfers(XHCIState *xhci, unsigned int slotid,
         }
         xhci_ep_free_xfer(xfer);
     }
+    /* cancel a pending isoch ring-empty re-check, see xhci_kick_epctx() */
+    timer_del(epctx->kick_timer);
 
     ep = xhci_epid_to_usbep(epctx);
     if (ep) {
@@ -2028,6 +2030,19 @@ static void xhci_kick_epctx(XHCIEPContext *epctx, unsigned int streamid)
             if (epctx->type == ET_ISO_OUT || epctx->type == ET_ISO_IN) {
                 /* 4.10.3.1 */
                 XHCIEvent ev = { ER_TRANSFER };
+                uint64_t due = epctx->mfindex_last + epctx->interval;
+
+                mfindex = xhci_mfindex_get(xhci);
+                if (mfindex < due) {
+                    /*
+                     * Not a service point yet, the guest may still queue a
+                     * TD for this interval: re-check from the kick timer.
+                     */
+                    timer_mod(epctx->kick_timer,
+                              qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL) +
+                              (due - mfindex) * 125000);
+                    break;
+                }
                 ev.ccode  = epctx->type == ET_ISO_IN ?
                     CC_RING_OVERRUN : CC_RING_UNDERRUN;
                 ev.slotid = epctx->slotid;
-- 
2.43.0


