Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3451F606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=DPKaOzRN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTvr-0006HD-9M; Sat, 26 Dec 2026 10:43:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTvS-0006A1-1c; Sat, 26 Dec 2026 10:43:18 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTvQ-0007wU-81; Sat, 26 Dec 2026 10:43:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798186633; bh=hfuQjwGEscjXD9iELhj30yCJUWTvGwPmXDUAuN2411U=;
 h=Date:Subject:From:To:Cc:References:In-Reply-To;
 b=DPKaOzRNVw91IjxApteMFI2024YSYzBEeKr7VSIysnZ/cT2Ea9bfnL4tI2rKUGmp6
 nYjhrFRJ/TSHYlCw2CgWbo4UWgx8/oK3JS4WH4Vo0dE6aZZRxMtHW1eQWzhz9Bv9QL
 +xe4BM5K6zBhLQ8SkDSvk5FDJz/IXuXokwjixq83sWfyIJDknhiRy0p3TRTw814y+d
 EkV8L0ooYA4VFSkoehqZ8i60Kafl4eOhtjeZ+PJat9sW4b5OmPylsDUhUbGugPWz3N
 0NpCgMPY51jMCAo+mOSWNEZ6h6YlLSPqW6N2JNYYbI1dtH7V1yudnxJeGrGZQSKm2f
 bMz/NiNmykTpg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 7CAEC1F3BD3;
 Fri, 25 Dec 2026 11:17:13 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 6AFF147FA55;
 Fri, 25 Dec 2026 11:17:13 +0300 (MSK)
Message-ID: <2580b7a6-87d1-4bb3-9e78-f1866596d269@tls.msk.ru>
Date: Fri, 25 Dec 2026 11:17:13 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: do not write mtype when msgrcv fails
From: Michael Tokarev <mjt@tls.msk.ru>
To: TAKANO Mitsuhiro <takano32@gmail.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261215145557.1170687-1-takano32@gmail.com>
 <82605211-9211-4152-b9df-c95d2fcc95bb@tls.msk.ru>
Content-Language: en-US, ru-RU
In-Reply-To: <82605211-9211-4152-b9df-c95d2fcc95bb@tls.msk.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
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

On 12/25/26 11:00, Michael Tokarev wrote:
> On 12/15/26 17:55, TAKANO Mitsuhiro wrote:
>> do_msgrcv() stores host_mb->mtype into the guest's buffer unconditionally,
>> so a failed call (EINVAL, E2BIG, ENOMSG, ...) still overwrites the mtype
>> field the caller set up, with whatever the uninitialised host buffer
>> holds.
>>
>> Write the mtype only when the host call returned a message, as bsd-user
>> already does.
>>
>> AI-used-for: code, tests
>> Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
>> ---
>>   linux-user/syscall.c                     |  4 +-
>>   tests/tcg/multiarch/linux/linux-msgrcv.c | 79 ++++++++++++++++++++++++
>>   tests/tcg/multiarch/meson.build          |  1 +
>>   3 files changed, 83 insertions(+), 1 deletion(-)
>>   create mode 100644 tests/tcg/multiarch/linux/linux-msgrcv.c
>>
>> diff --git a/linux-user/syscall.c b/linux-user/syscall.c
>> index d2a6cfb4547..2da396782d6 100644
>> --- a/linux-user/syscall.c
>> +++ b/linux-user/syscall.c
>> @@ -4453,7 +4453,9 @@ static inline abi_long do_msgrcv(int msqid, abi_long msgp,
>>           unlock_user(target_mtext, target_mtext_addr, ret);
>>       }
>> -    target_mb->mtype = tswapal(host_mb->mtype);
>> +    if (!is_error(ret)) {
>> +        target_mb->mtype = tswapal(host_mb->mtype);
>> +    }
>>   end:
>>       if (target_mb)
> 
> It's interesting that, when I cherry-picked this one (together with the
> test) to stable-11.1 series, the test - which checks for errno==ENOMSG -
> fails on sparc64 -- there, errno is EFAULT, not ENOMSG (the first test).
> No other architectures seems not affected. I'm not yet sure where this
> EFAULT (errno=14, "Bad address") comes from.  The code change seems to
> be valid.  Maybe there's some other change in 11.2 which is relevant
> here.  I don't see any mentions of msgrcv since its introduction in
> 524fa3408ed, in 2019. Lemme debug it...

It fails here in linux-user/syscall.c:

static inline abi_long do_msgrcv(int msqid, abi_long msgp,
                                  ssize_t msgsz, abi_long msgtyp,
                                  int msgflg)
{
     struct target_msgbuf *target_mb;
     char *target_mtext;
     struct msgbuf *host_mb;
     abi_long ret = 0;

     if (msgsz < 0) {
         return -TARGET_EINVAL;
     }

     if (!lock_user_struct(VERIFY_WRITE, target_mb, msgp, 0))
         return -TARGET_EFAULT;  <==== here

msgsz is 16, msgp is 4660.

+    struct msg m;
+    assert(msgrcv(id, &m, sizeof(m.mtext), 0, IPC_NOWAIT) == -1);

Now, I'm not sure how to run this test in the new framework :)

Thanks,

/mjt

