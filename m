Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AA5606A333
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=ed2QCsEN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfwgC-0003sL-71; Tue, 22 Dec 2026 05:01:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfwgA-0003s1-JU; Tue, 22 Dec 2026 05:01:10 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfwg7-0003Xp-Q0; Tue, 22 Dec 2026 05:01:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797933656; bh=FHQNfL6Ffzh6bZnhAE3VAT04HFjyP/kxms2VJ++u3+U=;
 h=Date:Subject:To:References:Cc:From:In-Reply-To;
 b=ed2QCsENevxM5W77PEHD8pHjO1U9UXAa6AMZrHyRKu2eS9h9ICYY8dv6EySsu0dDv
 408Z4CWJtBGnHqaaLvqHfLKAu/crqwHqGH/zXKTa/ml4Z++gEzI3YQO/Kvl98a7sfq
 Lq/YWHs9GePAPp3sseRMhz7Wp0+B3tJHrPYgerKzhnECVRegcWbeJQUk3je0W61XZZ
 RlWay4taybiOHM62RvNKJkX+cQR8GLMCahLFqK9Mqu6ECF/pjDzp1KKnFNqA+6p6u+
 8ZLgxpxG5NI61Y5pm+v3ctPToax8+H1boHcvi8Dhvst7zXbJiDbQRHeP3uhI4LFdpi
 ZB1VdFnOJD5Yw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id C45CA1F24CA;
 Tue, 22 Dec 2026 13:00:56 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id B785A47E335;
 Tue, 22 Dec 2026 13:00:56 +0300 (MSK)
Message-ID: <7e19e986-847c-44f5-a2bc-a5eee5e83fda@tls.msk.ru>
Date: Tue, 22 Dec 2026 13:00:56 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/2] linux-user/mmap: fix a few MAP_SHARED_VALIDATE +
 mismatched page size bugs
To: =?UTF-8?Q?Alex_R=C3=B8nne_Petersen?= <alex@alexrp.com>,
 qemu-devel@nongnu.org
References: <20261211065707.472451-1-alex@alexrp.com>
Content-Language: en-US, ru-RU
Cc: QEMU Stable <qemu-stable@nongnu.org>
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261211065707.472451-1-alex@alexrp.com>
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

On 12/11/26 09:57, Alex Rønne Petersen wrote:
> This fixes a few bugs related to file mappings using MAP_SHARED_VALIDATE
> when guest page size differs from host page size. We encountered this
> problem for sparc64-linux in Zig's x86_64-linux CI.
> 
> Changes in v2:
> - Use MAP_PRIVATE for anonymous stand-in mappings instead of merely
>    turning MAP_SHARED_VALIDATE into MAP_SHARED.
> 
> v1: https://lore.kernel.org/qemu-devel/20261208162237.307061-1-alex@alexrp.com/
> 
> Alex Rønne Petersen (2):
>    linux-user/mmap: reject writable MAP_SHARED_VALIDATE fragments
>    linux-user/mmap: fix MAP_SHARED_VALIDATE for guest page size != host
>      page size

I'm picking this up for the stable qemu series.
Please let me know if I should not.

Thanks,

/mjt

