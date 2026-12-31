Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04E8606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (4096-bit key, unprotected) header.d=ilande.co.uk header.i=@ilande.co.uk header.a=rsa-sha256 header.s=20220518 header.b=KAobSt25
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjBGy-0005tl-KX; Thu, 31 Dec 2026 03:12:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xjBGm-0005t1-Ay; Thu, 31 Dec 2026 03:12:22 -0500
Received: from mail.ilande.co.uk ([2001:41c9:1:41f::167])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xjBGk-000890-5R; Thu, 31 Dec 2026 03:12:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ilande.co.uk; s=20220518; h=Subject:Content-Transfer-Encoding:Content-Type:
 In-Reply-To:From:References:Cc:To:MIME-Version:Date:Message-ID:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID;
 bh=dKxDbEgvR1XBn5bPhaslW0YgBPQ17yirvM+Pzf2CTos=; b=KAobSt254Wwz2Kl8nJLRKRQRgX
 O9F/X/gKDPxzsKZM8TXi1SmtwU8TQpM/36CF4gMiIrm0X0hMzhD/Qg+EwI16YLaJcQ8lvs5weZ2Pd
 vLdYzQqEGeXLEPsmrVWfeQxDfQVp+Jwzq07lPE1K3+7VYP45Zu5eZeTul33DUmILPBNIWGu0Dgywo
 sMtM6izKw9ifl7FfB8Z/uTOsemgiPUPN6HQH12+sv43EDHo057xkcwC+g+LIUDqudfR52oC5y3ccG
 XY7zt1+Zn8n1HUY7VjbHSNNURMAdx5BWbm8fljxZBIqh2XJ8bPStK8cRYt6sDHf0wPh4vlhx2xZOB
 MHJa9emJqJAm0ofCvJglMORXmMiJIP/T/0pm5cVFK2B1HkNKsIIkHUXlu2YV5GSUMm4AvTjGsrDJW
 +x3PUv9Dkm7UuScCWWf7YLHyoSc6W+IzYkTzLxapOY9EefAhNAJxa3dzhlgF9YzsCeGSdP7TZJUWN
 pA3Y3awcx9KFMu7nHRJXmT3jM6O8+aIqPCnPlDfjko4sNPtqMmYlVqhQOFvkaiAchT8D/3l229DT4
 GLi7FMqvVIphQixH6e43955JY3LYg//GUwC0lRlc80xrUGxgDeXjSzK3KQN0kgNneEBOyqU6xS1jj
 /7++Hcca+apd47TEJ405rvPR3nNbDf27s/FXWTYX4=;
Received: from [217.155.175.48] (helo=[192.168.50.160])
 by mail.ilande.co.uk with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.94.2)
 (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xjBFX-00FTHa-Cy; Thu, 31 Dec 2026 08:11:03 +0000
Message-ID: <85f13404-7af7-41f1-b88b-4cc6efa792ca@ilande.co.uk>
Date: Thu, 31 Dec 2026 08:12:05 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Brad Smith <brad@comstyle.com>, qemu-devel@nongnu.org
Cc: Philippe =?unknown-8bit?Q?Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-stable@nongnu.org
References: <azL8YbuECkTYGAy6@humpty.home.comstyle.com>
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
In-Reply-To: <azL8YbuECkTYGAy6@humpty.home.comstyle.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 217.155.175.48
X-SA-Exim-Mail-From: mark.cave-ayland@ilande.co.uk
Subject: Re: [PATCH v2] hw/pci-host/sabre: do not overwrite an active
 interrupt request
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

On 29/12/2026 00:18, Brad Smith wrote:

> pci_sabre_set_irq() can overwrite irq_request for a PCI slot while an
> earlier interrupt is still active. If the CPU has not taken the earlier
> interrupt, the new request is lost, and clearing the earlier request is
> ignored.
> 
> Hold the new request while irq_request is active, as the OBIO branch
> does. Once the active request is cleared, sabre_check_irqs() delivers
> the held interrupt, since pci_irq_in keeps the line level.
> 
> Commit 9625036d14bd ("sparc64: fix loosing interrupts") added this check
> for OBIO only.
> 
> Fixes: 9625036d14bd ("sparc64: fix loosing interrupts")
> Signed-off-by: Brad Smith <brad@comstyle.com>
> Cc: qemu-stable@nongnu.org
> Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
> v2: reworded second paragraph (Philippe)
> 
>   hw/pci-host/sabre.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/hw/pci-host/sabre.c b/hw/pci-host/sabre.c
> index cd2328ad53fb6..b8c73a8876cdc 100644
> --- a/hw/pci-host/sabre.c
> +++ b/hw/pci-host/sabre.c
> @@ -308,7 +308,8 @@ static void pci_sabre_set_irq(void *opaque, int irq_num, int level)
>       if (irq_num < 32) {
>           if (level) {
>               s->pci_irq_in |= 1ULL << irq_num;
> -            if (s->pci_irq_map[irq_num >> 2] & PBM_PCI_IMR_ENABLED) {
> +            if ((s->irq_request == NO_IRQ_REQUEST)
> +                && (s->pci_irq_map[irq_num >> 2] & PBM_PCI_IMR_ENABLED)) {
>                   sabre_set_request(s, irq_num);
>               }
>           } else {

Looks right to me. I wonder if this could be behind the cause of virtio interrupts 
being dropped under high load which has been reported to me, but I have been unable 
to reproduce locally. Anyhow:

Reviewed-by: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>


ATB,

Mark.


