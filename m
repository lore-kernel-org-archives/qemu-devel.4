Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27CDC606A683
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=A1OFlqn5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5TZ-0003u5-PF; Wed, 30 Dec 2026 21:01:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xj5TJ-0003md-UM; Wed, 30 Dec 2026 21:00:54 -0500
Received: from gate-dom.corpit.ru ([195.91.131.166])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xj5TH-0001K3-Uh; Wed, 30 Dec 2026 21:00:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798682447; bh=W8++/KwszTeZeIj7GCetrk05sHu4r9AQJebcCE2+t6Y=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=A1OFlqn5qEInXvxkYXB0rHAIFXosiEsseQ4bIwwbdAcrsh1DAbkfhLkayZNYY5ywf
 u4XQWXHmuMH9GQf0YC9PkxX5sDUiLejGlsnBF7B7BV8h/1mFzRJOtt9kIXGolVpPGp
 csQgEdTW4bX5Z9bNp/szpwMnkHBBr4f6WBEO+NRqTl62ZFGIxQH+gYHgKBZtJm7fW4
 iQ9VdVtc+XCQuvVXV+0koV8C3iILhaBX9dAC3Dg4ADLiWyCwqiTPZxVFKVzVrmFiEv
 jwQe868vdoqhl1Ljr4v1m5ixpb9aJDUKYpClyxTwuAGfCKjH0X1rmSjtiMynn4Ch+E
 tmotYxo5uXf2g==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 7D4AA1F846F;
 Thu, 31 Dec 2026 05:00:47 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 6D3EA4822D6;
 Thu, 31 Dec 2026 05:00:47 +0300 (MSK)
Message-ID: <d1a85629-60f3-4d33-ac09-511da7e09957@tls.msk.ru>
Date: Thu, 31 Dec 2026 05:00:47 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL v3 00/18] Linux user updates
To: TAKANO Mitsuhiro <takano32@gmail.com>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, Laurent Vivier <laurent@vivier.eu>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>, qemu-stable@nongnu.org
References: <20261220175217.13751-1-deller@kernel.org>
 <cb7ad3f2-d074-4a9f-b31b-e24accc383b4@tls.msk.ru>
 <179856431368.2535422.894450792550683833@gmail.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <179856431368.2535422.894450792550683833@gmail.com>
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/29/26 20:11, TAKANO Mitsuhiro wrote:
> Hi Michael,
> 
> the two that carry Cc: qemu-stable are the ones where I had checked
> which release introduced the bug while writing them: the
> getsockopt(SO_RCVTIMEO) regression (08dc3e240fc0) and the 32-bit
> msqid_ds layout (9e3df3019d21), both introduced in v11.1.0.
> 
> For the rest I had only the Fixes: commit and no release check, and I
> did not want to tag on a guess.  I have checked now:

There's nothing wrong with adding Cc: stable when you have Fixes: commit
but haven't checked which releases has that commit - I'll check on apply.

It's worse to not mark some change as good to have in stable series when
it is actually needed there.

> - SIOCGIFCONF (059c2f2cd773) has been broken since v0.15.0 (2011),
>    pidfd_send_signal and si_signo (cc054c6f139c) since v7.2.0, and
>    mprotect (7bdc1acc249b) and mremap (4c13048e02d9) since v8.1.0.
> - The setsockopt filter length check (f57d419241e7) goes back to
>    v1.7.0.
> - msgsnd, msgrcv and the setsockopt argument check (01b2aaf181d) have
>    no Fixes: commit; that code is older than the current releases.  The
>    *_STAT_ANY support and the second mremap check (b3046aed21d) are new
>    in this pull.
> 
> So there is nothing I want to hold back: please pick up whichever ones
> you think belong in stable.  That is fine with me.

Heh.  And this is the most tricky one: I can't "think" about which belongs
to where, because for this, I need real expertise in every subsystem, every
part of qemu, which I can't have due to my limited brain capacity :)
And this is why tagging stable patches is essential - when you change
something in an area of your expertise, you're in a much better position
to decide if this fix needs to be back-ported or not.  The rest is more
mechanical, but the first step is to understand which changes should
trigger an attention for the stable series.

Thank you!

/mjt

