Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9B0606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rEkRwUxH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgSl6-0005s8-Uv; Wed, 23 Dec 2026 15:16:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xgSl2-0005rY-Cg
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 15:16:20 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex@amutable.com>) id 1xgSl0-000361-IH
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 15:16:20 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4efc3dab70bso1261511f8f.3
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 12:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1798056975; x=1798661775;
 darn=nongnu.org; 
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=3qjo5HElBuRdaoGJU050JPutI0Nt2qO+TTDIbzm6W30=;
 b=rEkRwUxHZpKiPD3N4UPU5GoT8HKRPkOc7erFZAdkRROmOyXESup1ZHnl9OsQFW86fe
 Og+wss/K39wuZMa8nzJQ/z1vlGE34GJWa3o1fuAreRt3j6VAGgiAIQpCFuJkHPb2TRZP
 EFT1M+bBtQ0OXTwly35JZmqUB8CwowmHIEL9+gDdYRPa4JYp+jQt5QllhIdxkap07BzS
 HrfoUvvMHbQfhfudIHy7E0abwCQFFdyiXvVp3T9O3Lk9tNn52GFWpTCC6IHrd1P0oiqP
 6RKywWcq1s26ebco8drz1+/jQVp1lK4kv2Eb2SJX7+lJGLofeIAn4qTZXmTzpUbR0G4u
 XYag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798056975; x=1798661775;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3qjo5HElBuRdaoGJU050JPutI0Nt2qO+TTDIbzm6W30=;
 b=sgPZVa8iu/wnrVNiMXcesKUXpSpont+hoMxWHxX01LhdGb1CvNL8Zh1XFfmWWRTClH
 yQrOaf3FWsLJffBGtewYgb0j7vvJJBDAqbvzinpX7u63wZY4PlNO/rkehmmbxIi4ZycO
 S7I5gKWoe38SMP0H3eUDf8n/1oe/2n+g6oMVlCBClFzIIvdZsmSGvZLSGMIfuwBFjAqx
 9krZ+03UiLGnI3DV4NOQvdPH6MfrUKmEsDapr9fTkR3IDyVmOhQOJR8IvklaETYQFcan
 mxHflcobwRqn8+bOlBEYu61PS3mQtp3EqCJc3U86a47Z+jsPcmR55IE0P7CxkEEUlrzP
 kC5g==
X-Gm-Message-State: AB4q+uFiz2pmGZX1y33mECe42sFdBzO77J3lnH6tLu+0bRw4W0J03kLw
 1d6V+6l2YDUGnshKYOcp86CqPPmh0x3+LC9wOi3mDpAkd5wN0/fOt0/1N8p2BOY5l/6ZvqJZyPr
 mTYCGQiu3
X-Gm-Gg: AZFdTZfJjkQj+1o70YgPiU2WoazF+L3oqZ7TkcbI0WFM+fY1RLExZ//AC9UxymcupM+
 WZVUpG4AVepi0RirTzzDjXMuZFJXIUujStfYODghnsT5XNoi9wRZ8cd5++83Sw/cK4uLGkoHdzz
 i3kq+1kHbW2N24PZrxwtOGRomOBW9V1yAB+4gqVE/8iixCIbvkuA3bsdKH6PIqb+dzJZr8Bi9au
 SeicNPbplTY6wALKzMM/MQqBdYGvEdSso6nhjtrBbIF09mJTbiUOCFpZ+yvPUOeooW/fKTgo1YL
 5Ot2TJVJzxI+dKUMqFEgsjIzy7xw2ZS5w0uvl33bA4wsuIccrI/MyafleW1kGCIrGKjljsqlt6E
 IeQxSUFtgEnvC6Z3Sj2IbNSzj73q5KGF5ZvK/KnyJxAIRNazVPs+QYnjDa29NLgMOgI9YrGwMSC
 pvfwVE4lVOdB0vOb/vQuKlIARZR41Cczvkjld9m6fXicbZDGckaQTrNYcABkAMSSF2iu2B39kWG
 4zaaY2Ikgbe75+Q/gsHfaHeZ1abG6P7pG1H1qTD7CGBtcauQNPvFfEA0FQhv2rGyGG+BfKhTTRq
 cA3XO3YbCYk+CfYgFMg36DHakoqXTMaPX/NcK78GuXGU7FwrxwqynZyeXKHX+BIlDFP8L6SJrgG
 dzjcC/vn31lyXNLb8oL9AphoZkOAYsSP+cOD9UJG3UKDR0iCsdqRfoeZe3n/TIeT/w53Ns7uXwA
 WnYA==
