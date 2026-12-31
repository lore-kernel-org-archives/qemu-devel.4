Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43865606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 09:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=IxZnX52k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjCdJ-0005hO-Hg; Thu, 31 Dec 2026 04:39:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xjCdF-0005h1-MV
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 04:39:38 -0500
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <deller@gmx.de>) id 1xjCdD-0003GJ-T4
 for qemu-devel@nongnu.org; Thu, 31 Dec 2026 04:39:37 -0500
DKIM2-Signature: i=1; m=1; t=1798709974; mf=PGRlbGxlckBnbXguZGU+;
 rt=PHFlbXUtZGV2ZWxAbm9uZ251Lm9yZz4=; d=gmx.de;
 s=s31663417:rsa-sha256:hnwBCZ+zOf50NKO64Iwu6w1+YYbH
 nAqq7tWpGqQGQnuqnJp0a/srXMycxZCR00oh7pbFhVCNhJUvGkeBSPx12IOxSwY5AHyOO8GboW4
 p6pSDSyUWtyJtXhVEflZbe8y8o7TvToVfb8jZmZ/erDvVAUOiHTr1/tjQv00gyrLGu5uRRhN6pY
 SI7iX2ak8TIbmWX20QCwpYNJ+HTJmh4EhSzVlsSltD02p+v1dRHqiDJ8gzHeeZXAmoWthA17rMa
 gzeLPoAQuDBLj7rnSDY9e4o3aC0cEHCY9kCjygucIeygcok0qn1bB9+6eaLgncwGfqMhsVOeo+K
 QqEJPeqWvrcPBQ==;
Message-Instance: m=1; h=sha256: Ynh6KFkO0u6CuYsbx82YkVjkfe72PrQ15Pz0dsp662o=:
 +du0N8lkFxg3VNw0Utw3S1BaqL5QW38glxN9eNUC2eA=, sha512:
 3ZoSxIJzA2pCxu+Qqhxpwx8vKxVeA1GkYZMSUm6KII5Wck+vng1FgHM1NBR152CxgugmgFNHd8bKj08/Czdd0Q==:
 PCfOQf9QnDbBsClWDGg/0RpXmcesVM2qovDdAo58/tlif6nn51dOgGYPmQ9cFNRfXB1d0OWAGyyN8opcaFr9Pg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1798709963; x=1799314763; i=deller@gmx.de;
 bh=+du0N8lkFxg3VNw0Utw3S1BaqL5QW38glxN9eNUC2eA=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=IxZnX52kH4s0agoCL8dBrhAWm39ANldzyFs3+K6qhjAYD0fpY1Z1x5RXwlBWx66o
 VaeI7BpaXrUEcS1QgDFvrlyOCu9Bvfx4xHC3u8Fi5NgHC7MiQaWOfPSOEesnLyjA2
 nJMLjbRGM0laxtEYcIC9iBzsQgPQ1lxazmaZHAIjE5uP+0uKH/4liHXMsFyk69G2N
 iUJDCrlu7pZuZNoCXDNP/ewhQke1cwrzemYtaefO1GDncNjzb9+0kppVATLiBLVut
 jhapqnfF2JuciWZ13dm7bUX7m+giYjF6/Cu/NX8LVy7PAESd7tI5s9jqOXvYwthGL
 x7GEvprR6MPknS9Fow==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mi2Jn-1yEQmZ1uyn-00gRlw; Thu, 31
 Dec 2026 10:39:22 +0100
Message-ID: <303ffc54-304f-4107-9b07-ccc0b4eaab9f@gmx.de>
Date: Thu, 31 Dec 2026 10:39:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] lsi53c895 driver fixes
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 Michael Tokarev <mjt@tls.msk.ru>, qemu-devel@nongnu.org
Cc: Laurent Vivier <lvivier@redhat.com>, Fam Zheng <fam@euphon.net>,
 Fabiano Rosas <farosas@suse.de>, Darren Kenny <darren.kenny@oracle.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, QEMU Stable <qemu-stable@nongnu.org>
References: <20261221140639.16586-1-philmd@mailo.com>
 <047b387d-4c78-4426-87fc-d3908f8e3929@tls.msk.ru>
 <d5946659-69c9-49b2-879c-ebe9b3d85307@mailo.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <d5946659-69c9-49b2-879c-ebe9b3d85307@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:8c20UlsViIvmeJ8TL6nBoF4RhEZ3/Z0N5325NRmKT6fQqg0MuQa
 Ls8ZPeBiCsXv4mMey8E8Lix+4QXPkCodL/Eu3z3KiNUBVMGGr6lrg2pmHS6GGzLI04sIjm4
 mjOqzApeRt4sQJZDvKf0ZY287d23NWr6NqtyGKb3/kPZ0qzuFWrT8byxd/Yzc9AWObr7Wkg
 YeayYYvqe0/6bihctxcHg==
UI-OutboundReport: notjunk:1;M01:P0:A0cUPxA+yXw=;1dMSTGYzS8jIMghD9WiFx+MUiKa
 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
Received-SPF: pass client-ip=212.227.15.15; envelope-from=deller@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 10:24, Philippe Mathieu-Daud=C3=A9 wrote:
> On 31/12/26 02:46, Michael Tokarev wrote:
>> On 12/21/26 17:06, Philippe Mathieu-Daud=C3=A9 wrote:
>>> v2: split in logical changes, simplify descriptions
>>>
>>> v1: https://lore.kernel.org/qemu-devel/20261216214817.24679-1- deller@=
kernel.org/
>>>
>>> Craig Lalley (7):
>>> =C2=A0=C2=A0 hw/scsi/lsi53c895a: Factor out lsi_reset_operating_regist=
ers()
>>> =C2=A0=C2=A0 hw/scsi/lsi53c895a: Do not reset SCSI bus on ISTAT0.SRST
>>> =C2=A0=C2=A0 hw/scsi/lsi53c895a: Keep DFIFO in sync with DBC
>>> =C2=A0=C2=A0 hw/scsi/lsi53c895a: Return SFBR on reads of register 0x08
>>> =C2=A0=C2=A0 hw/scsi/lsi53c895a: Implement the general-purpose timer
>>> =C2=A0=C2=A0 hw/scsi/lsi53c895a: Do not execute Select while STO is la=
tched
>>> =C2=A0=C2=A0 tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST
>>>
>>> =C2=A0 hw/scsi/lsi53c895a.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 184 +++++++++++++++++++++++++=
+---
>>> =C2=A0 tests/qtest/fuzz-lsi53c895a-test.c | 133 +++++++++++++++++++++
>>> =C2=A0 hw/scsi/trace-events=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 4 +
>>> =C2=A0 3 files changed, 307 insertions(+), 14 deletions(-)
>> Hi!
>>
>> Should we pick something in there for the stable series
>> (maybe the whole thing?)=C2=A0 Or is lsi53c895a hopeless? :)
>=20
> Up to Helge, personally I wouldn't bother.

If the patches apply cleanly to the stable series, I'd suggest to
include all lsi53c895 patches for stable series.

Helge

