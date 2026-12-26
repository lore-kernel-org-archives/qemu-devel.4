Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E26606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=AqB3TH0q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhU2P-0005Lt-J8; Sat, 26 Dec 2026 10:50:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU0B-0007FL-2T; Sat, 26 Dec 2026 10:48:21 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhU06-0006TB-V5; Sat, 26 Dec 2026 10:48:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798278905; bh=e8XzZKEOB1zQK4BJhWonjDVm8Bz72RLJYJddC1wychk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=AqB3TH0qzc/oBpeVpumuF+FEngJ49KPGrUqefmHzaqkCAnMFjxb5yM9AeEfCKnuW4
 DBefDeP4FodHQw8lr9Mi/e/YDYRlBDFP9lPP/vF19luySJ8ctw3l2il/ezi3rnAahM
 04L7PvbOtoNczQtK+ugoyswHa7rs2cd8df3MVdy/KHaxQ38Y0jCgHgUt/qxi/HMC1O
 a4FBNcjRah69fJh/1JXqHibWRtZi/aNEjMQJ6l+w9vSusViVieyjPsRe3mFVZYJvtz
 RHqbV7j8g9wbNX3OhbmoLLZ8E7amWnsfbHNeDcucxPmJH2umkj3HUdIXA+vZNdjQAx
 t2RABY7zcYnXA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 0581F1F5472;
 Sat, 26 Dec 2026 12:55:05 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id E2821480159;
 Sat, 26 Dec 2026 12:55:04 +0300 (MSK)
Message-ID: <94f6763c-befc-45d6-9422-68cffe51163b@tls.msk.ru>
Date: Sat, 26 Dec 2026 12:55:04 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] hw/ide/atapi: fix SIGFPE in ATAPI PIO reads after
 migration and reset
To: "Denis V. Lunev" <den@openvz.org>, qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, John Snow <jsnow@redhat.com>,
 Peter Lieven <pl@kamp.de>, Thomas Huth <thuth@redhat.com>,
 Hui Peng <benquike@gmail.com>, QEMU Stable <qemu-stable@nongnu.org>
References: <20261203124931.3371149-1-den@openvz.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261203124931.3371149-1-den@openvz.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 15:49, Denis V. Lunev wrote:
> Since 12289dc700d9 an ATAPI PIO read divides by cd_sector_size. It is 0
> after a migration in the middle of a PIO burst (issue #5087) and after a
> reset with a read in flight (issue #4512), and QEMU dies with SIGFPE.
> Both are 11.2 regressions.
> 
> A PIO read interrupted by migration still fails on the destination, as
> it did before 12289dc700. That needs more migration state and is left
> for later.
> 
> Signed-off-by: Denis V. Lunev <den@openvz.org>
> Cc: John Snow <jsnow@redhat.com>
> Cc: Peter Lieven <pl@kamp.de>
> Cc: Thomas Huth <thuth@redhat.com>
> Cc: Hui Peng <benquike@gmail.com>
> 
> Denis V. Lunev (2):
>    hw/ide/atapi: fix division by zero in cd_read_sector after migration
>    hw/ide: fix crash on reset during an ATAPI PIO read

It looks like this is a qemu-stable material (11.2.x).
I'm picking it up.

Please let me know if I should not.

Also, the second change (fix crash on reset) seems to be
relevant for older series too (10.0 & 11.1) - should I apply it to
these too - should we orphan buffered requests on reset there?

There's also

  cafb3d96254f hw/ide: revert the CHS translation on a hardware reset

I already asked about this one, whenever it should be picked up
for stable series or not, but got no answer.  It touches the place
area as "fix crash on reset" does.

Thanks,

/mjt

