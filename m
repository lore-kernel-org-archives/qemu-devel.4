Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046D8606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 23:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=j/zKo4h8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiKB6-0003jA-TO; Mon, 28 Dec 2026 18:30:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xiKAz-0003ig-Ue; Mon, 28 Dec 2026 18:30:52 -0500
Received: from msg-4.mailo.com ([213.182.54.15] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xiKAx-0001sx-F1; Mon, 28 Dec 2026 18:30:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798500643; bh=ZBTG2bkUNAH0G7VfQSZynCIls+gVLxD30y5nTVmGzrY=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=j/zKo4h8j4oJQ6zsNVkHMqLel34iHrcha7nHA0rUA0eQLNKorD6/VZhq0O8R0npdu
 Ep4OMRL4od8ioUOdBJm/+4dfUmulQ7kIc0wBk7HPrfQBHYMYyHgLJ+39G/VdLp1kFN
 gHTBh+4mMTexXKU0QIkgZrd+Ob4uJSyTPF/ngD1k=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 00:30:43 +0100 (CET)
X-EA-Auth: NsRjAlOA8rMWAth4EIl+q3P6AB2ZVnELXuu9WyoqTrlaxKZQhc26oEhfzmt70rtN6HgTCtvlWsC1XLkM6tyLmRfIaFIEJNvs
Message-ID: <55704bad-36a5-4502-8332-b04d99995f08@mailo.com>
Date: Tue, 29 Dec 2026 00:30:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] accel/tcg: Yield round-robin execution when
 another vCPU wakes
Content-Language: en-US
To: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>, Ashish Anand
 <ashish.a6@samsung.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org, =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261119225514.4080-1-philmd@oss.qualcomm.com>
 <20261119225514.4080-2-philmd@oss.qualcomm.com>
 <7cca3a47-5a9d-429e-8049-004a8f258d00@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <7cca3a47-5a9d-429e-8049-004a8f258d00@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.15; envelope-from=philmd@mailo.com;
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20/11/26 20:38, Richard Henderson wrote:
> On 11/19/26 14:55, Philippe Mathieu-Daudé wrote:
>> An interrupt or inline run_on_cpu callback can wake another CPU
>> that shares the sender's host thread. End the current slice in
>> both paths so the target can run promptly.
> 
> Why?

The woken vCPU otherwise waits until the current one stops.

IOW we want to promptly wake a sleeping vCPU (in our case WFI,
waking up late; ending the slice makes it come sooner -- at the
cost of an extra switch).

Without icount, that can take until the 100 ms round-robin timer.

> Isn't this going to interfere with icount/replay?

Replay shouldn't be affected, as it refuses more than one CPU,
and this code only acts when one vCPU wakes another, so never
triggerred.

With icount, instructions are still counted exactly, but slices
end earlier, so multi-CPU guests interleave differently than before
(which isn't garanteed by HW anyway). That means comparing instruction
traces generated before this change will differ, but we do not offer
such stability AFAICT (not documented nor explicit).

> r~
> 
>>
>> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>> ---
>>   accel/tcg/tcg-accel-ops.c | 3 +++
>>   cpu-common.c              | 3 +++
>>   2 files changed, 6 insertions(+)
>>
>> diff --git a/accel/tcg/tcg-accel-ops.c b/accel/tcg/tcg-accel-ops.c
>> index 61e0051b53be..ec4e3577ead1 100644
>> --- a/accel/tcg/tcg-accel-ops.c
>> +++ b/accel/tcg/tcg-accel-ops.c
>> @@ -107,6 +107,9 @@ void tcg_handle_interrupt(CPUState *cpu, int mask)
>>           qemu_cpu_kick(cpu);
>>       } else {
>>           qatomic_set(&cpu->neg.icount_decr.u16.high, -1);
>> +        if (current_cpu && current_cpu != cpu) {
>> +            cpu_exit(current_cpu);
>> +        }
>>       }
>>   }
>> diff --git a/cpu-common.c b/cpu-common.c
>> index adb76b3a786c..d518d1f40e81 100644
>> --- a/cpu-common.c
>> +++ b/cpu-common.c
>> @@ -148,6 +148,9 @@ void do_run_on_cpu(CPUState *cpu, run_on_cpu_func 
>> func, run_on_cpu_data data,
>>       if (qemu_cpu_is_self(cpu)) {
>>           func(cpu, data);
>> +        if (current_cpu && current_cpu != cpu) {
>> +            cpu_exit(current_cpu);
>> +        }
>>           return;
>>       }
> 
> 




