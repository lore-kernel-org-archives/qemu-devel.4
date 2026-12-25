Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE943606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=YgWdgSdo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTtF-000144-71; Sat, 26 Dec 2026 10:41:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTt6-00011n-Qf; Sat, 26 Dec 2026 10:40:52 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTt4-000355-MI; Sat, 26 Dec 2026 10:40:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798207576; bh=PmU/pbnl9HL6C/gCAhBkFRROOUwPVJitet4nOhdQC64=;
 h=Date:Subject:From:To:Cc:References:In-Reply-To;
 b=YgWdgSdo0tA2Ro/vTJr4bTtFg5FHtZDPIpXEtqQJ4IvsQpVCLmsyQzPvFGSE/gxZK
 gvsOzcq8nFe8muSqWLVTFfnvaOu9ByFuc4+9oQy7+DAlbKrmeQmoCzqkVBABPcPOAd
 Og0V8xfO8z43pu6FGMKfPIN+FfauaZ0JLyqWReZTgaziVREPtidx4mI2GQT8CXDjJA
 7uIntRsyp6FieZ7TCxT0otsqK+km6gELoZJAifF4rjyO0A4azZMJoAZw95G/oOq+ME
 PY2/OtaG37PP8PfzW9AU1lUjMRLp14A6Hb4eFHDYXQMgx9Hc/djd8KocZqAfxSqDZp
 O2WSOmMTgLqPw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 47AA31F40D5;
 Fri, 25 Dec 2026 17:06:16 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 2F69547FBDD;
 Fri, 25 Dec 2026 17:06:16 +0300 (MSK)
Message-ID: <cee36cc8-3756-41ea-95ff-c8a08f7fe235@tls.msk.ru>
Date: Fri, 25 Dec 2026 17:06:16 +0300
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
 <2580b7a6-87d1-4bb3-9e78-f1866596d269@tls.msk.ru>
Content-Language: en-US, ru-RU
In-Reply-To: <2580b7a6-87d1-4bb3-9e78-f1866596d269@tls.msk.ru>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/25/26 11:17, Michael Tokarev wrote:
..
>> It's interesting that, when I cherry-picked this one (together with the
>> test) to stable-11.1 series, the test - which checks for errno==ENOMSG -
>> fails on sparc64 -- there, errno is EFAULT, not ENOMSG (the first test).
>> No other architectures seems not affected. I'm not yet sure where this
>> EFAULT (errno=14, "Bad address") comes from.  The code change seems to
>> be valid.  Maybe there's some other change in 11.2 which is relevant
>> here.  I don't see any mentions of msgrcv since its introduction in
>> 524fa3408ed, in 2019. Lemme debug it...
> 
> It fails here in linux-user/syscall.c:
> 
> static inline abi_long do_msgrcv(int msqid, abi_long msgp,
>                                   ssize_t msgsz, abi_long msgtyp,
>                                   int msgflg)
> {
>      struct target_msgbuf *target_mb;
>      char *target_mtext;
>      struct msgbuf *host_mb;
>      abi_long ret = 0;
> 
>      if (msgsz < 0) {
>          return -TARGET_EINVAL;
>      }
> 
>      if (!lock_user_struct(VERIFY_WRITE, target_mb, msgp, 0))
>          return -TARGET_EFAULT;  <==== here
> 
> msgsz is 16, msgp is 4660.
> 
> +    struct msg m;
> +    assert(msgrcv(id, &m, sizeof(m.mtext), 0, IPC_NOWAIT) == -1);
> 
> Now, I'm not sure how to run this test in the new framework :)
Actually it fails the same way on master too.
And I wonder how it passed the tests.

/mjt

