Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B5FB606A31F
	for <qemu-devel@archiver.kernel.org>; Mon, 28 Dec 2026 01:59:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xi00m-0005GZ-6a; Sun, 27 Dec 2026 20:58:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <prcups@krgm.moe>) id 1xi00k-0005GJ-3f
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 20:58:54 -0500
Received: from krgm.moe ([103.47.186.116])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <prcups@krgm.moe>) id 1xi00i-0000k7-4V
 for qemu-devel@nongnu.org; Sun, 27 Dec 2026 20:58:53 -0500
Received: from yuno-loong.localnet (unknown [114.242.206.180])
 by krgm.moe (Postfix) with ESMTPSA id 1AA7A818;
 Mon, 28 Dec 2026 07:28:45 +0530 (IST)
From: SignKirigami <prcups@krgm.moe>
To: qemu-devel@nongnu.org
Cc: BiboMaomaobibo@loongson.cn, "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: loongarch64: KVM support in TCG
Date: Mon, 28 Dec 2026 09:57:25 +0800
Message-ID: <odXS4upcTRyEBW5_LLfYWg@krgm.moe>
In-Reply-To: <20261227081507-mutt-send-email-mst@kernel.org>
References: <20261227081507-mutt-send-email-mst@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=103.47.186.116; envelope-from=prcups@krgm.moe;
 helo=krgm.moe
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026=E5=B9=B412=E6=9C=8827=E6=97=A5=E6=98=9F=E6=9C=9F=E6=97=A5 =E4=B8=AD=
=E5=9B=BD=E6=A0=87=E5=87=86=E6=97=B6=E9=97=B4 21:25:36=EF=BC=8CMichael S. T=
sirkin wrote=EF=BC=9A
> Season's greetings!
>=20
> So, I wanted to test kvm loongarch64 support, and had no hardware. What
> to do but vibe code LVZ support in QEMU TCG, then boot linux with kvm
> within that?  I did just that, and L2 QEMU it boots L2 linux to shell
> within kvm and seems stable so far, I am using it for my testing.
> KVM unit tests pass, too.
>=20
> If someone else has the same need, the patch is here:
>=20
> https://git.kernel.org/pub/scm/virt/kvm/mst/qemu.git/log/?h=3Dkvm-tcg/loo=
ngarch64
>=20
> Question to maintainers: is there interest in upstreaming it?  According
> to the new QEMU policy, I'm supposed to get maintainer commitment before
> working on it since it's LLM generated.  Naturally, I'll review myself
> before posting.
>=20
> If no one wants to look at 1.5K lines of LLM generated code, I
> understand, and that's ok too.
>=20
> Thanks!
>=20
>=20

I have been working on this for some time. If needed, you can look at this =
version:

https://lists.gnu.org/archive/html/qemu-devel/2026-11/msg02911.html

Regards
SignKirigami



