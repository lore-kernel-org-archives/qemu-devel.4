Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D783E606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=rcfQLeT4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfwo0-0005ja-M5; Tue, 22 Dec 2026 05:09:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfwnz-0005hR-2h; Tue, 22 Dec 2026 05:09:15 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfwnx-00074y-6K; Tue, 22 Dec 2026 05:09:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797934151; bh=i2aUJFBK9GTXV/Dc9EwOh65+CDq/oObTRWmSOyb3JD0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=rcfQLeT4PZVkXgjl5cJyxxkU8Ou8SOvt9CyF66Pkz0zpgq4io0BbD7dimKKcA+nNU
 11ghMBEzyfSUOB1Xc/nHrrw87JOPvHthRa3AEjNc/Pdx6ko2qworYPKCH5XFoe3Zdp
 D4kPTHn10ky+EQbGuV/0QjX1800Rs45nA3LL6mtnk+ooRxRStURCAjztUJSC1PrGUt
 JV07C96Op/dL6JLZNerD+yFsfl2dN1x23+yptiXIJEbpbGL25dS6X8RvvaGWtJ9qxF
 J/SRWfpneNObkBSVBl9Lvr4Rhz76aurtclcfbrj9L+F/0rXKQRcwNbRThScGV01fBR
 SMmvsE+AlwbAw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 4938B1F24DB;
 Tue, 22 Dec 2026 13:09:11 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 3404647E340;
 Tue, 22 Dec 2026 13:09:11 +0300 (MSK)
Message-ID: <6e09cf74-c154-4cb6-9d3d-776a1ed61316@tls.msk.ru>
Date: Tue, 22 Dec 2026 13:09:11 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] linux-user: NULL and zero-length buffer fixes
To: TAKANO Mitsuhiro <takano32@gmail.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261031205501.1988785-1-takano32@gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261031205501.1988785-1-takano32@gmail.com>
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/31/26 23:54, TAKANO Mitsuhiro wrote:
> Hi all,
> 
> two places where qemu-user answers differently from the kernel for NULL
> buffer pointers.  I found them by running the same static binary natively
> and under qemu-user and comparing what each call returned.
> 
> 1/2: getrandom() with a zero-length request.  The kernel never looks at the
> buffer, so getrandom(NULL, 0, 0) returns 0; qemu-user locks the buffer first
> and fails with EFAULT even though nothing is copied.  read(), write(),
> pread64() and pwrite64() already special-case the zero-length request, so do
> the same here.
> 
> 2/2: sysinfo() and getitimer() skip the copy-out when the guest pointer is
> zero, so a NULL pointer returns success and leaves the result untouched.
> The kernel reports EFAULT for a NULL address, and so should we.  The other
> users of the same "if (!is_error(ret) && argN)" idiom in this file guard
> results that really are optional (rt_sigaction's old action, the old signal
> mask, sendfile's offset, the old rlimit, setitimer's old value), so these
> two were the only ones skipping a required copy-out.
> 
> Both are covered by a new test, tests/tcg/multiarch/linux/linux-null-buffer.c,
> which asserts the kernel behaviour: it fails before the series and passes
> after it.  The NULL-pointer cases in the test go through syscall() rather
> than the libc wrappers, because some of those wrappers copy the result
> through a local object and would follow the NULL pointer themselves; on
> 32-bit x86 getitimer() is exactly such a case.
> 
> Covered so far, with the test built per target and run under the patched
> qemu: aarch64 (64-bit LE), x86_64 (64-bit LE), i386 (32-bit LE), s390x
> (64-bit BE) and ppc (32-bit BE).  On each of them the test fails against
> 10.2.1 and passes with the series.
> 
> Measured on aarch64 (Ubuntu 26.04, Linux 7.0.0-1013-oracle) with static
> binaries:
> 
>    call                    native      qemu 10.2.1   with this series
>    getrandom(NULL, 0, 0)   0           -1 EFAULT     0
>    sysinfo(NULL)           -1 EFAULT   0             -1 EFAULT
>    getitimer(REAL, NULL)   -1 EFAULT   0             -1 EFAULT
> 
> The ordinary calls (getrandom(buf, n, 0), sysinfo(&si), getitimer(w, &it))
> and the flag checking of getrandom() are unaffected.
> 
> Reproducers: https://github.com/takano32/qemu-user-null-args
> 
> Takano
> 
> TAKANO Mitsuhiro (2):
>    linux-user: allow a zero-length getrandom with a NULL buffer
>    linux-user: report EFAULT for a NULL sysinfo/getitimer buffer
> 
>   linux-user/syscall.c                          | 12 +++++++--
>   tests/tcg/multiarch/linux/linux-null-buffer.c | 48 +++++++++++++++++++++++++++
>   tests/tcg/multiarch/meson.build               |  1 +
>   3 files changed, 59 insertions(+), 2 deletions(-)
>   create mode 100644 tests/tcg/multiarch/linux/linux-null-buffer.c
I'm picking this series up for the stable qemu series.  Not
hugely important but "nice to have" for correctness, and also
let me to pick up future changes cleanly.

Please let me know if I should not.

Thanks,

/mjt

