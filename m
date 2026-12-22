Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0411606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=UG23a+IQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfx5Z-0001v4-I7; Tue, 22 Dec 2026 05:27:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfx5W-0001ul-MB; Tue, 22 Dec 2026 05:27:22 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfx5U-0005mM-EX; Tue, 22 Dec 2026 05:27:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797935237; bh=0t739d7GhtJuJm3PTKEsqUvclzlDCPiyn5yB2JPRgd4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=UG23a+IQ4/6PWdU87TCTGChKH1+y3DSQQ6RMIwU67SqZLc+bqy+usuS375CznZg/X
 xtQMdlrGUZ0KNH0HajTFkr1ct1iAqOBT35cttz/hW10KsEV9XvSDlBo0F//K5dWDC2
 ISOCkE+foYb/eH/y3MR0gR2d+SCYj4aOctN5+zjJ1UP3OX65Ts+ojkxB/HHgLL96bw
 QotJqgd9bd0/YSW6mXHJj1muYynKvERzTPNba10snMv999KS2sDH2rCikBGOm67HxS
 +OVqhYR/9nFEynBUVcEDCtpXbqdfXxwtq9xwPDSrP5YKTJKQksRQAifdSnMZiBt0iV
 CnisYC8z8dnvw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 4F6F81F24E8;
 Tue, 22 Dec 2026 13:27:17 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 3859047E357;
 Tue, 22 Dec 2026 13:27:17 +0300 (MSK)
Message-ID: <cb7ad3f2-d074-4a9f-b31b-e24accc383b4@tls.msk.ru>
Date: Tue, 22 Dec 2026 13:27:17 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL v3 00/18] Linux user updates
To: Helge Deller <deller@kernel.org>,
 Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, TAKANO Mitsuhiro <takano32@gmail.com>,
 =?UTF-8?Q?Alex_R=C3=B8nne_Petersen?= <alex@alexrp.com>,
 Artemii Mashanov <ralerrdirsardx@gmail.com>,
 QEMU Stable <qemu-stable@nongnu.org>, Matt Turner <mattst88@gmail.com>
References: <20261220175217.13751-1-deller@kernel.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261220175217.13751-1-deller@kernel.org>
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

On 12/20/26 20:51, Helge Deller wrote:

> Linux user updates
> 
> Many patches for linux-user, add MAP_SHARED_VALIDATE, hppa stack- and vdso
> clock fixes, new QEMU_MMAP_TOP option and modify_ldt ABI fixes on x86-64.
> Additional parameter checking in setsockopt(), a target_time64_t alignment fix
> and some more syscall locking fixes.
> 

> Alex Rønne Petersen (2):
>    linux-user/mmap: reject writable MAP_SHARED_VALIDATE fragments
>    linux-user/mmap: fix MAP_SHARED_VALIDATE for guest page size != host
>      page size
> 
> Artemii Mashanov (2):
>    linux-user: honor dirfd for synthetic proc opens
>    linux-user/x86_64: fix modify_ldt ABI and lm handling
> 
> Matt Turner (2):
>    linux-user/hppa: export the vdso's clock functions
>    linux-user/hppa: lay out the initial stack as the kernel does
> 
> TAKANO Mitsuhiro (12):
>    linux-user: return the timeout from getsockopt(SO_RCVTIMEO,
>      SO_SNDTIMEO)
>    linux-user: lock the whole filter in setsockopt(SO_ATTACH_FILTER)
>    linux-user: validate the filter in setsockopt(SO_ATTACH_FILTER)
>    linux-user: lock msgsz bytes of the message in msgsnd
>    linux-user: check the ifc_buf pointer in SIOCGIFCONF
>    linux-user: reject a zero length after page rounding in mprotect
>    linux-user: return EINVAL when mremap's new_size rounds to zero
>    linux-user: check mremap's new_size against the host page size too
>    linux-user: do not write mtype when msgrcv fails
>    linux-user: add SEM_STAT_ANY, MSG_STAT_ANY and SHM_STAT_ANY
>    linux-user: convert si_signo in target_to_host_siginfo()
>    linux-user: align target_time64_t like a pair of longs

Ok, let's reply in the MR instead of each individual patch (series).

I'm picking up almost whole this MR to qemu-stable, especially all fixes from
TAKANO Mitsuhiro (12 in total, already replied to some), all fixes from
Artemii Mashanov (replied already) and all fixes from Alex Rønne Petersen
(already replied).

But NOT the two changes to linux-user/hppa from Matt Turner, at least not
for now.  For the vdso change - vdso changes are kind of difficult, b/c
I have to rebuild the resulting vdso files, so I'm asking if the change is
worth the hassle.  And the other change (stack layout) - I'm not sure it
should be picked up or not.

We have a prob with hppa buildds on Debian, which run on qemu-user, - qemu
often dies there, some packages can't be built for months.  So if these or
some other changes helps there, it will be great.

TAKANO Mitsuhiro, why do you Cc qemu-stable for some patches but not for the
others?  It feels like all this stuff should be picked up.

Thanks,

/mjt

