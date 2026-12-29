Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A374606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FL+Q0wdh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xice8-00074i-LS; Tue, 29 Dec 2026 14:14:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xice6-000726-Vb
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:14:07 -0500
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xice4-0005Xi-Ku
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:14:06 -0500
DKIM2-Signature: i=1; m=1; t=1798571641; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:mb5jhxGXr3Ftm5V8olIAUZdOghH1
 CuX5b7L2Tpl5fpwX68q7laSswRxDLV4/rFvCIsOqBS5X8AdXx0QMfWNlz7PdbCneNm5j8CpGNmO
 /Nc+EMfaPagFEw0EFebDDz1gzMYoL4yY77RMklHrfjglisWNYcmmNFFiNhZXevBqQjhKQJEk4zD
 LXqQyhEeBOl9YQ/xT4heWrA8K7Dr4v3ZP1Ca8hLphVB32UyB2/bXcYSF6fEk/BiEe8PgHKI8mhQ
 cakZe0KC0CPBVz70UH9vD3jAN79hIDPARBIm2VUh2IIMLkFeJIqfFKEzktGGqO3smD8g0p4OvmM
 FG8Dlvm4BkiRag==;
Message-Instance: m=1; h=sha256: 6WgAe/0RJOPW0bCaEtHJSYQQlfnjJ4fcJBEfEZRegaw=:
 391xmABNmYaUR9kG91e0Vo5FhKToW3REetcm6iTBWh4=, sha512:
 AgrHcb8UDmaJRXioK0vEs/bgIpoGrZpjwbA6ddcs7r8Ucal2tN6oNmRCk/UPwVORffE64g5kpMXr/YHsPO9nzA==:
 LNs3gi+kl3VCFdzvvDp8W3BKwsWpInwq5fPLWUOKZQi3W6Dr1JK6s5DpKJ7fHjNtedsv3n309xTEoWscXretgg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798571637; x=1799176437; i=deller@gmx.de;
 bh=EN61xYKcM7QWri7UBEc5TMpXmdzfJmQoM0+CCncealw=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=FL+Q0wdhbXbAT7ydsKzZkJTlllZhfJPy60oZ5SNi+qQ6khNuazphFvDW9H6RO4wk
 Sfob5lG7q6DFaOG85Ck+HgQTASnZ7oLDRaEfGAmGws47R8c2abGVyuAh5JM+K0Nkf
 zMSo+G/rH3O+cmxNL/BS0VptzQ+/6spIn+Z98MGgwSzws/39oK74BAnRMn10GJ0oh
 9K6cCYsf9ImgFq+1AIFHqydteVbqtRmGGdVuFlR0MYuNqK5TMzs1xf2RxPMWuTIlI
 9DWLropsZ4ehpJ1HIEKx5eRY/5AdKC+3Ykulco40WzEz4Ho8vU8EMuWN11UUc1rSR
 AIuU+CSugMAImCDb5A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1Mn2WF-1y8udX2qON-00l22e; Tue, 29
 Dec 2026 20:13:56 +0100
Message-ID: <18c67283-df0a-451b-b0d7-653cee268087@gmx.de>
Date: Tue, 29 Dec 2026 20:13:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] linux-user/ppc: Report SEGV_ACCERR for permission
 faults
To: Quintin Kong <quintin.kong@foxmail.com>, qemu-devel@nongnu.org
Cc: qemu-ppc@nongnu.org, balaton@eik.bme.hu
References: <tencent_C4C7D0D0F73AAD166A6675F03BF7095E9F0A@qq.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <tencent_C4C7D0D0F73AAD166A6675F03BF7095E9F0A@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:s7jzVov+gz6UFsVAgF43xbK/xMLzoeWiRLR7zXkAgxTd7Op8GBS
 To0tpZvGssKhcbav+2n1/1RG/3bPkYuQvP91p9d3EUxpXOnOd63jcNwWrkbFLB8hVn4piGc
 3yKuFmzActiaYBTcHr6hLBW5NrRvhBONSIKUFuQGSKRoeADu3ePZVp8elM/L2aFLG/73K7s
 ilPxFDZHn50LbNEf2RQ7w==
