Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52087606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=QofbU5hI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTtT-0001jV-4l; Sat, 26 Dec 2026 10:41:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTtR-0001eE-3v; Sat, 26 Dec 2026 10:41:13 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTtP-0003Bq-DZ; Sat, 26 Dec 2026 10:41:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798185614; bh=6ANUIxG6d9f3utXaonTxzdCVoBFbmEJZqScsvtNlKSs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=QofbU5hI3TwhEAG9zMWG2a3tlVq0A82+YMdCNuQX/L7NHa1tHd9vZnbuhLdP+yuhJ
 W8j6WTbVGbedccUQrw7Om6b3dtuNnIioG+4pcipewemxSqC5x3uUNPefhOJGwD7t5N
 AlT7uSNKe0AqRv7wGzfrluLc0AZa9ndLc77qq1WyJPF5t6Au4zJEndv4rwaPJQchIb
 0+2Uawz4CyAI2cLqNbI7eNIJdVE5G/wl4v3MzD8VaDFICE9wgbBQiexQ15ITaw9UKx
 5npZ8PH8Hg3kfWv2NJyhBkZnLWTQkRX5DtFxeLgO8w/LoU5Hran9yKRca+khMnzzd8
 /L9GeQdmzJ7fw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 490B61F3B97;
 Fri, 25 Dec 2026 11:00:14 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 3682E47FA40;
 Fri, 25 Dec 2026 11:00:14 +0300 (MSK)
Message-ID: <82605211-9211-4152-b9df-c95d2fcc95bb@tls.msk.ru>
Date: Fri, 25 Dec 2026 11:00:14 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: do not write mtype when msgrcv fails
To: TAKANO Mitsuhiro <takano32@gmail.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261215145557.1170687-1-takano32@gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261215145557.1170687-1-takano32@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 17:55, TAKANO Mitsuhiro wrote:
> do_msgrcv() stores host_mb->mtype into the guest's buffer unconditionally,
> so a failed call (EINVAL, E2BIG, ENOMSG, ...) still overwrites the mtype
> field the caller set up, with whatever the uninitialised host buffer
> holds.
> 
> Write the mtype only when the host call returned a message, as bsd-user
> already does.
> 
> AI-used-for: code, tests
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
> ---
>   linux-user/syscall.c                     |  4 +-
>   tests/tcg/multiarch/linux/linux-msgrcv.c | 79 ++++++++++++++++++++++++
>   tests/tcg/multiarch/meson.build          |  1 +
>   3 files changed, 83 insertions(+), 1 deletion(-)
>   create mode 100644 tests/tcg/multiarch/linux/linux-msgrcv.c
> 
> diff --git a/linux-user/syscall.c b/linux-user/syscall.c
> index d2a6cfb4547..2da396782d6 100644
> --- a/linux-user/syscall.c
> +++ b/linux-user/syscall.c
> @@ -4453,7 +4453,9 @@ static inline abi_long do_msgrcv(int msqid, abi_long msgp,
>           unlock_user(target_mtext, target_mtext_addr, ret);
>       }
>   
> -    target_mb->mtype = tswapal(host_mb->mtype);
> +    if (!is_error(ret)) {
> +        target_mb->mtype = tswapal(host_mb->mtype);
> +    }
>   
>   end:
>       if (target_mb)

It's interesting that, when I cherry-picked this one (together with the
test) to stable-11.1 series, the test - which checks for errno==ENOMSG -
fails on sparc64 -- there, errno is EFAULT, not ENOMSG (the first test).
No other architectures seems not affected. I'm not yet sure where this
EFAULT (errno=14, "Bad address") comes from.  The code change seems to
be valid.  Maybe there's some other change in 11.2 which is relevant
here.  I don't see any mentions of msgrcv since its introduction in
524fa3408ed, in 2019. Lemme debug it...

/mjt

