Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88DC606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 12:16:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=WI93oh4e
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjF45-0007qG-MC; Thu, 31 Dec 2026 07:15:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xjF42-0007ov-QO; Thu, 31 Dec 2026 07:15:27 -0500
Received: from gate-dom.corpit.ru ([195.91.131.166])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xjF40-0004Sb-9L; Thu, 31 Dec 2026 07:15:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798719319; bh=XlVvpQnklew8H1sFxDY2qf10YT3Qd76YKb2AbzmhOEE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=WI93oh4enHxPnIAXPMG2WFykoZomMsbnsMdWSzQWgnSWm+hWZosUoBIXgIVT50p/U
 h/91wgQ/d/3qtdBqnKwxSI9Iv/H6Sq5YT74xOeqDdIYGqhidw6Qm11Ze93cYAMa2an
 +2JwVeRaCjqQnYGN7l8uzKbhY6A1XGh3PIMr7MZnI14htgfBkm4AZKX3Cg6pxcNsAm
 Kdaf93wwMVLsaBPZ23R6BPaRldRC7OHom38A1mA3FJXpc/i6dbisvdn5EaQD9OJ6Nz
 dVA0ckn3ZxhpCW0kRGLCVh37a0ADySGOEwNoFBWrsn/BlRZZrc/PmiPs5g32q3aaCU
 tBfwe5W6youPg==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id B6FB01F850A;
 Thu, 31 Dec 2026 15:15:19 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 94E7448258B;
 Thu, 31 Dec 2026 15:15:19 +0300 (MSK)
Message-ID: <74731026-7e1d-4b70-b56a-4598afeddcc1@tls.msk.ru>
Date: Thu, 31 Dec 2026 15:15:19 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] lsi53c895 driver fixes
To: Helge Deller <deller@gmx.de>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@mailo.com>, qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Fam Zheng <fam@euphon.net>,
 Fabiano Rosas <farosas@suse.de>, Darren Kenny <darren.kenny@oracle.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, QEMU Stable <qemu-stable@nongnu.org>
References: <20261221140639.16586-1-philmd@mailo.com>
 <047b387d-4c78-4426-87fc-d3908f8e3929@tls.msk.ru>
 <d5946659-69c9-49b2-879c-ebe9b3d85307@mailo.com>
 <303ffc54-304f-4107-9b07-ccc0b4eaab9f@gmx.de>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <303ffc54-304f-4107-9b07-ccc0b4eaab9f@gmx.de>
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

On 12/31/26 12:39, Helge Deller wrote:
..
> If the patches apply cleanly to the stable series, I'd suggest to
> include all lsi53c895 patches for stable series.

It applies cleanly to 10.0.x too, and seems to be working fine.

Picked up.  Thanks!

/mjt