X-Received: by 2002:a5d:5d0b:0:b0:4a2:edb3:5d45 with SMTP id
 ffacd0b85a97d-4effe8b8e27mr12318377f8f.41.1798056975390; 
 Wed, 23 Dec 2026 12:16:15 -0800 (PST)
Received: from ?IPv6:2003:cf:5713:9e00:56a8:9d84:6219:f903?
 (p200300cf57139e0056a89d846219f903.dip0.t-ipconnect.de.
 [2003:cf:5713:9e00:56a8:9d84:6219:f903])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4effb00e476sm13077412f8f.41.2026.12.23.12.16.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 12:16:14 -0800 (PST)
Message-ID: <1607f9506977d007fa43a0b4530d102b8187cc79.camel@amutable.com>
Subject: Re: [PATCH] hw/nvme: clean aer_reqs on controller reset
From: Alexander Mikhalitsyn <alex@amutable.com>
To: qemu-devel@nongnu.org
Cc: Keith Busch <kbusch@kernel.org>, Jesper Devantier <foss@defmacro.it>, 
 =?ISO-8859-1?Q?St=E9phane?= Graber	 <stgraber@stgraber.org>,
 qemu-block@nongnu.org, Klaus Jensen <its@irrelevant.dk>, 
 qemu-stable@nongnu.org
Date: Wed, 23 Dec 2026 21:16:14 +0100
In-Reply-To: <20261223184334.176298-1-alex@amutable.com>
References: <20261223184334.176298-1-alex@amutable.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=alex@amutable.com; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-23 at 19:43 +0100, Alexander Mikhalitsyn wrote:
> We should clean n->aer_reqs upon NVMe controller reset, because
> at this point SQ/CQs are freed and n->aer_reqs contains a bunch
> of invalid pointers to NvmeRequest objects.
>=20
> This wasn't a problem, until I've added a migration code, now
> when restore is issued on a machine with non-clean state, migration
> code fails with assertion:
> vmstate.c:312: vmstate_load_next: Assertion '!auto_alloc || *pptr =3D=3D
> NULL' failed
>=20
> While at it, I've also added a trivial change to ensure consistency
> between number of elements in n->aer_queue and n->aer_queued counter.
>=20
> Cc: qemu-stable@nongnu.org

Oh, I forgot:

Fixes: 9d378cab537d ("hw/nvme: add basic live migration support")

> Related: https://gitlab.com/qemu-project/qemu/-/work_items/5197
> Signed-off-by: Alexander Mikhalitsyn <alex@amutable.com>
> ---
> =C2=A0hw/nvme/ctrl.c | 4 +++-
> =C2=A01 file changed, 3 insertions(+), 1 deletion(-)
>=20
> diff --git a/hw/nvme/ctrl.c b/hw/nvme/ctrl.c
> index 5755aad1fa..2dcad507c7 100644
> --- a/hw/nvme/ctrl.c
> +++ b/hw/nvme/ctrl.c
> @@ -8129,6 +8129,7 @@ static void nvme_ctrl_reset(NvmeCtrl *n,
> NvmeResetType rst)
> =C2=A0=C2=A0=C2=A0=C2=A0 while (!QTAILQ_EMPTY(&n->aer_queue)) {
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 NvmeAsyncEvent *event =
=3D QTAILQ_FIRST(&n->aer_queue);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 QTAILQ_REMOVE(&n->aer_qu=
eue, event, entry);
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 n->aer_queued--;
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 g_free(event);
> =C2=A0=C2=A0=C2=A0=C2=A0 }
> =C2=A0
> @@ -8145,8 +8146,9 @@ static void nvme_ctrl_reset(NvmeCtrl *n,
> NvmeResetType rst)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 }
> =C2=A0=C2=A0=C2=A0=C2=A0 }
> =C2=A0
> -=C2=A0=C2=A0=C2=A0 n->aer_queued =3D 0;
> +=C2=A0=C2=A0=C2=A0 assert(n->aer_queued =3D=3D 0);
> =C2=A0=C2=A0=C2=A0=C2=A0 n->aer_mask =3D 0;
> +=C2=A0=C2=A0=C2=A0 memset(n->aer_reqs, 0, sizeof(NvmeRequest *) * (n->pa=
rams.aerl +
> 1));
> =C2=A0=C2=A0=C2=A0=C2=A0 n->outstanding_aers =3D 0;
> =C2=A0=C2=A0=C2=A0=C2=A0 n->qs_created =3D false;
> =C2=A0

