Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D17C606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 09:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=gdBsEbRJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjCaj-0004X9-Ba; Thu, 31 Dec 2026 04:37:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xjCaX-0004VH-MY; Thu, 31 Dec 2026 04:36:50 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xjCaV-0003KT-Nt; Thu, 31 Dec 2026 04:36:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798709803; bh=phwzEJ6XSPwt7c6YIPnk/BmQe6gxQGGtSQfkexMfzIc=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=gdBsEbRJRn5kqzEjpZQpQWqGT9no+iunWwr6K/wU1PEjzrhGfFJSd9Pn7hv0hIT1H
 DQ4EXLwqJ29uohHFjv7x85u7jLUw3c2g7oKHw9TFArJnzwpm/V6J7ek9vtCxmuGIpb
 3B+D5bdLfOUeqNjutqu6Tx34WPpUjowDJTIJPah4=
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Thu, 31 Dec 2026 10:36:43 +0100 (CET)
X-EA-Auth: znHCWlUeJ4SC2WVAdgyml1SPePkYRdkJ7Gl6WbWem/Ya2ME6iyqmAJa49V+SRpd2eyc6XCIG3VZMiBX+x/S7g5t+a/gXEQfY
Message-ID: <cb72b7f0-8f17-4eb0-ae52-4a41c1507005@mailo.com>
Date: Thu, 31 Dec 2026 10:36:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/sparc: Drop the IVEC trap request once the slot is
 free
To: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org
Cc: Artyom Tarasenko <atar4qemu@gmail.com>,
 Aivars Kalvans <aivars.kalvans@gmail.com>, qemu-stable@nongnu.org
References: <20261229224623.28772-1-philmd@mailo.com>
 <dbb64241-37b8-4ea8-8151-383d0939e109@ilande.co.uk>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Content-Language: en-US
In-Reply-To: <dbb64241-37b8-4ea8-8151-383d0939e109@ilande.co.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

On 31/12/26 09:17, Mark Cave-Ayland wrote:
> On 29/12/2026 22:46, Philippe Mathieu-Daudé wrote:
> 
>> From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>>
>> cpu_check_irqs() leaves interrupt_index at TT_IVEC after the
>> IVEC slot is freed if the highest pending interrupt level is
>> lower than that of the interrupt trap being handled.
>> CPU_INTERRUPT_HARD then stays set and the CPU would take an
>> interrupt vector trap with no vector. Clear the stale request
>> first.
>>
>> Cc: qemu-stable@nongnu.org
>> Fixes: 23cf96e1971f ("Fix vector interrupt handling")
>> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>> ---
>>   target/sparc/int64_helper.c | 4 ++++
>>   1 file changed, 4 insertions(+)
>>
>> diff --git a/target/sparc/int64_helper.c b/target/sparc/int64_helper.c
>> index dc2395c270ef..84a6e8c2aaee 100644
>> --- a/target/sparc/int64_helper.c
>> +++ b/target/sparc/int64_helper.c
>> @@ -92,6 +92,10 @@ void cpu_check_irqs(CPUSPARCState *env)
>>           return;
>>       }
>>       cs = env_cpu(env);
>> +    if (env->interrupt_index == TT_IVEC) {
>> +        env->interrupt_index = 0;
>> +        cpu_reset_interrupt(cs, CPU_INTERRUPT_HARD);
>> +    }
>>       /*
>>        * check if TM or SM in SOFTINT are set
>>        * setting these also causes interrupt 14
> 
> Interesting. This looks right as TT_IVEC generally requires its own 
> handling due to its priority and the fact that it is actually an 
> externally delivered interrupt. Could you add a brief comment in the 
> code itself as well as the commit message, so that it's clear why the 
> TT_IVEC case is different?

  /*
   * TT_IVEC is raised by an external vector, not by a softint level, and
   * taking the trap does not clear it. BUSY is clear, so it is stale.
   */

And for description:

'''
cpu_check_irqs() leaves interrupt_index at TT_IVEC after the
IVEC slot is freed if the highest pending interrupt level is
lower than that of the interrupt trap being handled.

A TT_IVEC request comes from outside the CPU and is tracked by
ivec_status.BUSY. Taking the trap does not clear the request:
sparc_cpu_do_interrupt() leaves both interrupt_index and
CPU_INTERRUPT_HARD set. Once BUSY is cleared, the request is
stale, and the CPU would take an interrupt vector trap with no
vector. Clear the stale request first.
'''

LGTY?

> 
> 
> ATB,
> 
> Mark.
> 
> 




