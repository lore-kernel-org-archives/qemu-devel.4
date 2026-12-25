Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C8C606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=H+6UX166
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTys-0004sI-Sh; Sat, 26 Dec 2026 10:46:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xhTxU-00022y-Sk
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 10:45:24 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xhTxS-0003n7-A5
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 10:45:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798174981; bh=XUClohVozdTG+NAsJ8grjHuw08LTY4EzHfRcan2KSdY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=H+6UX1664kz7xgHVDuVtKzie1MC5oxxoLo0bMzGeX81Vg4f7fp2nWxXGb6DVjekjQ
 cZKv2fVYLSc6MidYouySCgDoeBWkEp3zYFh8PEPZ08OV4StJfPuTZ+gSQQSQOoigVc
 lHTBDpre7LIwf+0vBCyET863QLErS9n2V5MS0H8JpLhLOPAREawfYAJz3jvrFPgjv+
 0DhlHiLH/DlHTdttjECLxVim1Gt8IN4xt8Wtvnr9jfrvvw+u05QorPf8olLt6qbJ65
 qrYl8FCydDve0QIdCsBRf+OhmFSSMZG+E+iTCkiEAxXI58Otpm8hizWWrk/rZmhDdP
 mhTZ2+az+5i5Q==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id D44821F394E;
 Fri, 25 Dec 2026 08:03:01 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id B4B2C47F976;
 Fri, 25 Dec 2026 08:03:01 +0300 (MSK)
Message-ID: <8a23ec4a-9d64-484f-b41b-00c6c2b2a8d8@tls.msk.ru>
Date: Fri, 25 Dec 2026 08:03:01 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL for 11.2 2/2] tests/tcg/hppa: Test base modification of
 prefetches
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Matt Turner <mattst88@gmail.com>, Helge Deller <deller@gmx.de>,
 Richard Henderson <richard.henderson@linaro.org>
References: <20261210203547.10393-1-deller@kernel.org>
 <20261210203547.10393-3-deller@kernel.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261210203547.10393-3-deller@kernel.org>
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

On 12/10/26 23:35, Helge Deller wrote:
> From: Matt Turner <mattst88@gmail.com>
> 
> The expected values match a PA8900.
> 
> Signed-off-by: Matt Turner <mattst88@gmail.com>
> Reviewed-by: Helge Deller <deller@gmx.de>
> Signed-off-by: Helge Deller <deller@gmx.de>
> ---
>   tests/tcg/hppa/meson.build |  1 +
>   tests/tcg/hppa/prefetch.c  | 38 ++++++++++++++++++++++++++++++++++++++
>   2 files changed, 39 insertions(+)
>   create mode 100644 tests/tcg/hppa/prefetch.c
> 
> diff --git a/tests/tcg/hppa/meson.build b/tests/tcg/hppa/meson.build
> index 8c1813636c..5f5532d78b 100644
> --- a/tests/tcg/hppa/meson.build
> +++ b/tests/tcg/hppa/meson.build
> @@ -3,6 +3,7 @@ tests = []
>   tests += tcg_tests['multiarch-linux-user']['tests']
>   
>   tests += {
> +  'prefetch.c': {'qemu_args': ['-cpu', 'pa-8700']},
>     'stby.c': {'cflags': ['-pthread']},
>   }


This test uses pa-8700 CPU which were introduced by

  dd6bee2707c9f3 hppa: Introduce HPPACPUDef

which is in v11.0.0.  However the fix (which this test tests) --

  7cc37342884 target/hppa: Fix base modification of PA 2.0 prefetches

fixes a problem introduced before v8.2.0.  So for 10.0.x series, should
I drop the test, or modify it to use some other CPU model?

Thanks,

/mjt

> diff --git a/tests/tcg/hppa/prefetch.c b/tests/tcg/hppa/prefetch.c
> new file mode 100644
> index 0000000000..27bed63fe3
> --- /dev/null
> +++ b/tests/tcg/hppa/prefetch.c
> @@ -0,0 +1,38 @@
> +/*
> + * Test base register modification by PA 2.0 prefetches,
> + * which are loads to %r0.
> + *
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include <stdio.h>
> +
> +static int buf[64];
> +
> +#define TEST(insn, idx, expect)                                         \
> +    do {                                                                \
> +        unsigned long b = (unsigned long)&buf[32];                      \
> +        unsigned long x = (idx);                                        \
> +        long d;                                                         \
> +        asm volatile(insn : "+r"(b) : "r"(x) : "memory");               \
> +        d = b - (unsigned long)&buf[32];                                \
> +        if (d != (expect)) {                                            \
> +            fprintf(stderr, "%s: base moved by %ld, expected %d\n",     \
> +                    insn, d, (expect));                                 \
> +            err = 1;                                                    \
> +        }                                                               \
> +    } while (0)
> +
> +int main(void)
> +{
> +    int err = 0;
> +
> +    TEST("ldws,mb 8(%0),%%r0", 0, 8);
> +    TEST("ldws,ma 8(%0),%%r0", 0, 8);
> +    TEST("ldwm 64(%0),%%r0", 0, 64);
> +    TEST("ldwx,sm %1(%0),%%r0", 3, 12);
> +    TEST("ldwx,m %1(%0),%%r0", 3, 3);
> +    TEST("ldwm -64(%0),%%r0", 0, -64);
> +    TEST("ldw 8(%0),%%r0", 0, 0);
> +    return err;
> +}


