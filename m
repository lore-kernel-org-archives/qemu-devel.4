Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94981606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:51:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=CLo6m81p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidE3-0005NA-W6; Tue, 29 Dec 2026 14:51:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xidE2-0005Mu-98
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:51:14 -0500
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xidDz-0000vl-U3
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:51:13 -0500
DKIM2-Signature: i=1; m=1; t=1798573870; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:ngOz61lNud90ExC3TObpM2e/Kr1Y
 GuPTYmIguwrzkejyGcT3Vvb5RKl3hCLKvgpf06+y+xUqw2g6QK+2gDBYd7TymBXItY5npAAqKOT
 jd7N1fAWezg5ygOGotzePMYu6JnF2OfctCMu3vaswIXgQEZheowlH9ryL94+InX5hBeMfI+CP4t
 CHNB0zdN+BiJO529rKHtOsfR1BcWeK67H5H4y1DPJYH3zR75qJ1RmQ/icNBWlsRznyVByyBtmpA
 MX2PFAAedk69IzmGFnMbeUzVURZ4Qy6M9sjLLSgYiXzPWxdnIK2U7YDdRjXlx9kV3PYXLcj4Hw8
 OWOzvp7aSMTn0w==;
Message-Instance: m=1; h=sha256: oruVZuSaQ65FIdfZRRdBAm+AESqNguH1CZvWkarevpU=:
 Dt2pBSyuh0ehi1Pkaj7SeNiRvKMM008XOIwnxe4jmcA=, sha512:
 qVDwDLP6YeIivoO9nlG8JbrmGwO7MQNytlplvz65EizcL9cTi8nda6HHAnmaQ89/acQzq5VxvREWJGHzXsRi5w==:
 HljyyqKK8gOAlNQDCKNmVVba/ucH9Mv90o8q8WmomCzptdvt2fwek7tO4kFBPHLFo7BY5oGhmiof8Z9tKS4jgQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798573866; x=1799178666; i=deller@gmx.de;
 bh=rtmfkLmqhdyh9QQc+b2wGB9ONYl5fmyya5m3mp0DJFE=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=CLo6m81pg/LKFcvamokihhaeZOHaJH9/4Y4bx12BELyZeOzGrPLWAz41Z4bp+xcx
 ViuW9yOqbmFzifLrmfI+NimtybZLWzg1tdAW4XD7rqxSPzPjopqEA44rDxiLeYBOc
 btHHQ6X2aF/cwFEq5BY+L6ex6Ir/ix4L49QGSm/RA3W7UtIaCrPg0fV9fv6dePsM5
 yTBzpvuNlcOZ5E94LPY8zvLSLoZ/KAKu+6n9kqq2FamDJnZwy4MnPagTtGg5TokTp
 McF6aGCnua1yiZfrkifiNu+T/krmaC4cnXyCPbmJ0+pG9/n5asyt7vENEpORPo58R
 s9PZSULiFcRog0VvkA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MtfNf-1ybXnB2M2B-0123js; Tue, 29
 Dec 2026 20:51:06 +0100
Message-ID: <a87b5680-4389-4dab-983c-ae5814b960bd@gmx.de>
Date: Tue, 29 Dec 2026 20:51:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user/s390x: Deliver SIGFPE for vector processing
 exceptions
To: "quintin.kong" <quintin.kong@foxmail.com>,
 qemu-devel <qemu-devel@nongnu.org>
Cc: qemu-s390x <qemu-s390x@nongnu.org>
References: <tencent_6EC0D94F30FA7C87A6A4D778B55573B0E305@qq.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <tencent_6EC0D94F30FA7C87A6A4D778B55573B0E305@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:0SYjtALtpfuKUwSu1uz49+dAu/IG4JJ9g4Ns/bRqmvY8emObcs4
 Qcb5Y9UknQfz/heRc/x1rfV2ToWtQJGPyA/0ONz9wfrCBlj1QFvXc+Vslpw0U2hGPXxabJA
 +vt/mdy0JsLyYqrmPDsXCOnnXNfRg+3aVyq8n52LG6noQWRtYhgbSfCt1mm1WXyTZE/oHSH
 8IbWQgZzJLANIeB/2CE8A==
UI-OutboundReport: notjunk:1;M01:P0:769fgRYaaBQ=;curyyHZnTgbsn5orgcLaQ/cDItW
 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
Received-SPF: pass client-ip=212.227.17.20; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/24/26 03:02, quintin.kong wrote:
> When a vector floating-point exception occurs, QEMU terminates with an u=
nhandled program exception instead of delivering SIGFPE to the guest proce=
ss.
>=20
> Although tcg_s390_vector_exception() correctly raises PGM_VECTOR_PROCESS=
ING, cpu_loop() does not handle it. As a result, QEMU falls through to the=
 default case and exits.
>=20
> Since vector exceptions encode their cause differently from scalar float=
ing-point exceptions, the existing get_pgm_data_si_code() cannot be reused=
 directly. Handle PGM_VECTOR_PROCESSING separately and use the low four bi=
