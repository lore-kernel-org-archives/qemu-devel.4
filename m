Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF09606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 12:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eik.bme.hu header.i=@eik.bme.hu header.a=rsa-sha256 header.s=eik.bme.hu header.b=LqBp1ZNi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgLY9-0006rT-8K; Wed, 23 Dec 2026 07:34:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xgLY6-0006og-Gk; Wed, 23 Dec 2026 07:34:30 -0500
Received: from zero.eik.bme.hu ([2001:738:2001:2001::2001])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <balaton@eik.bme.hu>)
 id 1xgLY3-0004yY-AB; Wed, 23 Dec 2026 07:34:30 -0500
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id 04CA860C21C;
 Wed, 23 Dec 2026 13:34:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=eik.bme.hu;
 s=eik.bme.hu; t=1798029261;
 bh=0/bb9lGWKHbg2fNh2Vf4bYOFFPckUG79QftDO6OOxfA=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=LqBp1ZNiUBTuAKDB90rEgUAFUrgcp0av49kV6Kj722CS6lwvpnmk4CIXF0vp97yZj
 ohm7KCai/NoW/UunyBAYEe+asDj/7ggLa9azApyF7XtfYo70rsAgIPC9fh6ddi+D2h
 +keMgyrM5inogF/bri06MQ3gOdGRz+Zyhp1mzwWqQWl2D2UwjX1r2Xl9Cbe/POMPuY
 WBWI4d/MdwvENY4VhO2JStpmRiwq559O56EY/jLwapZMmbFtJ2ogddG40byJ21s6cP
 /1PtFCCcQ27MXmb34wRGP1jSUITmzbEyD3d5k2RHoPd3Sul3Nj/KmN6e6cPJZ0PdbD
 WQvRwbdypSHSA==
X-Virus-Scanned: amavis at eik.bme.hu
Received: from zero.eik.bme.hu ([127.0.0.1])
 by localhost (zero.eik.bme.hu [127.0.0.1]) (amavis, port 10028) with ESMTP
 id 4oIvx-drzuaS; Wed, 23 Dec 2026 13:34:19 +0100 (CET)
Received: by zero.eik.bme.hu (Postfix, from userid 432)
 id F373E60C0A9; Wed, 23 Dec 2026 13:34:18 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
 by zero.eik.bme.hu (Postfix) with ESMTP id F02DD139B4A;
 Wed, 23 Dec 2026 13:34:18 +0100 (CET)
Date: Wed, 23 Dec 2026 13:34:18 +0100 (CET)
From: BALATON Zoltan <balaton@eik.bme.hu>
To: Amit Machhiwal <amachhiw@linux.ibm.com>
cc: Chinmay Rath <rathc@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Frederic Barrat <fbarrat@linux.ibm.com>, 
 Aditya Gupta <adityag@linux.ibm.com>, Glenn Miles <milesg@linux.ibm.com>, 
 Gautam Menghani <gautam@linux.ibm.com>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Nikhil Kumar Singh <nikhilks@linux.ibm.com>, 
 Nicholas Piggin <npiggin@gmail.com>, qemu-ppc@nongnu.org, 
 qemu-devel@nongnu.org
Subject: Re: [PATCH 2/5] target/ppc: Add Power12 exception model
In-Reply-To: <20261223061629.35016-3-amachhiw@linux.ibm.com>
Message-ID: <3956ac43-2bda-8219-3410-3a118d891891@eik.bme.hu>
References: <20261223061629.35016-1-amachhiw@linux.ibm.com>
 <20261223061629.35016-3-amachhiw@linux.ibm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII; format=flowed
