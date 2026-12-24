Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9307C606A338
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 12:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Q6bYTtfP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xghZh-0000ym-Vt; Thu, 24 Dec 2026 07:05:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xghZV-0000xf-Td
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 07:05:30 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xghZS-00039g-M8
 for qemu-devel@nongnu.org; Thu, 24 Dec 2026 07:05:25 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so19112985e9.3
 for <qemu-devel@nongnu.org>; Thu, 24 Dec 2026 04:05:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798113919; cv=none;
 d=google.com; s=arc-20260327;
 b=FShWgUr84DUBSisWeKd/84eVOoNnRbUQpIpKdS5Xj0l923iOnzBAFCD7PM8xt7K1Ha
 cbimUpmKvXSVssgP5CqdHCcmwxfaLUXavFwbdrRPJghjybJxocZNhN3F90GkG7o5yfMc
 yzHRXog8tZ+d/o7buMGPZ2xBCcjcKpNTmLcZq9FoFUvM4tS2ZP/W74BompxYkI9UY8ic
 xYZThXgbwFwpki9i/DYx75gy0WxTysRMENKu43HvBaUcQk7i4nvyK97Aa2gdOfoqpXX4
 QbQgiC1NDqWCi/IiG03bcvKdqF6htORiKiqpxmQ0YBHfi58I7Qq3Kzwvw5Xj10ZJhb3o
 qKqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CwiZLSxIF9LJ/LfXeKYcLZ6QYj/93tNw6GA8udOpl9E=;
 fh=XAkqpYHwT4YeDK60RC/6nReJwtePNsvpA3hd1QT303Y=;
 b=ry08XqjAnvFUfgsA+k4XZbgzQhAJqVvhQu5Hlb0IMB3qpEKUsK+eNQzlR1BvJsxXMh
 119IvjoME7UYamC3Ty+ZUipkBNcieG67QHiX3Hye0nQrx6uPgRIgfp95Y1cqwKZPDuL0
 muvYWAqmdvu6jsW6dWjGqXkgcztYyeue/o74oKa+ZJD0jwrgH7/Ja3Uq+OhhE22F/saA
 Uq8loI0yEg62yH6m54KGafYLlWrFZmQvuhUHjp+CQiksI5pSxn0CwsY6LEkbqkFzEG6j
 jXhXPqggL1UPaxHLDvB0IKwjv/g7utCeGb8yfSLqoK1ss3Bwg+dQ9chJfEU4xJWWqpws
 cEYg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798113919; x=1798718719; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CwiZLSxIF9LJ/LfXeKYcLZ6QYj/93tNw6GA8udOpl9E=;
 b=Q6bYTtfPyz9kfJoQaO53voN3WTx2+kRlixv97P0DUZImZbuDWGNxlNJwiWspoxssAZ
 pTk4IKIBwVJgdFN2EWd87lvEBQol5kOqIHdV1bvIv1M7shvm9sk/MDq+t+7WEi0mxBcU
 y0cU0R4DXKyqYlID+MdKkjPbwG6Xa8nRNDnv7ULelcUj/Vn58lX4XTq/M0hq2Iy9Kgz+
 /4yqrCl9RVkfb36JfK9ocv5NH3vCv0AWh7kU2hw2CnSGP/mjbuG8EREcEzjiAcV5nNIc
 7MMgsFW3skRCbjzeqmbenhgGJXzhsWiaz0Lb5Kih9jyd0LwW5GMqKfpJ5bxSdIqnUA1N
 7mjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798113919; x=1798718719;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CwiZLSxIF9LJ/LfXeKYcLZ6QYj/93tNw6GA8udOpl9E=;
 b=Iu1AqP8Lf8kvhXvvX9ZhPaFkw0scPlK3s5su9LcCKnIOKEsCG6pyuOgqCfH2TyLySZ
 /pzLttMkeW/zZjeXvgKVSsOGaCELKjm6DbaVYMjGjlOoTo+AfB/PG2wDXLo7eBFlFEny
 /Pxoz/x2b7BW8X/cH5OZ6fDvtxH5EVQ0ZjgBMUJXudYITmWRRTEKJu0d9bY28UYqd1l5
 l0WyuVLKPqwtJU91m3oaXy45qF1RmgF2UJ2lKVfvth+z14xduyuossqeX/YXysTrAmoT
 4+DRhZS6HottnE9EsLIgtalxy/IDK+Wpvfqa96b4GHylJgKU01z9ZsC98mPe4Sdw4m7t
 a2AA==