ts of the vector exception code to determine si_code, following the Linux =
kernel's implementation.
>=20
> I added a test for this issue, and now it passes.
>=20
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5250
> AI-used-for: Partial code and test cases.
> Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>

Looks good.
applied to linux-user-next tree.

Thanks!
Helge

>=20
> ---
>=20
>   linux-user/s390x/cpu_loop.c  | 22 ++++++++++++++++++++++
>   tests/tcg/s390x/meson.build  |  1 +
>   tests/tcg/s390x/vector-fpe.c | 47 ++++++++++++++++++++++++++++++++++++=
+++++++++++
>   3 files changed, 70 insertions(+)
>=20
> diff --git a/linux-user/s390x/cpu_loop.c b/linux-user/s390x/cpu_loop.c
> index 25f19f7..da7567d 100644
> --- a/linux-user/s390x/cpu_loop.c
> +++ b/linux-user/s390x/cpu_loop.c
> @@ -53,6 +53,23 @@ static int get_pgm_data_si_code(int dxc_code)
>       return 0;
>   }
>=20
> +static int get_vector_si_code(int vxc)
> +{
> +    switch (vxc & 0xf) {
> +    case 1:
> +        return TARGET_FPE_FLTINV;
> +    case 2:
> +        return TARGET_FPE_FLTDIV;
> +    case 3:
> +        return TARGET_FPE_FLTOVF;
> +    case 4:
> +        return TARGET_FPE_FLTUND;
> +    case 5:
> +        return TARGET_FPE_FLTRES;
> +    }
> +    return 0;
> +}
> +
>   void cpu_loop(CPUS390XState *env)
>   {
>       CPUState *cs =3D env_cpu(env);
> @@ -151,6 +168,11 @@ void cpu_loop(CPUS390XState *env)
>                   n =3D get_pgm_data_si_code(n);
>                   goto do_signal_pc;
>=20
> +            case PGM_VECTOR_PROCESSING:
> +                sig =3D TARGET_SIGFPE;
> +                n =3D get_vector_si_code(env->fpc >> 8);
> +                goto do_signal_pc;
> +
>               default:
>                   fprintf(stderr, "Unhandled program exception: %#x\n", =
n);
>                   cpu_dump_state(cs, stderr, 0);
>=20
>=20
> diff --git a/tests/tcg/s390x/meson.build b/tests/tcg/s390x/meson.build
> index 15a63c7..0bde13e 100644
> --- a/tests/tcg/s390x/meson.build
> +++ b/tests/tcg/s390x/meson.build
> @@ -90,6 +90,7 @@ tests +=3D {
>     'lcbb.c': setup_z13,
>     'locfhr.c': setup_z13,
>     'vcksm.c': setup_z13,
> +  'vector-fpe.c': setup_z13,
>     'vstl.c': setup_z13,
>     'vrep.c': setup_z13,
>     'precise-smc-user.c': setup_z13,
> diff --git a/tests/tcg/s390x/vector-fpe.c b/tests/tcg/s390x/vector-fpe.c
> new file mode 100644
> index 0000000..4a3fa91
> --- /dev/null
> +++ b/tests/tcg/s390x/vector-fpe.c
> @@ -0,0 +1,47 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/* Check Linux SIGFPE delivery for vector floating-point exceptions. */
> +#include <float.h>
> +#include <signal.h>
> +#include <stdio.h>
> +
> +typedef double v2df __attribute__((vector_size(16)));
> +
> +static volatile sig_atomic_t code;
> +
> +static void handler(int sig, siginfo_t *info, void *context)
> +{
> +    code =3D info->si_code;
> +}
> +
> +static int check(double a, double b, int expected)
> +{
> +    /* Only the second element traps, so the VXC includes an element in=
dex. */
> +    v2df x =3D { 1.0, a }, y =3D { 1.0, b }, result;
> +
> +    code =3D 0;
> +    asm volatile("vfddb %0,%1,%2" : "=3Dv"(result) : "v"(x), "v"(y));
> +    if (code !=3D expected) {
> +        fprintf(stderr, "Expected si_code %d, got %d\n", expected, code=
);
> +        return 1;
> +    }
> +    return 0;
> +}
> +
> +int main(void)
> +{
> +    struct sigaction act =3D { .sa_sigaction =3D handler, .sa_flags =3D=
 SA_SIGINFO };
> +
> +    sigemptyset(&act.sa_mask);
> +    if (sigaction(SIGFPE, &act, NULL)) {
> +        perror("sigaction");
> +        return 1;
> +    }
> +
> +    /* Enable all five IEEE floating-point traps. */
> +    asm volatile("sfpc %0" : : "r"(0xf8000000u));
> +    return check(1.0, 0.0, FPE_FLTDIV) ||
> +           check(0.0, 0.0, FPE_FLTINV) ||
> +           check(DBL_MAX, 0.5, FPE_FLTOVF) ||
> +           check(DBL_MIN, 3.0, FPE_FLTUND) ||
> +           check(1.0, 3.0, FPE_FLTRES);
> +}


