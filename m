Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7769606A683
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=jPUw1vqt
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xif04-0000Rs-Br; Tue, 29 Dec 2026 16:44:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xif02-0000R9-Np
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:44:55 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xif00-0005cK-Q8
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:44:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798580680; bh=0KVSP8E6ADs4HEJi75HLJLR0tAF9oFLw/Au9Ljqrchg=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=jPUw1vqtdLDuXSPxCdsXLXDP0adD5prcGvuySf8xyu5eVC8BQQ8dHGp4jpHS23QqI
 Dfb8F3MR1LycJahPLqosd4HKU6miOyBmU8tV0irOkagvgHnSw6CIjSO+SFgBtm3P5d
 Hbhp+8rZElOlGCxrTOi+in1COa9mC0nw5N8jY21Q=
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 22:44:40 +0100 (CET)
X-EA-Auth: vEuUH2pOMzj/q/QFTgbvBNVxAv7D4Lh+hrdx7hERxoLzrlapNGj48m9odILY0Now/b7LNrbj32Yb3ttWMI8Lr1bKnG38PTwu
Message-ID: <9731c425-0bb8-46a1-a09c-f9993a679008@mailo.com>
Date: Tue, 29 Dec 2026 22:44:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/7] LSI53c895 HP-UX fixes
Content-Language: en-US
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>,
 Paolo Bonzini <pbonzini@redhat.com>, Darren Kenny <darren.kenny@oracle.com>,
 Laurent Vivier <lvivier@redhat.com>, Helge Deller <deller@gmx.de>
References: <20261229203750.48144-1-deller@kernel.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <20261229203750.48144-1-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/12/26 21:37, Helge Deller wrote:
> From: Helge Deller <deller@gmx.de>
> 
> The following changes since commit 9e77297ebc3c0c8aeb1d29b3d8b57d846d6734e7:
> 
>    Merge tag 'pull-tcg-20261229' of https://gitlab.com/rth7680/qemu into staging (2026-12-29 22:54:47 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/hdeller/qemu-hppa.git tags/lsi53c895-hpux-fixes-pull-request
> 
> for you to fetch changes up to fdb9d001deefc1529f7441680f94da1ac59ed3b9:
> 
>    tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST (2026-12-29 21:30:44 +0100)
> 
> ----------------------------------------------------------------
> lsi53c895 HP-UX fixes
> 
> Two fixes for the lsi53c895 driver which were found while testing
> HP-UX and MPE on the parisc target.

Sorry if I misunderstood, I thought you asked me to merge that
(now merged so no need for that anymore).

> ----------------------------------------------------------------
> 
> Craig Lalley (7):
>    hw/scsi/lsi53c895a: Factor out lsi_reset_operating_registers()
>    hw/scsi/lsi53c895a: Do not reset SCSI bus on ISTAT0.SRST
>    hw/scsi/lsi53c895a: Keep DFIFO in sync with DBC
>    hw/scsi/lsi53c895a: Return SFBR on reads of register 0x08
>    hw/scsi/lsi53c895a: Implement the general-purpose timer
>    hw/scsi/lsi53c895a: Do not execute Select while STO is latched
>    tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST
> 
>   hw/scsi/lsi53c895a.c               | 184 ++++++++++++++++++++++++++---
>   hw/scsi/trace-events               |   4 +
>   tests/qtest/fuzz-lsi53c895a-test.c | 133 +++++++++++++++++++++
>   3 files changed, 307 insertions(+), 14 deletions(-)
> 