UI-OutboundReport: notjunk:1;M01:P0:OtTs/s5ce08=;10kE+iytevzoGk7U1rlTFuNh3wA
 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
 3qOrIX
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

On 12/25/26 02:13, Quintin Kong wrote:
> Under qemu-ppc64le, a write to a read-only page reports SEGV_MAPERR
> instead of SEGV_ACCERR. The issue is specific to linux-user. The same
> test passes in system emulation with a PPC64LE Linux guest on POWER9,
> using both radix and hash MMUs.
>=20
> Use the maperr argument in ppc_cpu_record_sigsegv() to record DSISR_NOPT=
E
> or DSISR_PROTFAULT, and check the protection bit in cpu_loop(). Permissi=
on
> faults then report SEGV_ACCERR and unmapped accesses still report
> SEGV_MAPERR. This resolves the FIXME in cpu_loop.c, so we can remove it.
>=20
> I added a regression test that writes to writable, read-only, PROT_NONE,=
 and
> unmapped memory. It fails on unpatched QEMU and passes with the fix on
> PPC64LE and 32-bit PowerPC.
>=20
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5127
> AI-used-for: code (partial), tests
> Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>

Reviewed-by: Helge Deller <deller@gmx.de>

applied to the linux-user-next tree.

Helge


> ---
> v2: clarify that only linux-user is affected; no code change
> v1: https://lore.kernel.org/qemu-devel/tencent_892A8E2649C7B3F39D60CE390=
D8D63EFD106@qq.com/
>=20
>   linux-user/ppc/cpu_loop.c     |    6 +++--
>   target/ppc/user_only_helper.c |    7 +++---
>   tests/tcg/ppc64/meson.build   |    1 +
>   tests/tcg/ppc64/segv-code.c   |   47 +++++++++++++++++++++++++++++++++=
++++++++
>   4 files changed, 54 insertions(+), 7 deletions(-)
>   create mode 100644 tests/tcg/ppc64/segv-code.c
>=20
> diff --git a/linux-user/ppc/cpu_loop.c b/linux-user/ppc/cpu_loop.c
> index 7c53e25a..ca7fa04d 100644
> --- a/linux-user/ppc/cpu_loop.c
> +++ b/linux-user/ppc/cpu_loop.c
> @@ -94,9 +94,9 @@ void cpu_loop(CPUPPCState *env)
>               break;
>           case POWERPC_EXCP_DSI:      /* Data storage exception         =
       */
>           case POWERPC_EXCP_ISI:      /* Instruction storage exception  =
       */
> -            /* FIXME: handle maperr in ppc_cpu_record_sigsegv. */
> -            force_sig_fault(TARGET_SIGSEGV, TARGET_SEGV_MAPERR,
> -                            env->spr[SPR_DAR]);
> +            si_code =3D (env->error_code & DSISR_PROTFAULT)
> +                      ? TARGET_SEGV_ACCERR : TARGET_SEGV_MAPERR;
> +            force_sig_fault(TARGET_SIGSEGV, si_code, env->spr[SPR_DAR])=
;
>               break;
>           case POWERPC_EXCP_EXTERNAL: /* External input                 =
       */
