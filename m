Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F55606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 25 Dec 2026 02:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=treblig.org header.i=@treblig.org header.a=rsa-sha256 header.s=bytemarkmx header.b=DDBD3IMw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgugI-0007PS-Fj; Thu, 24 Dec 2026 21:05:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>) id 1xgugG-0007Oz-AQ
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 21:05:16 -0500
Received: from mx.treblig.org ([2a00:1098:5b::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dg@treblig.org>) id 1xgugE-0006S8-88
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 21:05:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=treblig.org
 ; s=bytemarkmx;
 h=Content-Type:MIME-Version:Message-ID:Subject:From:Date:From
 :Subject; bh=KTtHEo36ET0t742sZGAZDx0V2OyBHn/f3RcxDmc0gXU=; b=DDBD3IMwwMQ0Bdvn
 Oe1sUQbFTVGRrfVzy5yPfA0abc9+bM25M++It5ihza1I8K8IqnRQ0qBwAqknyxPPRDQj8/sHxBU/e
 F7HnZjZ07A86c9C0EGgdvmq+yhY6CLi0GdpPhII2vgEU6JPpwsGHRzwfOzO++eYp+GX3Na37ov8mZ
 n9eHowajzgt/wzhd2TTgGAPdC+DG+Z6wwW/iBBlezJJCpgMZOlh32+hr2hFrRQajoDL8pW4Q236MH
 3hB83mYafmynFE+vcPxMOlJmOiEoeiNmno4ze6daucyBbE6rJF7xdDcHeJ/nFMw50YswtWI3IuvWO
 GKwUIpdzDlPhU7kGYw==;
Received: from dg by mx.treblig.org with local (Exim 4.98.2)
 (envelope-from <dg@treblig.org>) id 1xgug9-00000002win-3aJh;
 Fri, 25 Dec 2026 02:05:09 +0000
Date: Fri, 25 Dec 2026 02:05:09 +0000
From: "Dr. David Alan Gilbert" <dave@treblig.org>
To: 54weasels <54weasels@gmail.com>
Cc: qemu-devel@nongnu.org, laurent@vivier.eu, balaton@eik.bme.hu
Subject: Re: [PATCH v5 0/6] Implement missing functionality and hooks in m68k
 to support upcoming Sun-3 implementation
Message-ID: <ay3PVeULX_rzTjJs@gallifrey>
References: <20260903044626.24453-1-54weasels@gmail.com>
 <ax2X9cSZ1KU1UwIH@gallifrey>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ax2X9cSZ1KU1UwIH@gallifrey>
X-Chocolate: 70 percent or better cocoa solids preferably
X-Operating-System: Linux/6.12.122+deb13-amd64 (x86_64)
X-Uptime: 02:03:58 up 8 days, 9:48, 3 users, load average: 0.04, 0.10, 0.04
User-Agent: Mutt/2.2.13 (2024-03-09)
Received-SPF: pass client-ip=2a00:1098:5b::1; envelope-from=dg@treblig.org;
 helo=mx.treblig.org
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

* Dr. David Alan Gilbert (dave@treblig.org) wrote:
> * 54weasels (54weasels@gmail.com) wrote:
> > This series adds M68020/030-specific features to the m68k target that
> > are required by the Sun-3 machine (series C) and its PROM/SunOS guests:
> 
> Hi,
>   You mention in a later reply that you have a bunch of other patches
> with SCSI and stuff as well; do you have a Git with them all in?
>   I've just got a couple of my 3/60's running and wouldn't mind
> trying the disk image out!

Just to let you know I was pointed to your git and have it running; very nice!
It booted into SunOS 4.1.1 from the image I'd taken off my bluescsi
on real hardware pretty easily.

Dave

> Dave
> 
> >   1/6: CAAR register stub for 68020/030 cache control
> >   2/6: fsave/frestore fix for 68881 (non-68040) FPU frames
> >   3/6: Edge-triggered NMI semantics for Level 7 interrupts
> >   4/6: Function code extraction during TLB fills
> >   5/6: Custom MMU intercept hook for Sun-3 transparent translation
> >   6/6: Physical Bus Error and M68020 Format 0xB stack frames
> > 
> > Changes since v4:
> >   - Added Signed-off-by to all patches.
> >   - Patch 2/6 (fsave): Addressed Zoltan's review — replaced redundant
> >     M68040||FPU check with just M68K_FEATURE_FPU, removed unnecessary
> >     if/else in frestore, moved Context: below --- separator.
> >   - Patch 3/6 (NMI): Addressed Zoltan's review — nmi_pending cannot be
> >     replaced by testing pending_level == 7. The flag captures the edge
> >     transition (level < 7 → 7) required by Motorola's NMI specification,
> >     while pending_level only reflects the current interrupt level.
> >     Testing pending_level alone would produce level-triggered behavior,
> >     firing on every interrupt check rather than once per edge.
> >   - Rebased on current master.
> > 
> > 54weasels (6):
> >   target/m68k: Add dummy CAAR register
> >   target/m68k: Fix fsave/frestore for 68881 FPU
> >   target/m68k: Fix NMI pending for Level 7 interrupts
> >   target/m68k: Extract Function Codes during TLB fills
> >   target/m68k: Implement custom MMU intercept hook
> >   target/m68k: Implement Physical Bus Error and Stack
> > 
> >  target/m68k/cpu.c       |   4 +-
> >  target/m68k/cpu.h       |  21 ++++-
> >  target/m68k/helper.c    | 130 ++++++++++++++++++++++++++++-
> >  target/m68k/op_helper.c | 175 ++++++++++++++++++++++++++--------------
> >  target/m68k/translate.c |  30 ++++---
> >  5 files changed, 280 insertions(+), 80 deletions(-)
> > 
> > -- 
> > 2.50.1 (Apple Git-155)
> > 
> > 
> -- 
>  -----Open up your eyes, open up your mind, open up your code -------   
> / Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
> \        dave @ treblig.org |                               | In Hex /
>  \ _________________________|_____ http://www.treblig.org   |_______/
-- 
 -----Open up your eyes, open up your mind, open up your code -------   
/ Dr. David Alan Gilbert    |       Running GNU/Linux       | Happy  \ 
\        dave @ treblig.org |                               | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/