Received-SPF: pass client-ip=2001:738:2001:2001::2001;
 envelope-from=balaton@eik.bme.hu; helo=zero.eik.bme.hu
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026, Amit Machhiwal wrote:
> From: Frederic Barrat <fbarrat@linux.ibm.com>
>
> Add the POWERPC_EXCP_POWER12 exception model, same as Power10/Power11,
> and handle it wherever the Power11 exception model is handled.
>
> Signed-off-by: Frederic Barrat <fbarrat@linux.ibm.com>
> Signed-off-by: Aditya Gupta <adityag@linux.ibm.com>
> Signed-off-by: Amit Machhiwal <amachhiw@linux.ibm.com>
> ---
> target/ppc/cpu.h             | 2 ++
> target/ppc/cpu_init.c        | 1 +
> target/ppc/excp_helper.c     | 3 +++
> target/ppc/tcg-excp_helper.c | 1 +
> 4 files changed, 7 insertions(+)
>
> diff --git a/target/ppc/cpu.h b/target/ppc/cpu.h
> index 8200a9b83230..8b98db5d3277 100644
> --- a/target/ppc/cpu.h
> +++ b/target/ppc/cpu.h
> @@ -222,6 +222,8 @@ typedef enum powerpc_excp_t {
>     POWERPC_EXCP_POWER10,
>     /* POWER11 exception model           */
>     POWERPC_EXCP_POWER11,
> +    /* POWER12 exception model           */
> +    POWERPC_EXCP_POWER12,

It's up to you but if there's no difference in the exception model why add 
a new constant for it? I think we could also remove POWERPC_EXCP_POWER11 
and just use POWERPC_EXCP_POWER10 for Power11 and 12 until this will have 
differences modelled rather than adding a new constant for it which is 
just repeated everywhere where POWERPC_EXCP_POWER10 and 
POWERPC_EXCP_POWER11 appears. (In fact even Power10 seems to reuse Power9 
exception handling so maybe even POWERPC_EXCP_POWER10 is not needed.) I 
think a POWERPC_EXCP_* constant means a family of CPUs with similar 
exception handling like the other ones which are shared by multiple CPUs 
so unless the Power12 has something unique that needs a new constant to 
differentiate I don't think we need a new constant for it. Currently there 
seems to be no branch or check for POWERPC_EXCP_POWER12 that is not shared 
with POWERPC_EXCP_POWER9 as far as I see.

>     /* PPE42 exception model            */
>     POWERPC_EXCP_PPE42,
> } powerpc_excp_t;
> diff --git a/target/ppc/cpu_init.c b/target/ppc/cpu_init.c
> index 7f3036d903ea..b1a2a25c8486 100644
> --- a/target/ppc/cpu_init.c
> +++ b/target/ppc/cpu_init.c
> @@ -7684,6 +7684,7 @@ void ppc_cpu_dump_state(CPUState *cs, FILE *f, int flags)
>     case POWERPC_EXCP_POWER8:
>     case POWERPC_EXCP_POWER9:
>     case POWERPC_EXCP_POWER10:
> +    case POWERPC_EXCP_POWER12:

Is POWER11 deliberately missing here and if so is POWER12 needed?

Regards,
BALATON Zoltan

>         qemu_fprintf(f, "HSRR0 " TARGET_FMT_lx " HSRR1 " TARGET_FMT_lx "\n",
>                      env->spr[SPR_HSRR0], env->spr[SPR_HSRR1]);
>         break;
> diff --git a/target/ppc/excp_helper.c b/target/ppc/excp_helper.c
> index 76ac41e964d3..80172116eaa4 100644
> --- a/target/ppc/excp_helper.c
> +++ b/target/ppc/excp_helper.c
> @@ -1751,6 +1751,7 @@ void powerpc_excp(PowerPCCPU *cpu, int excp)
>     case POWERPC_EXCP_POWER9:
>     case POWERPC_EXCP_POWER10:
>     case POWERPC_EXCP_POWER11:
> +    case POWERPC_EXCP_POWER12:
>         powerpc_excp_books(cpu, excp);
>         break;
>     case POWERPC_EXCP_PPE42:
> @@ -2168,6 +2169,7 @@ static int ppc_next_unmasked_interrupt(CPUPPCState *env)
>     case POWERPC_EXCP_POWER9:
>     case POWERPC_EXCP_POWER10:
>     case POWERPC_EXCP_POWER11:
> +    case POWERPC_EXCP_POWER12:
>         return p9_next_unmasked_interrupt(env, pending_interrupts, lpcr);
>     default:
>         break;
> @@ -2532,6 +2534,7 @@ static void ppc_deliver_interrupt(CPUPPCState *env, int interrupt)
>     case POWERPC_EXCP_POWER9:
>     case POWERPC_EXCP_POWER10:
>     case POWERPC_EXCP_POWER11:
> +    case POWERPC_EXCP_POWER12:
>         return p9_deliver_interrupt(env, interrupt);
>     default:
>         break;
> diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
> index 6ff24e8b7197..e99255a25b14 100644
> --- a/target/ppc/tcg-excp_helper.c
> +++ b/target/ppc/tcg-excp_helper.c
> @@ -270,6 +270,7 @@ void ppc_cpu_do_transaction_failed(CPUState *cs, hwaddr physaddr,
>     case POWERPC_EXCP_POWER9:
>     case POWERPC_EXCP_POWER10:
>     case POWERPC_EXCP_POWER11:
> +    case POWERPC_EXCP_POWER12:
>         /*
>          * Machine check codes can be found in processor User Manual or
>          * Linux or skiboot source.
>

