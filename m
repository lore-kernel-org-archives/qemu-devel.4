Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F80606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 12:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BebiUq18
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiWeq-0000w7-PS; Tue, 29 Dec 2026 07:50:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chee.yin.wong@intel.com>)
 id 1xiVr2-00057w-Th
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:59:00 -0500
Received: from mgamail.intel.com ([192.198.163.16])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chee.yin.wong@intel.com>)
 id 1xiVr0-0003tK-Rq
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:59:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798545539; x=1830081539;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=V7QzmPjMs31lOVWPLkTPDYenu0Ker6LyD3WiIe9vxWU=;
 b=BebiUq18lmmU3bZlQndyVtrgvt1lXmimaRUN4GLOLHibcJLFu+kYheIu
 TP50QiCaT+F4U7hknU8f9hLPAo7GOaY7HH9s53N2tAgP3Nslk01Rasry5
 1jwvwy6qbMxOodP7Bu5kQOXTn05KoXLuvNbEWSVWyqeYKdVTW4VS/sdSa
 1Vy12zQVLXfWPn6P+9lWbwoilu0O4BOn/XDIAv0p9phu4WDaHg4zZpmQq
 p7kv1kg0+b0s/ZfyhhTMsjj8PSScwsYyJRXZul1ZBH2IHp2B14rzoo6gS
 OHsWMuywmLQwpLa4dgXHqMmw/KNoW0SStibn0IoaITZISFVeuaABpk/dz A==;
X-CSE-ConnectionGUID: xmsuBsxqQPKgHgjDf28fsg==
X-CSE-MsgGUID: 1+1xvqPkQ1q2I4bTcIAzNg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7496102"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7496102"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:58:55 -0800
X-CSE-ConnectionGUID: D5M6EMAxRh2SlnkZQpihcg==
X-CSE-MsgGUID: ened3860ToGnkDjgiNQxVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20132458"
Received: from unknown (HELO localhost.png.intel.com) ([10.158.71.81])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 03:58:54 -0800
From: "Wong, Chee Yin" <chee.yin.wong@intel.com>
To: qemu-devel@nongnu.org
Cc: Dongwon Kim <dongwon.kim@intel.com>,
 "Wong, Chee Yin" <chee.yin.wong@intel.com>
Subject: [PATCH 0/2] hw/usb/hcd-xhci: Fix isochronous scheduling and error
 reporting
Date: Tue, 29 Dec 2026 19:46:06 +0800
Message-ID: <20261229114608.1514535-1-chee.yin.wong@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=192.198.163.16;
 envelope-from=chee.yin.wong@intel.com; helo=mgamail.intel.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) AC_FROM_MANY_DOTS=0.944, BAYES_00=-1.9,
 DKIMWL_WL_HIGH=-0.914, DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two problems in how the xHCI emulation schedules
isochronous TDs and reports isoch errors to the guest.  With a USB
audio device passed through, they show up as media playback stalls in
the guest.

Patch 1 fixes the reconstruction of the target MFINDEX from the 11-bit
Frame ID of an isoch TD without SIA.  xhci_calc_iso_kick() currently
guesses the MFINDEX epoch: if the TD looks more than 32 ms in the past,
it assumes the Frame ID wrapped and adds 2048 ms.  When the TD is merely
late (for example because the main loop was delayed), this schedules it
almost 2 s in the future and stalls the stream until then.  The patch
interprets the Frame ID as described in xHCI 4.11.2.5: the distance to
the current frame is taken modulo 2048, TDs up to 895 frames ahead are
scheduled at their frame, TDs 1..32 frames late run immediately to
absorb timer jitter, and TDs that are later than that are completed
with Missed Service Error (4.10.3.2).  The guest then drops the late
data and resynchronizes, as it would on real hardware.

Patch 2 stops reporting spurious Ring Underrun/Overrun events.
xhci_kick_epctx() sends one whenever a kick finds an isoch ring empty,
including the kick that runs right after a TD completes, long before
the next service interval.  A guest that queues one TD per completion
therefore receives an underrun event for almost every TD.  Per 4.10.3.1
the condition only applies when the ring is empty at the time the
endpoint is serviced, so the patch defers the check to the next service
point using the endpoint kick timer, and only sends the event if the
ring is still empty then.  The kick timer is now also cancelled in
xhci_ep_nuke_xfers() so that it cannot restart an endpoint that was
just stopped or reset.

Tested with a Windows 11 guest with a USB audio device passed through,
running media playback with audio routed to that device.  Without this
series, video playback dropped to single-digit FPS and halted.  With it
applied, these drops and halts are no longer reproducible.

Wong, Chee Yin (2):
  hw/usb/hcd-xhci: Avoid ~2s isoch stall when main loop is delayed
  hw/usb/hcd-xhci: Avoid spurious isoch Ring Underrun/Overrun events

 hw/usb/hcd-xhci.c   | 66 +++++++++++++++++++++++++++++++++++++++++++++++------
 hw/usb/trace-events |  1 +
 2 files changed, 60 insertions(+), 7 deletions(-)

-- 
2.43.0

