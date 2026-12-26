Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1D2606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=SJe0xAxe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTw8-0007X1-BC; Sat, 26 Dec 2026 10:44:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xhTvz-0006bE-Kk
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 10:43:51 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xhTvw-00024d-M4
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 10:43:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798286779; bh=rHxKLD95OXoNXtGOGsUQzVNJ0bgJtw4nK7cSWjOB8fs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=SJe0xAxetjCOeeMkTXZPY3FxMjlaUdS5z98Wo+GCm/HfL2PIT+/OUnm3BhGOyr59e
 1jrYjaEH946IDYFtN49pBvmJxt6+G1DlMP8QxWdhmMVY8IvTaZ4uBvKC42Qc+fWuBV
 GF9ABVb6Q2RNSk7aToCYLZnBwFllm2gF/l3Qf+pQNYh35eV4qloHfw2N/eMrWVKYGr
 E+0FWIEnx1CKSrJeh5XHvDsvAroYFaBMoVi4rGgCHLggz4TBXB3tEKendp7I+bN3Kg
 ikq88DR/x/EYm+DYCocWz7/MXtFSpy6aPCLRnxxadVTIgvYj1aMXDL0kEOTBQal4VI
 iNq4hire2CdqQ==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 2D8CA1F5A69;
 Sat, 26 Dec 2026 15:06:19 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 1FA504801DA;
 Sat, 26 Dec 2026 15:06:19 +0300 (MSK)
Message-ID: <c48d0cfa-5205-49a5-8a49-9670c2c532a3@tls.msk.ru>
Date: Sat, 26 Dec 2026 15:06:18 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: add SEM_STAT_ANY, MSG_STAT_ANY and
 SHM_STAT_ANY
To: TAKANO Mitsuhiro <takano32@gmail.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261215145713.1171595-1-takano32@gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261215145713.1171595-1-takano32@gmail.com>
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

On 12/15/26 17:57, TAKANO Mitsuhiro wrote:
> semctl(), msgctl() and shmctl() have no case for the *_STAT_ANY commands
> added in Linux 4.17, so they fall through to the default and return
> EINVAL without calling the host.  These commands fill the same buffer as
> IPC_STAT and *_STAT.
> 
> AI-used-for: code, tests
> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
> ---
>   linux-user/syscall.c                          |   3 +
>   .../tcg/multiarch/linux/linux-sysv-stat-any.c | 113 ++++++++++++++++++
>   tests/tcg/multiarch/meson.build               |   1 +
>   3 files changed, 117 insertions(+)
>   create mode 100644 tests/tcg/multiarch/linux/linux-sysv-stat-any.c
> 
> diff --git a/linux-user/syscall.c b/linux-user/syscall.c
> index d2a6cfb4547..85f6bd70c30 100644
> --- a/linux-user/syscall.c
> +++ b/linux-user/syscall.c
> @@ -4109,6 +4109,7 @@ static inline abi_long do_semctl(int semid, int semnum, int cmd,
>   	case IPC_STAT:
>   	case IPC_SET:
>   	case SEM_STAT:
> +        case SEM_STAT_ANY:

FWIW, here we've tab-vs-space difference, the resulting 'case' statement
does not align with other 'case' statements.

But this is just a nitpkck really.

What's more interesting is that this change introduces regression with 10.0.x
on build-legacy job, for alpha and sh4 architectures:

linux-sysv-stat-any: linux-sysv-stat-any.c:105: test: Assertion `idx != -1' failed.


> diff --git a/tests/tcg/multiarch/linux/linux-sysv-stat-any.c b/tests/tcg/multiarch/linux/linux-sysv-stat-any.c
> new file mode 100644
> index 00000000000..5383299e286
> --- /dev/null
> +++ b/tests/tcg/multiarch/linux/linux-sysv-stat-any.c
> @@ -0,0 +1,113 @@
> +/*
> + * Test SEM_STAT_ANY, MSG_STAT_ANY and SHM_STAT_ANY.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +#include <assert.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <sys/ipc.h>
> +#include <sys/msg.h>
> +#include <sys/sem.h>
> +#include <sys/shm.h>
> +
> +#ifndef SEM_STAT_ANY
> +#define SEM_STAT_ANY 20
> +#endif
> +#ifndef MSG_STAT_ANY
> +#define MSG_STAT_ANY 13
> +#endif
> +#ifndef SHM_STAT_ANY
> +#define SHM_STAT_ANY 15
> +#endif

Here, we conditionally define these constants.  However, in linux-user/syscalls.c,
these constants are used unconditionally (example above).  So either there's
no need to do this check/define here, or a similar check/define should be in
linux-user/syscall.c.

Thanks,

/mjt

