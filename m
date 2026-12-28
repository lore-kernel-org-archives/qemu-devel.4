Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A57606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 07:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=tb98kf5u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi50j-0006Uc-EM; Mon, 28 Dec 2026 02:19:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xi50g-0006Tj-7l; Mon, 28 Dec 2026 02:19:10 -0500
Received: from [195.91.131.166] (helo=isrv.corpit.ru)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xi50e-0001Vr-8L; Mon, 28 Dec 2026 02:19:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798441877; bh=sW/k2GzqXZ4dPw9R7XW080edSmSMESjpoy3rcN/iOWs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=tb98kf5uB45kpRMVzhzkx1oHePB5dDskCTxiUwhZUTngfUcGgXEt0VAIMCtndYCoH
 AcuZBwj40TYrk0WMriK1FWbQe+VnfnhRkOzbeQNawxTBFe+9C+OK3GWU4dua8ozYCV
 5y7c15+lMszbQSpQPzzOflen4r6PjcUeBAPUzCAnCyyBmSsEl5LlMppTMGUAwBDyEv
 D3N4sekU9Dz3Inm9u20mdmHCJ27N8baO3Mw+Rr3dgo7DPOG7ImEr/DcI1Ar7VdkH4F
 n33trZeXEOWxDDiq4a98Y5H34MLbookdRLLrS97X1CE2AiGYxfsWUQXf+Bme1HLzPv
 rNJiKzje7iCCg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id B17CF1F7601;
 Mon, 28 Dec 2026 10:11:17 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id A1F83480DFA;
 Mon, 28 Dec 2026 10:11:17 +0300 (MSK)
Message-ID: <224534b5-ce37-4d90-a08f-8a4b287e6ca9@tls.msk.ru>
Date: Mon, 28 Dec 2026 10:11:17 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: do not write mtype when msgrcv fails
To: Helge Deller <deller@gmx.de>, TAKANO Mitsuhiro <takano32@gmail.com>,
 qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261215145557.1170687-1-takano32@gmail.com>
 <82605211-9211-4152-b9df-c95d2fcc95bb@tls.msk.ru>
 <2580b7a6-87d1-4bb3-9e78-f1866596d269@tls.msk.ru>
 <cee36cc8-3756-41ea-95ff-c8a08f7fe235@tls.msk.ru>
 <0dcff8df-53c0-450c-ba8c-c8efc2592953@gmx.de>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <0dcff8df-53c0-450c-ba8c-c8efc2592953@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 195.91.131.166 (failed)
Received-SPF: pass client-ip=195.91.131.166; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -11
X-Spam_score: -1.2
X-Spam_bar: -
X-Spam_report: (-1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

On 12/28/26 01:56, Helge Deller wrote:

> this hackish patch seems to fix it (for sparc64, copy&pasted here, incomplete!).
> On sparc msgrcv() seems to be done via ipc() syscall:

> diff --git a/linux-user/syscall.c b/linux-user/syscall.c
> index 2308163d78..775cddb56d 100644
> --- a/linux-user/syscall.c
> +++ b/linux-user/syscall.c
> @@ -4675,8 +4675,7 @@ static abi_long do_ipc(CPUArchState *cpu_env,
>                       ret = -TARGET_EFAULT;
>                       break;
>                   }
> -
> -                ret = do_msgrcv(first, tswapal(tmp->msgp), second, tswapal(tmp->msgtyp), third);
> +                ret = do_msgrcv(first, (unsigned long)tmp, (size_t)second, fifth, (int)third); // sparc_ipc

Hmm.  So we apparently have long-standing issue with msgrcv on sparc64 and
no one noticed..

And I know how this change passed the tests: we do NOT run sparc64 tests
anymore, at least not for linux-user, - apparently since makefile->meson
tcg tests conversion.

Interesting.

Anyway, I'm applying this change (with the failing test) to the today
qemu stable releases, and there's some work to do still :)

Thank you!

/mjt

