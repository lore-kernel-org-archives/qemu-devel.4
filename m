Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C85606A336
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:17:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=q4uL3HZc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfwv3-0007sl-LN; Tue, 22 Dec 2026 05:16:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfwux-0007nS-3F; Tue, 22 Dec 2026 05:16:28 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfwuv-0000QA-AR; Tue, 22 Dec 2026 05:16:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797934583; bh=UyJ86QQ9KAChVBwCxSpaQh8hVe97ibq/7gvlY7HZfOc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=q4uL3HZcqnZ5ptbVKHaewHS6GApnqdJ3HFc6B5FyTQlQg2uCvp6ow6CuxroWaeTA9
 T5C5Va1hkuGGe3TKKVMTSp68foa+GsrrVpIi1ET7XMmdZrdPn27H9ZQ+LlvAzixTNW
 cD5DDAESSO7KeoFFJpcquKFeDUggDbMH7LWH3Q90oR3lkUNW6RnJ7wOmnhU/SeTrcr
 Oq1Q9SoiVhN4WWUlEXX67f6W0WCj+3rmwOoF9u3S7vxMOfCPq5787HXKNP7MF422vE
 UFWDRN+cfM9EpuMrDMm7vXaKDNeeFFi/uqedQjHsPLCadbqr1B2NtF2TKh4Gohkrkx
 e0uVpkxTVkY/g==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 72BE61F24E1;
 Tue, 22 Dec 2026 13:16:23 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 4493447E349;
 Tue, 22 Dec 2026 13:16:23 +0300 (MSK)
Message-ID: <52f4de12-9917-454a-b575-7028d364551b@tls.msk.ru>
Date: Tue, 22 Dec 2026 13:16:23 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] linux-user: fix setsockopt(SO_ATTACH_FILTER) buffer
 handling
To: TAKANO Mitsuhiro <takano32@gmail.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261215145157.1163543-1-takano32@gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261215145157.1163543-1-takano32@gmail.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 17:51, TAKANO Mitsuhiro wrote:
> setsockopt(SO_ATTACH_FILTER) in do_setsockopt() locks the target filter
> array for one instruction and then copies fprog.len instructions, so a
> filter that reaches the end of a mapping kills QEMU with an internal
> SIGSEGV.  The kernel's argument checks (NULL filter, zero length, length
> above BPF_MAXINSNS) are also missing, so those calls return EFAULT or
> ENOMEM where the kernel returns EINVAL.
> 
> Patch 1 locks the number of instructions the program declares.  Patch 2
> adds the length check, in the order bpf_check_basics_ok() uses.  The
> same lock shape is left in strace.c's socketcall path.
> 
> TAKANO Mitsuhiro (2):
>    linux-user: lock the whole filter in setsockopt(SO_ATTACH_FILTER)
>    linux-user: validate the filter in setsockopt(SO_ATTACH_FILTER)
> 
>   linux-user/syscall.c                          | 18 ++--
>   .../multiarch/linux/linux-sockopt-filter.c    | 84 +++++++++++++++++++
>   tests/tcg/multiarch/meson.build               |  1 +
>   3 files changed, 98 insertions(+), 5 deletions(-)
>   create mode 100644 tests/tcg/multiarch/linux/linux-sockopt-filter.c
I'm picking this up for the stable qemu series too.
Please let me know if I should not.

Thanks,

/mjt

