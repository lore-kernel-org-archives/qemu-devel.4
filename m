Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8881606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 05:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=SxmvrVMT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiPy6-0005a1-IQ; Tue, 29 Dec 2026 00:41:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xiPy4-0005Zg-3P
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 00:41:52 -0500
Received: from gate-dom.corpit.ru ([195.91.131.166])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xiPy1-00029f-5Q
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 00:41:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798522900; bh=j4uvPp32phXdDGchh3MN38+XLFfFvLbNaubi4trkSbc=;
 h=Date:From:Subject:To:Cc:References:In-Reply-To;
 b=SxmvrVMTRLdi7dvpwFRngivy5EVeT4T171TypsPx3xIK4fu/h3zw9M/lgcDq/PPsd
 cJ4V4yEw9eeB18vyU90QhRikH2jv9p9P1GZyCFjg/P30lOBcrIiVq/y0IJ3CjwZJyT
 a6e5Bfxr+cIpJ2sp5TlRY592P1uKs/l4Cp8atBPovq0q5Pfn6NlV1akeSom6EfWqsE
 Kfqu/3nkZnOE9/uf072UEwGNZWwbHqWwbcX0KcJVt9Yu6tBnGIxZSdTJ5zRpLc8OcH
 1FwMssWwaeOREC7PW7uO5ulwZPbC2GBKh2adQcNY1QgPKMcoVtjgPIH32yLXybqnD+
 1PyTmALhq1Xdg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id B9DAA1F7BB6;
 Tue, 29 Dec 2026 08:41:40 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id A883D4814E0;
 Tue, 29 Dec 2026 08:41:40 +0300 (MSK)
Message-ID: <81299401-f9b7-45a2-b2c5-c8d23cc5030f@tls.msk.ru>
Date: Tue, 29 Dec 2026 08:41:40 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Michael Tokarev <mjt@tls.msk.ru>
Subject: Re: [PATCH] linux-user: add SEM_STAT_ANY, MSG_STAT_ANY and
 SHM_STAT_ANY
To: Helge Deller <deller@gmx.de>, TAKANO Mitsuhiro <takano32@gmail.com>,
 qemu-devel@nongnu.org
Cc: Laurent Vivier <laurent@vivier.eu>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261215145713.1171595-1-takano32@gmail.com>
 <c48d0cfa-5205-49a5-8a49-9670c2c532a3@tls.msk.ru>
 <c1862f9c-73f8-4195-bf2d-9b766746828c@gmx.de>
Content-Language: en-US, ru-RU
In-Reply-To: <c1862f9c-73f8-4195-bf2d-9b766746828c@gmx.de>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/28/26 00:32, Helge Deller wrote:
...
>> linux-sysv-stat-any: linux-sysv-stat-any.c:105: test: Assertion `idx != -1' failed.
> 
> I built the testcase in a alpha chroot (with qemu git head), and did not face this
> test failure ?
> Any idea/tree to reproduce?

The original test which fails is build-LEGACY.  It builds and runs qemu on debian
11 bullseye (docker.io/library/debian:11-slim).  This test got dropped lately.

https://gitlab.com/qemu-project/qemu/-/jobs/19335319381

I'm including the change now with today qemu stable series, with the failing
test, it should be okay.  Hopefully we'll fix the test later when more time
will be available (I'm in rush now).

Thanks,

/mjt

