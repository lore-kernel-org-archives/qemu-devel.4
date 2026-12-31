Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92750606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 01:53:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=BRB1dcjD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5Ky-0001FJ-P6; Wed, 30 Dec 2026 20:52:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xj5Fp-0006NB-BI; Wed, 30 Dec 2026 20:46:57 -0500
Received: from gate-dom.corpit.ru ([195.91.131.166])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xj5Fm-0001ia-A4; Wed, 30 Dec 2026 20:46:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798681609; bh=L0bSLEY327VYN6ZvBvDRN0sStAHKaXr4immCaSBoZcE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=BRB1dcjDz5HCsM1ntx++7i5rsFE+GywGXy+vb/33eWvve29qJt+kvDCA3BXPLi9Px
 ATk2xU5oVAEVQ0ClLwZcr3GefeA0gcUV2bsjnKVt+Pll9cS7fjBKckCzhvtcR7Duol
 4zeu3kP+BmvhQcDmjdcjXJbBcjgJOXkZ3947fuiPde6gecW6AkY+PCNVip3dxlRIxM
 DiTSixTaYo5Ng5HMVsFfp9kjflC+P38MnH0TlB4quAiMJMGHBKRqHTzZor66elpS7E
 R6pAPC4c8DbGocGa6VNDYilZ0aoRgQMAPBQ/ti6DIY2L9VDZECPlj0ARniFDDfBCq9
 m4GTKdzO25wkw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id CB1171F8468;
 Thu, 31 Dec 2026 04:46:49 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id B4E284822C8;
 Thu, 31 Dec 2026 04:46:49 +0300 (MSK)
Message-ID: <047b387d-4c78-4426-87fc-d3908f8e3929@tls.msk.ru>
Date: Thu, 31 Dec 2026 04:46:49 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] lsi53c895 driver fixes
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Fam Zheng <fam@euphon.net>,
 Fabiano Rosas <farosas@suse.de>, Darren Kenny <darren.kenny@oracle.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, QEMU Stable <qemu-stable@nongnu.org>
References: <20261221140639.16586-1-philmd@mailo.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261221140639.16586-1-philmd@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 17:06, Philippe Mathieu-Daudé wrote:
> v2: split in logical changes, simplify descriptions
> 
> v1: https://lore.kernel.org/qemu-devel/20261216214817.24679-1-deller@kernel.org/
> 
> Craig Lalley (7):
>    hw/scsi/lsi53c895a: Factor out lsi_reset_operating_registers()
>    hw/scsi/lsi53c895a: Do not reset SCSI bus on ISTAT0.SRST
>    hw/scsi/lsi53c895a: Keep DFIFO in sync with DBC
>    hw/scsi/lsi53c895a: Return SFBR on reads of register 0x08
>    hw/scsi/lsi53c895a: Implement the general-purpose timer
>    hw/scsi/lsi53c895a: Do not execute Select while STO is latched
>    tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST
> 
>   hw/scsi/lsi53c895a.c               | 184 ++++++++++++++++++++++++++---
>   tests/qtest/fuzz-lsi53c895a-test.c | 133 +++++++++++++++++++++
>   hw/scsi/trace-events               |   4 +
>   3 files changed, 307 insertions(+), 14 deletions(-)
Hi!

Should we pick something in there for the stable series
(maybe the whole thing?)  Or is lsi53c895a hopeless? :)

Thanks,

/mjt

