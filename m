Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97CE606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 22:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (4096-bit key, unprotected) header.d=ilande.co.uk header.i=@ilande.co.uk header.a=rsa-sha256 header.s=20220518 header.b=qax/ZRtx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjl6U-0006qm-Dn; Fri, 01 Jan 2027 17:28:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xjl6P-0006nm-HL
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 17:28:01 -0500
Received: from mail.ilande.co.uk ([2001:41c9:1:41f::167])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xjl6L-0003ly-NV
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 17:28:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ilande.co.uk; s=20220518; h=Subject:Content-Transfer-Encoding:Content-Type:
 In-Reply-To:From:References:Cc:To:MIME-Version:Date:Message-ID:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID;
 bh=CcygPRFAMw/ExxFalxKNjrLRXQoL7D9eqdeJSiXgezQ=; b=qax/ZRtxsde4mcIV/YVh1u1qZL
 IPm/3N2I51OpBJx4jHP1qYm2KsLGt9Td1HdllZIWiHwNrwCPWiHmNrl5YcMf9HqAspdUmnA2vypNe
 xU5vJnhXsRIRKhbMAq1JAXKnX1xevPQAsGDJVXt5ntXPA8NkevAX9LKXElzUDOu+71gk3oN+1Ta9R
 42YTnabCqlZorI/yHwRUE5bIXLBlbIf+6NLckxywsKlhzqJdEgvxxADLleq/b8qxjYF5qr2wtdEvU
 0ibusTI6+dADB0HbQYzOSaPPUEuGI8ZRaW54jr7W4Vf4h01yz5gI8lcCXbwsFneraczNinbGVqXEQ
 WUKsi/U5zEY1lbl0W2wqO7zPCw/eymsXyFGRkxlTGN1olflu6QPaimW9hnu7ez9hbv6lo5AjTPUTE
 1c6ZK6L319FwV4UFQvOxfMPVEhLtbnKthao3W2zvI1jEv05dPaiVwuLGDphiRFa35AJXFSXGQwWF3
 E997Zz4UqCPZ2xi28YV2X8N8AWRgo2I4c3D20beDeehKQTexWP+l2Veh/KtA/7/pkid6QHEwpCxtV
 gR0h+iR7pUVMCXR2SDh+bQ0NVGSpvWQca1t36GbYQdz3iB72krk0294MWNcBLg9BD2MMwE7KJZMVw
 m4ctrcrWL5o0E523c9RB+UFU8mWBG8qvjUS4gJBJI=;
