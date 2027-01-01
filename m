Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65AE8606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 22:35:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (4096-bit key, unprotected) header.d=ilande.co.uk header.i=@ilande.co.uk header.a=rsa-sha256 header.s=20220518 header.b=tCBP0vJJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjlDo-0008Et-Lo; Fri, 01 Jan 2027 17:35:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xjlDn-0008Eb-9L; Fri, 01 Jan 2027 17:35:39 -0500
Received: from mail.ilande.co.uk ([2001:41c9:1:41f::167])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xjlDl-00069k-Ll; Fri, 01 Jan 2027 17:35:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=ilande.co.uk; s=20220518; h=Subject:Content-Transfer-Encoding:Content-Type:
 In-Reply-To:From:References:Cc:To:MIME-Version:Date:Message-ID:Sender:
 Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
 :Resent-To:Resent-Cc:Resent-Message-ID;
 bh=poZo8Zh7gpys6MEuPlJpv5fsV/Jf4P39wSPx1a+X6y0=; b=tCBP0vJJJ/Roz2nU/WEsY1wuaz
 i/MiHrWW/SUz7BJQtli7/FgTJ0rMAD9nl6wV1a9zWvW3nub7KDeIphefdtTufbl2dcLrge1Y6fjWM
 ERUtQz63ZPtqvRLyHOwHn2+/rtek5G+kHFvqqZzG5CNknH47vk72OMma9SUAsgAWpcA5az6cJyEPh
 lRIhFy9OGgJLMHlJuKebHK1rObM1qnZSG8uS/SbDLvtMC/ykIFLERr3knGgWWkXrLuW50Hj+ZzaU+
 rb8YoB0/lMWijpcClb6o7Up0femBahxV1lcneCE/Rno0k1+xE+Y3hGDTm6w+9T9YzgynXBrOd+3sG
 GzgjLvOSH3UOVXPV85N1xWNIpXtvQbiq88p6Qd0Yp8p1sr+YEYy+nPqRk+xXxMAsLksjk76d3EvoK
 kfYwRt7TXWTmUIQiEGL4p4weyWSQWDEUFkAAVuz9/6Pn3zR22D2JixZFPRU2e6UCb28RR6ZfXawN1
 M8SLR0HBjA40CXNSlbbfTLJUM8/CahCHfcyTA0ZqqmiNoRVUGk999lckuWYVpfWNlVrIlAj0SSE6I
 I1NRL/4yuZZnwsBCeUAkI3EFfY34+EsOfrk2OjpuZ3cU8w9u+iFjf4qlt2bpYc45zZiqKVLjrW7l9
 BdCrE8kik40fhoFeFgRMkusoh/NKZI/yb4Jj4r500=;
Received: from [217.155.175.48] (helo=[192.168.50.160])
 by mail.ilande.co.uk with esmtpsa (TLS1.3) tls
 TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 (Exim 4.94.2)
 (envelope-from <mark.cave-ayland@ilande.co.uk>)
 id 1xjlCe-00FgyN-4v; Fri, 01 Jan 2027 22:34:28 +0000
Message-ID: <a3d05d60-0ccf-4947-b297-3e5b892459f0@ilande.co.uk>
Date: Fri, 1 Jan 2027 22:35:32 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org
Cc: Artyom Tarasenko <atar4qemu@gmail.com>,
 Aivars Kalvans <aivars.kalvans@gmail.com>, qemu-stable@nongnu.org
References: <20261229224623.28772-1-philmd@mailo.com>
 <dbb64241-37b8-4ea8-8151-383d0939e109@ilande.co.uk>
 <cb72b7f0-8f17-4eb0-ae52-4a41c1507005@mailo.com>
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
In-Reply-To: <cb72b7f0-8f17-4eb0-ae52-4a41c1507005@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 217.155.175.48
X-SA-Exim-Mail-From: mark.cave-ayland@ilande.co.uk
Subject: Re: [PATCH] target/sparc: Drop the IVEC trap request once the slot is
 free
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

On 31/12/2026 09:36, Philippe Mathieu-Daudé wrote:

> On 31/12/26 09:17, Mark Cave-Ayland wrote:
>> On 29/12/2026 22:46, Philippe Mathieu-Daudé wrote:
>>
>>> From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>>>
>>> cpu_check_irqs() leaves interrupt_index at TT_IVEC after the
>>> IVEC slot is freed if the highest pending interrupt level is
>>> lower than that of the interrupt trap being handled.
>>> CPU_INTERRUPT_HARD then stays set and the CPU would take an
>>> interrupt vector trap with no vector. Clear the stale request
>>> first.
>>>
>>> Cc: qemu-stable@nongnu.org
>>> Fixes: 23cf96e1971f ("Fix vector interrupt handling")
>>> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>>> ---
>>>   target/sparc/int64_helper.c | 4 ++++
>>>   1 file changed, 4 insertions(+)
>>>
>>> diff --git a/target/sparc/int64_helper.c b/target/sparc/int64_helper.c
>>> index dc2395c270ef..84a6e8c2aaee 100644
>>> --- a/target/sparc/int64_helper.c
>>> +++ b/target/sparc/int64_helper.c
>>> @@ -92,6 +92,10 @@ void cpu_check_irqs(CPUSPARCState *env)
>>>           return;
>>>       }
>>>       cs = env_cpu(env);
>>> +    if (env->interrupt_index == TT_IVEC) {
>>> +        env->interrupt_index = 0;
>>> +        cpu_reset_interrupt(cs, CPU_INTERRUPT_HARD);
>>> +    }
>>>       /*
>>>        * check if TM or SM in SOFTINT are set
>>>        * setting these also causes interrupt 14
>>
>> Interesting. This looks right as TT_IVEC generally requires its own handling due to 
>> its priority and the fact that it is actually an externally delivered interrupt. 
>> Could you add a brief comment in the code itself as well as the commit message, so 
>> that it's clear why the TT_IVEC case is different?
> 
>   /*
>    * TT_IVEC is raised by an external vector, not by a softint level, and
>    * taking the trap does not clear it. BUSY is clear, so it is stale.
>    */
> 
> And for description:
> 
> '''
> cpu_check_irqs() leaves interrupt_index at TT_IVEC after the
> IVEC slot is freed if the highest pending interrupt level is
> lower than that of the interrupt trap being handled.
> 
> A TT_IVEC request comes from outside the CPU and is tracked by
> ivec_status.BUSY. Taking the trap does not clear the request:
> sparc_cpu_do_interrupt() leaves both interrupt_index and
> CPU_INTERRUPT_HARD set. Once BUSY is cleared, the request is
> stale, and the CPU would take an interrupt vector trap with no
> vector. Clear the stale request first.
> '''
> 
> LGTY?
Yes, thanks. I'm in the process of preparing a qemu-sparc PR so if you can send a v2, 
I'll include it there.


ATB,

Mark.


