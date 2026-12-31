Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08B4606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=daWUmEjf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5fs-00007l-Qs; Wed, 30 Dec 2026 21:13:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xj5YW-0001xp-2D; Wed, 30 Dec 2026 21:06:26 -0500
Received: from gate-dom.corpit.ru ([195.91.131.166])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xj5YT-0006gs-VE; Wed, 30 Dec 2026 21:06:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798682771; bh=9dHmq8dOsJ+Nos21d+Psi1KKAeMbNVseuWRnSH9sMTs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=daWUmEjftECUfJglKoyKXEONit+oQ1U44TU7Z0hsHWGiaqJgodn24iJagAB0gERNA
 GjXjJl7+UKvjZ9C7T6AkJUEf33QatZHl5xhLKQVY+AbVr4nARZn1Sc/i2NXkBHShhB
 LaKLRYbNV+Xcc0WG/is75aTWxmKaTcK1s6R9eFfidnFWkdq530kp6vghsg0QwCOS3J
 +V+mEUcvz9cnv8tlmWl07AxWpQ5oUJmBCz5vNoDue8nK7nsYCz7+lKql5reuULvoeC
 Xi83K5NckHIxJDcJgiY2/mVzrpls319aWkaiQ5Wf3xWsCq/S+DmRL3HWcGzncQuu55
 jiacq1E7aYpyg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 323FE1F8474;
 Thu, 31 Dec 2026 05:06:11 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 13CD64822E0;
 Thu, 31 Dec 2026 05:06:11 +0300 (MSK)
Message-ID: <aa63b212-e6ee-4f12-917a-8e321fafe068@tls.msk.ru>
Date: Thu, 31 Dec 2026 05:06:10 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH stable-10.0] hide unsupported CET features
To: koazy <koazy271@gmail.com>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, pbonzini@redhat.com, mtosatti@redhat.com,
 zhao1.liu@intel.com, kvm@vger.kernel.org
References: <179859765290.16416.14577085476427611956@gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <179859765290.16416.14577085476427611956@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=195.91.131.166; envelope-from=mjt@tls.msk.ru;
 helo=gate-dom.corpit.ru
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

On 12/30/26 05:27, koazy wrote:
> With -cpu host,migratable=off, stock v10.0.16 exposed SHSTK
> (CPUID.7.0:ECX[7]) and XSAVES, but did not enumerate CET_USER.
> CPUID.0xD.1:ECX[11] was clear and CPUID.0xD.11:EAX was zero.
> 
> The proposed fix does not add CET state support. In
> kvm_arch_get_supported_cpuid() it masks off the SHSTK and IBT bits
> for CPUID leaf 7 subleaf 0.
> 
> This deliberately disables guest CET protection (both SHSTK and
> IBT). It avoids new migration state, but still changes guest-visible
> CPU features, which may itself affect migration between hosts or
> versions.
> 
> Verification so far is limited to build and synthetic checks.
> The patched QEMU 10.0.17 builds for x86_64 KVM, all 42 existing
> cases in test-x86-cpuid-compat passed, and a 5,276-vector CPUID
> check confirms that only the SHSTK and IBT bits change.

It feels fine for the stable series.  But I really want a note
from other maintainers about this one.

Thank you!

/mjt

> AI-used-for: code
> Signed-off-by: koazy <koazy271@gmail.com>
> ---
>   target/i386/cpu.h     | 4 ++++
>   target/i386/kvm/kvm.c | 6 ++++++
>   2 files changed, 10 insertions(+)
> 
> diff --git a/target/i386/cpu.h b/target/i386/cpu.h
> index d5484f0..a884ee7 100644
> --- a/target/i386/cpu.h
> +++ b/target/i386/cpu.h
> @@ -887,6 +887,8 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
>   #define CPUID_7_0_ECX_WAITPKG           (1U << 5)
>   /* Additional AVX-512 Vector Byte Manipulation Instruction */
>   #define CPUID_7_0_ECX_AVX512_VBMI2      (1U << 6)
> +/* CET shadow stack */
> +#define CPUID_7_0_ECX_CET_SHSTK         (1U << 7)
>   /* Galois Field New Instructions */
>   #define CPUID_7_0_ECX_GFNI              (1U << 8)
>   /* Vector AES Instructions */
> @@ -930,6 +932,8 @@ uint64_t x86_cpu_get_supported_feature_word(X86CPU *cpu, FeatureWord w);
>   #define CPUID_7_0_EDX_TSX_LDTRK         (1U << 16)
>   /* Architectural LBRs */
>   #define CPUID_7_0_EDX_ARCH_LBR          (1U << 19)
> +/* CET indirect branch tracking */
> +#define CPUID_7_0_EDX_CET_IBT           (1U << 20)
>   /* AMX_BF16 instruction */
>   #define CPUID_7_0_EDX_AMX_BF16          (1U << 22)
>   /* AVX512_FP16 instruction */
> diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
> index 3896b12..7ebd9d8 100644
> --- a/target/i386/kvm/kvm.c
> +++ b/target/i386/kvm/kvm.c
> @@ -490,12 +490,18 @@ uint32_t kvm_arch_get_supported_cpuid(KVMState *s, uint32_t function,
>           if (host_tsx_broken()) {
>               ret &= ~(CPUID_7_0_EBX_RTM | CPUID_7_0_EBX_HLE);
>           }
> +    } else if (function == 7 && index == 0 && reg == R_ECX) {
> +        /* QEMU lacks the CET state needed for shadow stacks. */
> +        ret &= ~CPUID_7_0_ECX_CET_SHSTK;
>       } else if (function == 7 && index == 0 && reg == R_EDX) {
>           /* Not new instructions, just an optimization.  */
>           uint32_t edx;
>           host_cpuid(7, 0, &unused, &unused, &unused, &edx);
>           ret |= edx & CPUID_7_0_EDX_FSRM;
>   
> +        /* IBT also requires the CET control registers. */
> +        ret &= ~CPUID_7_0_EDX_CET_IBT;
> +
>           /*
>            * Linux v4.17-v4.20 incorrectly return ARCH_CAPABILITIES on SVM hosts.
>            * We can detect the bug by checking if MSR_IA32_ARCH_CAPABILITIES is