Received: from [217.155.175.48] (helo=[192.168.50.160])
 by mail.ilande.co.uk with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.94.2)
 (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xjl5E-00FgvE-5n; Fri, 01 Jan 2027 22:26:48 +0000
Message-ID: <52f78c64-399b-41a3-a2b6-0c50c5209432@ilande.co.uk>
Date: Fri, 1 Jan 2027 22:27:52 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Dmitry Pimenov <sun4qemu@gmail.com>, qemu-devel@nongnu.org
Cc: atar4qemu@gmail.com
References: <20261218151234.515633-1-sun4qemu@gmail.com>
Content-Language: en-US
From: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>
Autocrypt: addr=mark.cave-ayland@ilande.co.uk; keydata=
 xsBNBFQJuzwBCADAYvxrwUh1p/PvUlNFwKosVtVHHplgWi5p29t58QlOUkceZG0DBYSNqk93
 3JzBTbtd4JfFcSupo6MNNOrCzdCbCjZ64ik8ycaUOSzK2tKbeQLEXzXoaDL1Y7vuVO7nL9bG
 E5Ru3wkhCFc7SkoypIoAUqz8EtiB6T89/D9TDEyjdXUacc53R5gu8wEWiMg5MQQuGwzbQy9n
 PFI+mXC7AaEUqBVc2lBQVpAYXkN0EyqNNT12UfDLdxaxaFpUAE2pCa2LTyo5vn5hEW+i3VdN
 PkmjyPvL6DdY03fvC01PyY8zaw+UI94QqjlrDisHpUH40IUPpC/NB0LwzL2aQOMkzT2NABEB
 AAHNME1hcmsgQ2F2ZS1BeWxhbmQgPG1hcmsuY2F2ZS1heWxhbmRAaWxhbmRlLmNvLnVrPsLA
 eAQTAQIAIgUCVAm7PAIbAwYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQW8LFb64PMh9f
 NAgAuc3ObOEY8NbZko72AGrg2tWKdybcMVITxmcor4hb9155o/OWcA4IDbeATR6cfiDL/oxU
 mcmtXVgPqOwtW3NYAKr5g/FrZZ3uluQ2mtNYAyTFeALy8YF7N3yhs7LOcpbFP7tEbkSzoXNG
 z8iYMiYtKwttt40WaheWuRs0ZOLbs6yoczZBDhna3Nj0LA3GpeJKlaV03O4umjKJgACP1c/q
 T2Pkg+FCBHHFP454+waqojHp4OCBo6HyK+8I4wJRa9Z0EFqXIu8lTDYoggeX0Xd6bWeCFHK3
 DhD0/Xi/kegSW33unsp8oVcM4kcFxTkpBgj39dB4KwAUznhTJR0zUHf63M7ATQRUCbs8AQgA
 y7kyevA4bpetM/EjtuqQX4U05MBhEz/2SFkX6IaGtTG2NNw5wbcAfhOIuNNBYbw6ExuaJ3um
 2uLseHnudmvN4VSJ5Hfbd8rhqoMmmO71szgT/ZD9MEe2KHzBdmhmhxJdp+zQNivy215j6H27
 14mbC2dia7ktwP1rxPIX1OOfQwPuqlkmYPuVwZP19S4EYnCELOrnJ0m56tZLn5Zj+1jZX9Co
 YbNLMa28qsktYJ4oU4jtn6V79H+/zpERZAHmH40IRXdR3hA+Ye7iC/ZpWzT2VSDlPbGY9Yja
 Sp7w2347L5G+LLbAfaVoejHlfy/msPeehUcuKjAdBLoEhSPYzzdvEQARAQABwsBfBBgBAgAJ
 BQJUCbs8AhsMAAoJEFvCxW+uDzIfabYIAJXmBepHJpvCPiMNEQJNJ2ZSzSjhic84LTMWMbJ+
 opQgr5cb8SPQyyb508fc8b4uD8ejlF/cdbbBNktp3BXsHlO5BrmcABgxSP8HYYNsX0n9kERv
 NMToU0oiBuAaX7O/0K9+BW+3+PGMwiu5ml0cwDqljxfVN0dUBZnQ8kZpLsY+WDrIHmQWjtH+
 Ir6VauZs5Gp25XLrL6bh/SL8aK0BX6y79m5nhfKI1/6qtzHAjtMAjqy8ChPvOqVVVqmGUzFg
 KPsrrIoklWcYHXPyMLj9afispPVR8e0tMKvxzFBWzrWX1mzljbBlnV2n8BIwVXWNbgwpHSsj
 imgcU9TTGC5qd9g=
In-Reply-To: <20261218151234.515633-1-sun4qemu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-SA-Exim-Connect-IP: 217.155.175.48
X-SA-Exim-Mail-From: mark.cave-ayland@ilande.co.uk
Subject: Re: [PATCH v3] target/sparc: implement TTE page-size for 32M/256M
 pages
X-SA-Exim-Version: 4.2.1 (built Sat, 13 Feb 2021 17:57:42 +0000)
X-SA-Exim-Scanned: Yes (on mail.ilande.co.uk)
Received-SPF: pass client-ip=2001:41c9:1:41f::167;
 envelope-from=mark.cave-ayland@ilande.co.uk; helo=mail.ilande.co.uk
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 15:12, Dmitry Pimenov wrote:

> USIV+ and T1 CPUs add 3-bit page size field, Size<2> (bit 48), in addition
> to Size<1:0> (bits 62:61) in the TTE per USIV+ and UltraSPARC T1 supplement
> manuals. This enables 32MB and 256MB page sizes on sun4v/Niagara QEMU
> guests.
> 
> On USIII and earlier UltraSPARC CPUs, bit 48 in the TTE is reserved per
> supplement and user manuals, so they are not affected.
> 
> This patch adds Size<2> support. It helps Solaris 10 and Illumos/OpenSolaris
> derivatives reach 256M TTE_PGSIZE on sun4v/Niagara with more than 1024M of
> RAM. Linux uses 256M TTE_PGSIZE on any guest with >=256M RAM.
> 
> AI-used-for: code
> Signed-off-by: Dmitry Pimenov <sun4qemu@gmail.com>
> Reviewed-by: Artyom Tarasenko <atar4qemu@gmail.com>
> ---
> Retested on fed0d8d56.
> This is the v3 version of the patch, code was reviewed by Artyom and remains
> unchanged from v2 per Mark's request:
> https://lore.kernel.org/qemu-devel/e4ffe1fa-a3f2-4182-af22-15f4421f48da@ilande.co.uk/
> "AI-used-for" trailer updated and synced to the current policies.
> 
>   target/sparc/cpu.h         |  4 +++-
>   target/sparc/ldst_helper.c |  9 +++++++--
>   target/sparc/mmu_helper.c  | 12 ++++++++++++
>   3 files changed, 22 insertions(+), 3 deletions(-)
> 
> diff --git a/target/sparc/cpu.h b/target/sparc/cpu.h
> index 3c1ba223eb..25381f0829 100644
> --- a/target/sparc/cpu.h
> +++ b/target/sparc/cpu.h
> @@ -307,7 +307,9 @@ enum {
>   #define TTE_SET_USED(tte)   ((tte) |= TTE_USED_BIT)
>   #define TTE_SET_UNUSED(tte) ((tte) &= ~TTE_USED_BIT)
>   
> -#define TTE_PGSIZE(tte)     (((tte) >> 61) & 3ULL)
> +#define TTE_PGSIZE_HI_BIT   (1ULL << 48)
> +#define TTE_PGSIZE(tte)     ((((tte) >> 61) & 3ULL) | \
> +                             (((tte) & TTE_PGSIZE_HI_BIT) >> 46))
>   #define TTE_PGSIZE_UA2005(tte)     ((tte) & 7ULL)
>   #define TTE_PA(tte)         ((tte) & 0x1ffffffe000ULL)
>   
> diff --git a/target/sparc/ldst_helper.c b/target/sparc/ldst_helper.c
> index 74d9cc1c96..7af11b2ae4 100644
> --- a/target/sparc/ldst_helper.c
> +++ b/target/sparc/ldst_helper.c
> @@ -186,7 +186,7 @@ static void demap_tlb(SparcTLBEntry *tlb, target_ulong demap_addr,
>                   /* demap page
>                      will remove any entry matching VA */
>                   mask = 0xffffffffffffe000ULL;
> -                mask <<= 3 * ((tlb[i].tte >> 61) & 3);
> +                mask <<= 3 * TTE_PGSIZE(tlb[i].tte);
>   
>                   if (!compare_masked(demap_addr, tlb[i].tag, mask)) {
>                       continue;
> @@ -217,7 +217,12 @@ static uint64_t sun4v_tte_to_sun4u(CPUSPARCState *env, uint64_t tag,
>           return sun4v_tte;
>       }
>       sun4u_tte = TTE_PA(sun4v_tte) | (sun4v_tte & TTE_VALID_BIT);
> -    sun4u_tte |= (sun4v_tte & 3ULL) << 61; /* TTE_PGSIZE */
> +    {
> +        uint64_t pgsz = TTE_PGSIZE_UA2005(sun4v_tte);
> +        sun4u_tte |= (pgsz & 3ULL) << 61; /* TTE_PGSIZE bits 61-62 */
> +        sun4u_tte |= (pgsz & 4ULL) ?
> +            TTE_PGSIZE_HI_BIT : 0; /* TTE_PGSIZE bit 48 */
> +    }
>       sun4u_tte |= CONVERT_BIT(sun4v_tte, TTE_NFO_BIT_UA2005, TTE_NFO_BIT);
>       sun4u_tte |= CONVERT_BIT(sun4v_tte, TTE_USED_BIT_UA2005, TTE_USED_BIT);
>       sun4u_tte |= CONVERT_BIT(sun4v_tte, TTE_W_OK_BIT_UA2005, TTE_W_OK_BIT);
> diff --git a/target/sparc/mmu_helper.c b/target/sparc/mmu_helper.c
> index 07ba25dfce..8544de097d 100644
> --- a/target/sparc/mmu_helper.c
> +++ b/target/sparc/mmu_helper.c
> @@ -830,6 +830,12 @@ void dump_mmu(CPUSPARCState *env)
>               case 0x3:
>                   mask = "  4M";
>                   break;
> +            case 0x4:
> +                mask = " 32M";
> +                break;
> +            case 0x5:
> +                mask = "256M";
> +                break;
>               }
>               if (TTE_IS_VALID(env->dtlb[i].tte)) {
>                   qemu_printf("[%02u] VA: %" PRIx64 ", PA: %llx"
> @@ -869,6 +875,12 @@ void dump_mmu(CPUSPARCState *env)
>               case 0x3:
>                   mask = "  4M";
>                   break;
> +            case 0x4:
> +                mask = " 32M";
> +                break;
> +            case 0x5:
> +                mask = "256M";
> +                break;
>               }
>               if (TTE_IS_VALID(env->itlb[i].tte)) {
>                   qemu_printf("[%02u] VA: %" PRIx64 ", PA: %llx"

Reviewed-by: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>


ATB,

Mark.


