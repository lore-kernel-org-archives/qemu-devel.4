Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35683606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=lRqtfsAu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVYp-000627-NQ; Tue, 29 Dec 2026 06:40:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xiVYn-0005zG-AS; Tue, 29 Dec 2026 06:40:09 -0500
Received: from msg-3.mailo.com ([213.182.54.8] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>)
 id 1xiVYl-0002Uv-Af; Tue, 29 Dec 2026 06:40:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798544402; bh=//nsxRxBo7EmhGhsbwMX7AXzyhBqqlZ098Y2lfmkT/4=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=lRqtfsAu8209hrqh8SQhmewaW46YKfoqJUP1Cu3nBCjtPCf/PaNWjKrw+SwlrrV6Q
 kPgxSon5/Junbx2AeUSaJlRw3upJsAmWuiXSswaigrmy9fftVYf/VCuk1FR3KC2Rxe
 ptn3THXQba3Cb5HCrYZE5gVjBV/okCNF81thjZrg=
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 12:40:02 +0100 (CET)
X-EA-Auth: Jf8B4jDat/UXske02hvR0s33SxIVLQsQSSuZ9ptAbYiS4fnItPWWab7ry6GYYpVftqCteGujoWKLZUFOe6WClow4VylZA3Go
Message-ID: <f79e71a3-a215-4983-ac46-b235e5077e03@mailo.com>
Date: Tue, 29 Dec 2026 12:40:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/arm: Include the overflowing event in PMU timer
 delays
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-devel@nongnu.org, Aaron Lindsay <aaron@os.amperecomputing.com>,
 qemu-arm@nongnu.org
References: <20261119221321.62258-1-philmd@oss.qualcomm.com>
 <CAFEAcA_NtE1uBQTvaobWkGbG4daHMD8e9vQ_4OcB-djf0swwgA@mail.gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <CAFEAcA_NtE1uBQTvaobWkGbG4daHMD8e9vQ_4OcB-djf0swwgA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.8; envelope-from=philmd@mailo.com;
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

On 17/12/26 18:57, Peter Maydell wrote:
> On Thu, 19 Nov 2026 at 22:13, Philippe Mathieu-Daudé
> <philmd@oss.qualcomm.com> wrote:
>>
>> pmevcntr_op_finish() passes the number of events remaining minus
>> one. When it reaches zero, the instruction event converts that to
>> a zero delay and no timer is armed. Add the overflowing event to
>> avoid the last event leaving the PMU interrupt pending forever.
>>
>> Fixes: 4e7beb0cc0f3 ("target/arm: Add a timer to predict PMU counter overflow")
>> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>> ---
>>   target/arm/cpregs-pmu.c | 7 ++++++-
>>   1 file changed, 6 insertions(+), 1 deletion(-)
>>
>> diff --git a/target/arm/cpregs-pmu.c b/target/arm/cpregs-pmu.c
>> index 46df6597b1ab..9e27c38f855f 100644
>> --- a/target/arm/cpregs-pmu.c
>> +++ b/target/arm/cpregs-pmu.c
>> @@ -106,7 +106,12 @@ static uint64_t instructions_get_count(CPUARMState *env)
>>   static int64_t instructions_ns_per(uint64_t icount)
>>   {
>>       assert(icount_enabled() == ICOUNT_PRECISE);
>> -    return icount_to_ns((int64_t)icount);
>> +    /*
>> +     * The caller passes the events left minus one, and a zero result is
>> +     * not armed: with a timer due exactly when the count is reached, the
>> +     * last event would raise no interrupt.  Wait for the overflowing one.
>> +     */
>> +    return icount_to_ns((int64_t)(icount + (icount != UINT64_MAX)));
> 
> The documentation of the pm_event ns_per_count method says:
> 
>      /*
>       * Return how many nanoseconds it will take (at a minimum) for count events
>       * to occur. A negative value indicates the counter will never overflow, or
>       * that the counter has otherwise arranged for the overflow bit to be set
>       * and the PMU interrupt to be raised on overflow.
>       */
> 
> What does it mean for this method to be called with a zero argument?
> "Time for no events to occur" would be 0 for everything, presumably.
> If 0 is supposed to mean something here we should document that.
> 
> cycles_ns_per() also returns 0 for a 0 input -- is that case wrong also?
> 
> I haven't looked too closely at the code, but maybe the problem
> is in the caller? If we've exactly hit the point where the counter
> overflows, shouldn't we handle that immediately, rather than
> setting a timer in the future ?
Yes you are right, a count of 0 should not be passed (nothing to handle
immediately), so caller is at fault here.

Not yet sure how to handle bit 31 carry out to detect not to fire
overflow in pmccntr_op_start() (PMCRLC bit not set).

Indeed cycle event has the same bug, I'll include the fix in v2.



