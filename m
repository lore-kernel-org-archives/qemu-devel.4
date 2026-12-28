Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E0D606A683
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 02:29:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi0Te-0007uF-5L; Sun, 27 Dec 2026 21:28:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maobibo@loongson.cn>)
 id 1xi0TZ-0007u1-MK
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 21:28:42 -0500
Received: from mail.loongson.cn ([114.242.206.163])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <maobibo@loongson.cn>) id 1xi0TX-0008El-Ex
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 21:28:41 -0500
Received: from loongson.cn (unknown [10.20.42.62])
 by gateway (Coremail) with SMTP id _____8BxrtBRyTFr+NosAA--.27480S3;
 Mon, 28 Dec 2026 10:28:33 +0800 (CST)
Received: from [127.0.0.1] (unknown [127.0.0.1])
 by front1 (Coremail) with SMTP id qMiowJCxf89NyTFryxFDAA--.5658S2;
 Mon, 28 Dec 2026 10:28:31 +0800 (CST)
Subject: Re: [PATCH] linux-user/loongarch64: Deliver SIGSEGV for failed bounds
 checks
To: Quintin Kong <quintin.kong@foxmail.com>, qemu-devel@nongnu.org
Cc: 17746591750@163.com, laurent@vivier.eu, deller@gmx.de
References: <tencent_A9AA9AA64E47B67396A0CA791ECD576FC906@qq.com>
From: Bibo Mao <maobibo@loongson.cn>
Message-ID: <4d70b54d-fb78-cb55-6f23-33c5295d0e54@loongson.cn>
Date: Mon, 28 Dec 2026 10:29:37 +0800
User-Agent: Mozilla/5.0 (X11; Linux loongarch64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <tencent_A9AA9AA64E47B67396A0CA791ECD576FC906@qq.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: qMiowJCxf89NyTFryxFDAA--.5658S2
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBj93XoWxJFy5Wry7Gr1xKFyxtrWxXwc_yoWrGry7pF
 W7CF4akrWxGF1fArs3K345XF4Fgr17WF1UW3W3KF18Zrsakr1j9w1Fgr9rZaykJ3yvgF4I
 vrZ5Kw13WFWkXFcCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
 sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
 0xBIdaVrnRJUUUv0b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
 IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
 e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
 0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
 Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
 8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AK
 xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7I2V7IY0VAS07AlzV
 AYIcxG8wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E
 14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIx
 kGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAF
 wI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r
 4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8zwZ7UU
 UUU==
Received-SPF: pass client-ip=114.242.206.163; envelope-from=maobibo@loongson.cn;
 helo=mail.loongson.cn
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.613,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,NICE_REPLY_A,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/25 下午12:18, Quintin Kong wrote:
> When a LoongArch64 program fails a bounds check, for example with
> asrtle.d, qemu-loongarch64 delivers SIGSYS. Current Linux delivers SIGSEGV
> with si_code SEGV_BNDERR.
> 
> QEMU's cpu_loop() still uses the mapping that Linux had before commit
> c23e7f01cf62 ("LoongArch: Relay BCE exceptions to userland as SIGSEGV with
> si_code=SEGV_BNDERR"). It also reports the PC as the fault address, while
> Linux reports the value that failed the check.
> 
> Send SIGSEGV with SEGV_BNDERR and use CSR_BADV, which already holds the
> checked value, as the fault address. The si_lower and si_upper fields are
> still not filled in.
> 
> I added a regression test that covers asrtle.d, asrtgt.d, ldgt.d and
> ldle.d. It fails on unpatched QEMU and passes with the fix.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5255
> AI-used-for: code (partial), tests
> Signed-off-by: Quintin Kong <quintin.kong@foxmail.com>
> 
> ---
>   linux-user/loongarch64/cpu_loop.c |    2 +-
>   tests/tcg/loongarch64/meson.build |    1 +
>   tests/tcg/loongarch64/test_bce.c  |   45 +++++++++++++++++++++++++++++++++++++
>   3 files changed, 47 insertions(+), 1 deletion(-)
>   create mode 100644 tests/tcg/loongarch64/test_bce.c
> 
> diff --git a/linux-user/loongarch64/cpu_loop.c b/linux-user/loongarch64/cpu_loop.c
> index 27d6eef..a2befb9 100644
> --- a/linux-user/loongarch64/cpu_loop.c
> +++ b/linux-user/loongarch64/cpu_loop.c
> @@ -95,7 +95,7 @@ void cpu_loop(CPULoongArchState *env)
>               }
>               break;
>           case EXCCODE_BCE:
> -            force_sig_fault(TARGET_SIGSYS, TARGET_SI_KERNEL, env->pc);
> +            force_sig_fault(TARGET_SIGSEGV, TARGET_SEGV_BNDERR, sys->CSR_BADV);
>               break;
>   
>           /*
> diff --git a/tests/tcg/loongarch64/meson.build b/tests/tcg/loongarch64/meson.build
> index 152bb1d..9095cdf 100644
> --- a/tests/tcg/loongarch64/meson.build
> +++ b/tests/tcg/loongarch64/meson.build
> @@ -12,6 +12,7 @@ foreach t: tcg_tests['multiarch-linux-user']['tests']
>   endforeach
>   
>   tests += {
> +  'test_bce.c': {},
>     'test_bit.c': {},
>     'test_fclass.c': {},
>     'test_fcsr.c': {},
> diff --git a/tests/tcg/loongarch64/test_bce.c b/tests/tcg/loongarch64/test_bce.c
> new file mode 100644
> index 0000000..ce615fd
> --- /dev/null
> +++ b/tests/tcg/loongarch64/test_bce.c
> @@ -0,0 +1,45 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +/* Check the siginfo delivered for LoongArch bounds check exceptions. */
> +#include <setjmp.h>
> +#include <signal.h>
> +#include <stdint.h>
> +#include <stdlib.h>
> +
> +static sigjmp_buf resume;
> +
> +static void handler(int sig, siginfo_t *info, void *context)
> +{
> +    if (sig != SIGSEGV || info->si_code != SEGV_BNDERR ||
> +        (uintptr_t)info->si_addr != 2) {
> +        _Exit(1);
> +    }
> +    siglongjmp(resume, 1);
> +}
> +
> +int main(void)
> +{
> +    struct sigaction sa = { .sa_sigaction = handler, .sa_flags = SA_SIGINFO };
> +
> +    sigemptyset(&sa.sa_mask);
> +    if (sigaction(SIGSEGV, &sa, NULL) || sigaction(SIGSYS, &sa, NULL)) {
> +        return 1;
> +    }
> +
> +    if (sigsetjmp(resume, 1) == 0) {
> +        asm volatile("asrtle.d %0, %1" : : "r"(2L), "r"(1L));
> +        return 1;
> +    }
> +    if (sigsetjmp(resume, 1) == 0) {
> +        asm volatile("asrtgt.d %0, %1" : : "r"(2L), "r"(3L));
> +        return 1;
> +    }
> +    if (sigsetjmp(resume, 1) == 0) {
> +        asm volatile("ldgt.d $zero, %0, %1" : : "r"(2L), "r"(3L));
Hi Quintin,

I am ok with modification in linux-user/loongarch64/cpu_loop.c, only 
that with test case fails to run in mainline world on my physical 
hardware machines.

Regards
Bibo Mao
> +        return 1;
> +    }
> +    if (sigsetjmp(resume, 1) == 0) {
> +        asm volatile("ldle.d $zero, %0, %1" : : "r"(2L), "r"(1L));
> +        return 1;
> +    }
> +    return 0;
> +}
> 


