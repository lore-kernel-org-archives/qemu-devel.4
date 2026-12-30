Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703AF606A695
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=crudebyte.com header.i=@crudebyte.com header.a=rsa-sha256 header.s=kylie header.b=veuSJ1W/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqtW-0002T9-Kp; Wed, 30 Dec 2026 05:26:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xiqtS-0002Sh-9U; Wed, 30 Dec 2026 05:26:54 -0500
Received: from kylie.crudebyte.com ([5.189.157.229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <qemu_oss@crudebyte.com>)
 id 1xiqtQ-0002dl-NS; Wed, 30 Dec 2026 05:26:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=crudebyte.com; s=kylie; h=Content-Type:Content-Transfer-Encoding:
 MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
 Content-ID:Content-Description;
 bh=Wt044RQEJ0GaKBxA2sIR3gM5ASH2v++ztad3TXsJTQU=; b=veuSJ1W/qLQDtuYL24M7vWeo6N
 TBTaLTfeJ9Vd/oxBCCGjvzZmQQCvbB7RVUIT9J+9kmWsFbljmR4aJYaAHLdDdvEB4DKghByOiFuTV
 7EdWwpdPvnYOGPGKhQZCOzLv7QkEydUB2Jo0WVUFqJ5PmdNqT9SSQR+/lh9INZsABFGz8eNDQZzW/
 QdNz2EApTEJ4490vSPLsb2ia6dBCgEd5sggxWlzXCu9yBtmEg9KPNr/4JnhyrYm44vJXDoCEE1VZe
 Z5Hno3VrdlUNydj7NeU7ZnWF4fIXvOLim5iIH4WJhz7h+FetiY4Q9Y3j+9YwLWxfrP/PUuc/BBJkW
 Y76yu14LfwgBf0HK7aOvJ4OoWdH1X46wpvajMwKnqn1y4OTSNGPwqnVlDlCHKiBUIgRhUwzDrISmQ
 ci362vopJw6fvyPuGvS5DYM91OkGR3mM4EX825AkEFT2RXoTKG7QdWnp1KiGCGakOKMhjW3WqAXuN
 i5kVGIMlkTcBZJ8qE4Y2q3+DWBLvAE/h/hrAv2EDyuxv7iY6pSpkn+xvTpfgeOF+KOB2i8dXJy6NB
 gl6EAIUiqO4iq4HguIOmYH5XrEcT1sWFzOT8qjImOY6D7o4I3wN9W9zccGby94wIA7VWkcFuKGTPT
 Oubi7mRvElW7ekBc0+rZgmXBXiXrgoYiI/bNO2p1c=;
From: Christian Schoenebeck <qemu_oss@crudebyte.com>
To: qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, groug@kaod.org,
 Abdul Wahid Khan <wahidzk0091@gmail.com>
Subject: Re: [PATCH v3 1/8] hw/9pfs: make FID type assignment atomic across
 yields
Date: Wed, 30 Dec 2026 11:26:45 +0100
Message-ID: <4786723.LvFx2qVVIh@weasel>
In-Reply-To: <20261229214815.3408874-1-wahidzk0091@gmail.com>
References: <1af9b2a21d327b9ccd2d7e562170015837e43aa0.1798454312.git.qemu_oss@crudebyte.com>
 <20261229214815.3408874-1-wahidzk0091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=5.189.157.229;
 envelope-from=qemu_oss@crudebyte.com; helo=kylie.crudebyte.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tuesday, 29 December 2026 22:48:15 CET Abdul Wahid Khan wrote:
> Hi Christian,
> 
> I tested v3 patch 1/8 against master (90f51020), with a debug print
> added for each reply.
> 
> I sent three Tlopen requests on the same unopened FID (tags 2, 3 and 4)
> without waiting for replies. I expected only one request to succeed.
> However, tag 3 was rejected with -22 (EINVAL), while both tags 2 and 4
> succeeded with normal replies (24).
> 
> DBG done tag 3 id 12 len -22
> DBG done tag 2 id 12 len 24
> DBG done tag 4 id 12 len 24
> 
> The issue appears to be that the rejected request jumps to `out:`, which
> calls `v9fs_fid_type_unclaim()`. This clears the claim held by tag 2,
> allowing tag 4 to claim the FID again.

Hu, looks like you are right! This also showed that the actual test case 
(patch 8) was too simple. I'll prepare a v4.

> Separately, a longer test input intermittently triggers a segmentation
> fault in `seekdir()`. The corresponding stack trace is included below.
> 
> ==2==ERROR: AddressSanitizer: SEGV on unknown address 0x7dde00000012 (pc
> 0x7f0e1d903299 bp 0x7dde0000000e sp 0x7b0defbffb00 T5) ==2==The signal is
> caused by a WRITE memory access.
>     #0 0x7f0e1d903299 in seekdir (/usr/lib/libc.so.6+0x103299)
>     #1 0x56269eb665e0 in do_readdir_many codir.c
>     #2 0x56269eb6618b in v9fs_co_readdir_many
> (/home/anon/qemu-fuzz/build/qemu-fuzz-v3+0x15d518b) #3 0x56269eb61991 in
> v9fs_do_readdir 9p.c
>     #4 0x56269eb4eea7 in v9fs_readdir 9p.c
>     #5 0x56269fe506af in coroutine_trampoline coroutine-ucontext.c
>     #6 0x7f0e1d8698af  (/usr/lib/libc.so.6+0x698af)

Since you haven't shared the details on this separate issue yet: depending on 
the security impact, please consider whether it is worth going through the 
full official QEMU way for reporting a (confidential) security report.

If it's only triggerable with non-standard setup, e.g. only with full virtio 
device control, then it is nowadays treated just as regular bug, in which case 
you could even just send patches right away to public qemu-devel (if you are 
able to).

Thanks!

/Christian



