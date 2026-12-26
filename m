Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6089606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NjzZTy3z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhPYj-0005sb-Ns; Sat, 26 Dec 2026 06:03:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xhPYh-0005sP-D5
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 06:03:31 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xhPYf-0000ci-CG
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 06:03:30 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4f156d4b91cso683929f8f.3
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 03:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798283008; x=1798887808; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=OTkpnt6F3BL6NHx55ytT8GY2QGOgZOjb90WuH8QTZwU=;
 b=NjzZTy3zn4Bjf5FhekAz36NnOhWwLbQFbeFKxWJy1pgBepq4Is9IakOsnLHe/keWI3
 fYBWQcdUm2VNI7nF8yGGrHdm/IkjiEE7nwQXGiVev0r8oJXGJqF4YYaE4/T6TC3DI892
 4Mp2ramnKymhmlRaRarjJVYAffQKgZ3tkbR4GMB8KVXFntNAri/YcA+J0zJhgEJbcRsF
 PBXFGTdcN0+CIa0OkbV7Tem1CBSSmbYsmfi1fJ+98ZRTJhQyR5p5Mo5dF2Ngg5r2vdys
 seIEEnaoApA/gNnes1xN0OWOt4M3bSEcBzI9sEOE1CjDw9Y1u+kdtFtxcEcmq+mazd+A
 aPYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798283008; x=1798887808;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OTkpnt6F3BL6NHx55ytT8GY2QGOgZOjb90WuH8QTZwU=;
 b=tYwkfiGVbj+g50FweOHGwjAKRcPx5u508z3GqnIgDBur/GxwUqt4hA/mcOi72LrCJ8
 wlivInOmLkXf/6T6YNNPY9/LN9dpacSAxsZWn4wCUWgwgAbn0uRF1/kZArSpTzr/cQYT
 hw1i0YGj5FxcNFYwt5Gdg5h1T9KQvLmh3vnbjUNdvXszQjG6s5mseZAufwGmBrK+8w3R
 +nLgWepHhIXR5v8ZnaYT0t9mIkTvz/7fR1MJkI2hEKvboueF0JiDxDuIX5IBOkpF86vR
 TVvIQPysLYT2x+Zk7PuiBRT8biUE/Sad9jM9l79x4fmL3edrJsjMeIwulXqjGsjxDkLR
 TLXA==
X-Gm-Message-State: AB4q+uHv0UJ9Lqma2SZqvbAoHswg/hqhyO/UNy8hSLMIDQkp9Nule0Br
 obIWVdlTnnGWZB56xBiCENJsG+nXgTxmoBk0gLxrwC5Ib5aOQC0nx/++BlKjcHg4pig=
X-Gm-Gg: AZFdTZfL7SS4nkT19TRIYxLStk4pXbKiqWGTAiM4lOZ4+YwIfqv+W6LF9hs++12pHIr
 XP9LkeR+zfLY+LWrMDRlHlgkILWricq5rxKKZFeQ+2owwjMrCyR9GMbglZjyXrIscywNiOfFkAK
 QJTuCGL65bebAvQ4+ycAv6LA77AmEbgGF6N1vwwRhesJr3ulQ0vgvl48rXS2G4irtjaHjr/l5F7
 vLn320NlcPnUgL3XwPeuWZC/PbHrBiILPiAAz5HFrSoHmriH2knRy9IppxKXonxe3CogAsCu9+u
 Y8dDAeUqeu7q13foco/m/xkzSOCP2iwlvo8qAhysP0raXMbV0g3Niqje9/mPfvYGzmtPgE6HnRN
 MuFtAMBi0Dhc/4Gtc6TMNuxcWKdHqbTL932NkVx4G8xhehTZBhbAyqHSO/E7vrY9G1qTTFXpd6h
 2X56byZWbbSEEqi5VGP1bqaS64Azr7CoJmEoO5qGv38qh6OU17gLSkZxAVPMRML6kROJUxVeP2M
 7jhA9n7KfEpdHRXSiO6bkf0s6RUYqvM+NkOGJAf5yg1mOjZdFExRJdtDJItbCwipnsbjoQOBCbM
 qUlSTBTw4jxdPwymIelxXOQaZ5JGjp+J2VQOKtN9qqhPQwDLSQ==
X-Received: by 2002:a05:6000:4912:b0:4f0:1654:4cbb with SMTP id
 ffacd0b85a97d-4f016544d5fmr24819012f8f.50.1798283007603; 
 Sat, 26 Dec 2026 03:03:27 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm48276210f8f.40.2026.12.26.03.03.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 03:03:26 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id EAB065F8B7;
 Sat, 26 Dec 2026 11:03:25 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Oscar Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org,  "Michael S. Tsirkin" <mst@redhat.com>
Subject: Re: [PATCH v3 1/3] hw/virtio: validate EVENT_IDX and flags in
 virtio_packed_should_notify
In-Reply-To: <20261225-b4-virtio-fixes-v3-1-642e49f5e8dc@gmail.com> ("Oscar
 Alejandro =?utf-8?Q?S=C3=A1nchez?= Lucero"'s message of "Fri, 25 Dec 2026
 08:47:04 +0000")
References: <20261225-b4-virtio-fixes-v3-0-642e49f5e8dc@gmail.com>
 <20261225-b4-virtio-fixes-v3-1-642e49f5e8dc@gmail.com>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Sat, 26 Dec 2026 11:03:25 +0000
Message-ID: <87tsk0joci.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x429.google.com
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

Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com> writes:

> Currently, virtio_packed_should_notify() evaluates event suppression
> offsets even when VIRTIO_RING_F_EVENT_IDX was not negotiated, and
> falls through on the reserved 0x3 flag value instead of failing.
>
> When EVENT_IDX is disabled, off_wrap is not negotiated and reading it
> can wrongly suppress device-to-driver interrupts; meanwhile, split
> virtqueues already report virtio_error() on invalid event flags.
>
> To fix this, return early based on VRING_PACKED_EVENT_FLAG_DISABLE when
> EVENT_IDX is not negotiated, and call virtio_error() on reserved flag
> values.
>
> Buglink: https://gitlab.com/qemu-project/qemu/-/work_items/5234

You should use Resolves: for links to bugs being cleared.

> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
> ---
>  hw/virtio/virtio.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/hw/virtio/virtio.c b/hw/virtio/virtio.c
> index 70779fbd56..2f1a6bee19 100644
> --- a/hw/virtio/virtio.c
> +++ b/hw/virtio/virtio.c
> @@ -2691,10 +2691,17 @@ static bool virtio_packed_should_notify(VirtIODev=
ice *vdev, VirtQueue *vq)
>      v =3D vq->signalled_used_valid;
>      vq->signalled_used_valid =3D true;
>=20=20
> +    if (!virtio_vdev_has_feature(vdev, VIRTIO_RING_F_EVENT_IDX)) {
> +        return e.flags !=3D VRING_PACKED_EVENT_FLAG_DISABLE;
> +    }
> +
>      if (e.flags =3D=3D VRING_PACKED_EVENT_FLAG_DISABLE) {
>          return false;
>      } else if (e.flags =3D=3D VRING_PACKED_EVENT_FLAG_ENABLE) {
>          return true;
> +    } else if (e.flags !=3D VRING_PACKED_EVENT_FLAG_DESC) {
> +        virtio_error(vdev, "Invalid packed event flags 0x%x", e.flags);
> +        return false;
>      }
>=20=20
>      return !v || vring_packed_need_event(vq, vq->used_wrap_counter,

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