>               cpu_abort(cs, "External interrupt while in user mode. "
> diff --git a/target/ppc/user_only_helper.c b/target/ppc/user_only_helper=
.c
> index cc6d7ee8..f0698529 100644
> --- a/target/ppc/user_only_helper.c
> +++ b/target/ppc/user_only_helper.c
> @@ -28,7 +28,8 @@ void ppc_cpu_record_sigsegv(CPUState *cs, vaddr addres=
s,
>                               bool maperr, uintptr_t retaddr)
>   {
>       CPUPPCState *env =3D cpu_env(cs);
> -    int exception, error_code;
> +    int exception;
> +    int error_code =3D maperr ? DSISR_NOPTE : DSISR_PROTFAULT;
>  =20
>       /*
>        * Both DSISR and the "trap number" (exception vector offset,
> @@ -39,12 +40,10 @@ void ppc_cpu_record_sigsegv(CPUState *cs, vaddr addr=
ess,
>        */
>       if (access_type =3D=3D MMU_INST_FETCH) {
>           exception =3D POWERPC_EXCP_ISI;
> -        error_code =3D 0x40000000;
>       } else {
>           exception =3D POWERPC_EXCP_DSI;
> -        error_code =3D 0x40000000;
>           if (access_type =3D=3D MMU_DATA_STORE) {
> -            error_code |=3D 0x02000000;
> +            error_code |=3D DSISR_ISSTORE;
>           }
>           env->spr[SPR_DAR] =3D address;
>           env->spr[SPR_DSISR] =3D error_code;
> diff --git a/tests/tcg/ppc64/meson.build b/tests/tcg/ppc64/meson.build
> index fb0bb7fa..71bf88ed 100644
> --- a/tests/tcg/ppc64/meson.build
> +++ b/tests/tcg/ppc64/meson.build
> @@ -24,6 +24,7 @@ tests +=3D {
>     '../ppc64/mffsce.c': {},
>     '../ppc64/mtfsf.c': {},
>     '../ppc64/non_signalling_xscv.c': {'cc_feat': 'power8'},
> +  '../ppc64/segv-code.c': {},
>     '../ppc64/signal_save_restore_xer.c': {},
>     '../ppc64/test-aes.c': {},
>     '../ppc64/vector.c': {'cc_feat': 'power10', 'qemu_args': ['-cpu', 'P=
OWER10']},
> diff --git a/tests/tcg/ppc64/segv-code.c b/tests/tcg/ppc64/segv-code.c
> new file mode 100644
> index 00000000..20327e78
> --- /dev/null
> +++ b/tests/tcg/ppc64/segv-code.c
> @@ -0,0 +1,47 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/* Check the SIGSEGV reason for writes to protected and unmapped pages.=
 */
> +#include <assert.h>
> +#include <setjmp.h>
> +#include <signal.h>
> +#include <sys/mman.h>
> +
> +static sigjmp_buf resume;
> +static volatile sig_atomic_t code;
> +
> +static void handle_segv(int sig, siginfo_t *info, void *context)
> +{
> +    code =3D info->si_code;
> +    siglongjmp(resume, 1);
> +}
> +
> +/* The byte store must execute even though its value is never read. */
> +static void check_store(volatile char *addr, int expected)
> +{
> +    code =3D 0;
> +    if (sigsetjmp(resume, 1) =3D=3D 0) {
> +        *addr =3D 1;
> +    }
> +    assert(code =3D=3D expected);
> +}
> +
> +int main(void)
> +{
> +    struct sigaction sa =3D {
> +        .sa_sigaction =3D handle_segv,
> +        .sa_flags =3D SA_SIGINFO,
> +    };
> +    char *page =3D mmap(NULL, 1, PROT_READ | PROT_WRITE,
> +                      MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> +
> +    assert(page !=3D MAP_FAILED);
> +    sigemptyset(&sa.sa_mask);
> +    assert(sigaction(SIGSEGV, &sa, NULL) =3D=3D 0);
> +    check_store(page, 0);
> +    assert(mprotect(page, 1, PROT_READ) =3D=3D 0);
> +    check_store(page, SEGV_ACCERR);
> +    assert(mprotect(page, 1, PROT_NONE) =3D=3D 0);
> +    check_store(page, SEGV_ACCERR);
> +    assert(munmap(page, 1) =3D=3D 0);
> +    check_store(page, SEGV_MAPERR);
> +    return 0;
> +}


