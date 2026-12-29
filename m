Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3F1606A6B9
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 18:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=OUVZyKcm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xibmy-0002gV-O6; Tue, 29 Dec 2026 13:19:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xibmw-0002gF-HA; Tue, 29 Dec 2026 13:19:10 -0500
Received: from gate-dom.corpit.ru ([195.91.131.166])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xibmu-0000o9-0F; Tue, 29 Dec 2026 13:19:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798568336; bh=cnbojOUwcRopUmq6GGKQofRnWZeFPfSE4vWuL8Kswk0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=OUVZyKcmLhyZDxC0Xh01PCYe/D67amMuhBFR65osXMA8JoUquSQZi7qmK+y09ObnO
 YBOvR/rPzDm0ksLSQoKvuRF851TyIMrvZC/sHSBKLxgbJ9r+7HG29HKEXY6+oK3xVS
 QEaNEfAjtokLnmlMSW8X4egbQwV6uGeNA54HEbZ0Ds2KmFsEyPA1CHEmIDKpq8qFBk
 cjYgeShvQLHMCRu0ipH2fonUAbYrRu6YfZ//BDwHVnBxZwGJqAQ2Zftzdgsc9VfVnQ
 x5yxfKZDMNjt6sFp1PxGoax89pYZx9OkYMXwQXJzJnuvW9zoRVzKR8EDOdaPgBUCqP
 cePHzuGkC8/Kg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 220181F7F48;
 Tue, 29 Dec 2026 21:18:56 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 080894819A9;
 Tue, 29 Dec 2026 21:18:56 +0300 (MSK)
Message-ID: <35fe8714-d964-42fd-a45e-37da64eefe93@tls.msk.ru>
Date: Tue, 29 Dec 2026 21:18:55 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] virtio-snd: reject period_bytes == 0
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261202-fix-4998-v1-1-c903b2e6a465@linaro.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261202-fix-4998-v1-1-c903b2e6a465@linaro.org>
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

On 12/2/26 12:49, Manos Pitsidianakis wrote:
> Fixes: 9a0f03f81575168283e56dab51bc0f0a13894092 ("virtio-snd: period_bytes divides buffer_bytes")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4998

Should the previous commit, 9a0f03f81575, be back-ported to the older
stable releases too, with this follow-up fix?

Additionally, there were other changes in this area, such as:

259b58e68ed virtio-snd: cap maximum buffer_bytes to half a GiB
0d9843799c7 virtio-snd: don't allocate pcm_info zero-count buf
c50c39370cf virtio-snd: reject invalid feats in set_pcm_params
3d9c8c41d03 virtio-snd: add pcm_state_to_str()
21f87695e60 virtio-snd: convert virtio_error to error_report

(the latter two are due to the fact the former changes use
error_report).  But this grows quite fast, because the latter
needs some prior changes too.  Sigh.

Thanks,

/mjt