X-Gm-Message-State: AB4q+uHTSfauSykumwVSs735KJsfjIYMP/bsgwZuAhqFJf10XRFr0cUc
 Fe9DyrGkSZDLN11emDzaKHrz2Kj/Ds3td+aCXIvVo+2fAKARtydd9mnXjmaNth8Z1QSgsO+mrLS
 4cuqpjYR3AL5THgaUjBF+YULDyNk27K3eB+Hc+movng==
X-Gm-Gg: AZFdTZeTvlGHiPLsCIN3/UWy1teE7RZMkvdkH2HW2zUya3o4Qf3BqgiV7YlMd+TS9KZ
 eFE4Vv13L5HP52vEn7racka21IPluKHV/WOYvMT1NQeym77I/htMaX9LeruhHbDR+vJ4NUYcQIQ
 HcvnTDMGgCuQdAioZW2Wpj85AC13PwY9lWNw45E6rAvUbsaiqgztJ8C0k3kqWSakL8QEHOZhcJL
 gLLjP2cxq3g+S1viMhi8sqg6erAg/P0dZYTRocP5h06tSUNTBLWNg6Tjq3Pl5eXLN/DHFhCvmzI
 oHrgAW/smVOD+2JHqKKd09GboLa66OZ/LaSaklitVDe9g6iXVAGH2gigBDGDTc8McwNENjm92R+
 9i2s7zZNQb2PwE0tM9h57QaeVwYbfkyMeVpzyXzcpBit2tD0qeu7JMC+SqNVNg9PfL9a+bXkD5u
 U7yM//EQuo0xaY/YmFkQezmRGFAD+jVGOJ744E6LgQf69QpJ3PDLrkIGX4GMdnGoqqqIvU20x+a
 /PfNk1LEJnbcaCRa+xkIrz5c24Y5BikDl+cYA==
X-Received: by 2002:a05:600c:8b74:b0:4bd:972f:d350 with SMTP id
 5b1f17b1804b1-4bdcf8911aamr142318345e9.8.1798113919043; Thu, 24 Dec 2026
 04:05:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-fix-4998-v1-1-c903b2e6a465@linaro.org>
 <20261223064519-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261223064519-mutt-send-email-mst@kernel.org>
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Thu, 24 Dec 2026 14:04:53 +0200
X-Gm-Features: Aa3M54pXt8HLEelEYJc-QKIbndddckXLcP9uYilr_hOuNfkxO3b-BFQgGH1-GE8
Message-ID: <CAAjaMXa_Y=uiH3UDamskb_Y2jwZOVPAMwGdXn1mXxP4+GNAJUg@mail.gmail.com>
Subject: Re: [PATCH] virtio-snd: reject period_bytes == 0
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Jim MacArthur <jim.macarthur@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@mailo.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x333.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 1:56=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Wed, Dec 02, 2026 at 11:49:25AM +0200, Manos Pitsidianakis wrote:
> > Fixes: 9a0f03f81575168283e56dab51bc0f0a13894092 ("virtio-snd: period_by=
tes divides buffer_bytes")
>
>
> could you pls add context why are we bothering to fix it.
> The work item "malicious guest" does not make sense.
> Something like "With a buggy driver supplying 0, qemu
> currently crashes. Not nice for people debugging drivers. Let's
> log an error instead". - Is this what is meant?

The work item is LLM generated, so it obviously does not make sense

> > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4998
> > Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> > ---
> >  hw/audio/virtio-snd.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> >
> > diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
> > index 750f9b961e..c39d0299b1 100644
> > --- a/hw/audio/virtio-snd.c
> > +++ b/hw/audio/virtio-snd.c
> > @@ -380,8 +380,9 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
> >          return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
> >      }
> >
> > -    if (le32_to_cpu(params->buffer_bytes)
> > -        % le32_to_cpu(params->period_bytes) !=3D 0) {
> > +    if (params->period_bytes =3D=3D 0
> > +        || le32_to_cpu(params->buffer_bytes)
> > +            % le32_to_cpu(params->period_bytes) !=3D 0) {
>
> Please:
>
>     if (params->period_bytes =3D=3D 0 ||
>         (le32_to_cpu(params->buffer_bytes)  %
>          le32_to_cpu(params->period_bytes)) !=3D 0)
>

I think it's fine as it is.

>
>
>
>
> >          error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider =
of "
> >                       "buffer_bytes, i.e. buffer_bytes %% period_bytes =
=3D=3D 0. "
> >                       "Got buffer_bytes =3D %"PRIu32", period_bytes =3D=
 %"PRIu32,
>
>
> given this is guest triggerable, we return an error to the guest,
> and since you are bothering
> with cleanups - it really should be LOG_GUEST_ERROR, should it not?
>

Maybe, but this is out of scope for this patch

I will send a PR as soon as I can

Thanks,

--=20
Manos Pitsidianakis
Emulation and Virtualization Engineer at Linaro Ltd

