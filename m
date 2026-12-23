Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34C4606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 11:06:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ym8rwnHP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgKAf-0000ft-HX; Wed, 23 Dec 2026 06:06:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xgKAX-0000eh-UR
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:06:07 -0500
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xgKAW-0002uN-0v
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 06:06:05 -0500
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so14016195e9.0
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 03:06:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798023962; cv=none;
 d=google.com; s=arc-20260327;
 b=OPLdG9ZRrmkw9G9YTNayc254gdGu/cm41MU2nUtBXrDudZCRf4cpKztoG1t81iYyGe
 np0iuiPvwQwIZNFNC+5jbjNQ6p4N6RRI7rP5YEFE/yDNchlqziHXAXo4Hfgc/2RH9fnS
 paSH1cYygdwkAX1LsphM/ak/yDM6M4wT0r0OBzP82ohMN41/eWhAUtipDsnMUOaY39s5
 ijcZiJg9ZupjvObnLhjkWtgyOde904uMK0lL+89+0b1fZDPyLvsZpdPg/fdVDog5XnqA
 DfR9BZssWPjGOkzufgViKgYc6mHS0mLHvm5rjIvSIT+x00fCoDkY2UtcOy5WHgqtsqjA
 4dPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=dUBijBJAfC9gWVX8r2H1x0L8MR7zYa6iwKpVJVdTW/c=;
 fh=kUVxuLxqGm+i59yQzRDnS43YFM9UburwzwVq4qqhGxw=;
 b=LMnhA82KZCP6fzd08n7rklZB35VNF9b+I+vGr9AHYzdfmwcxyAL+9j4ZGBehr2xheV
 XiFjMXN+PsoR1LCnYMoPvLuLaw8tHS3MJM2pNf4gozgE53t4SIF5J7aKp02gxgWVbYmo
 Z1fwOyVAeNvX+v6Hhgwb31IYCaO1xlw0GFvJd5ZkBTF+H0t+GTfgHDIYI2ZxiUYNX8tG
 wy5U8g2f4Sm/QxRXZsgg/4I27Sdyxn+gS60TCLdb1OgZ5W3lwrW8oqbec3EYhScIHabK
 0DgnMhiF+0Ifn+RwIytTUi1Wr22URAYDLg33KEGe9QBAdPOWpYJ8m+ouErrsgf9EJfwb
 20YA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798023962; x=1798628762; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dUBijBJAfC9gWVX8r2H1x0L8MR7zYa6iwKpVJVdTW/c=;
 b=ym8rwnHPift18APlMasuozG2CI58oAlOCpnAwPzc4wL/mbu5RsvYI6UPUQgnPIjxsI
 5mGQq921mAw/6WioGpOmTl3i4E+twxUjukv0R2TMdg0Z60toLb4HVs7zP8hppb5kpMWC
 o7cmLkPHcBa9rewuVnlGJPEz+TgddC3YeHNqv5yE1x+PYvyaddYAz92gzlb9ZLpS9G2h
 oFOdRWQFcqcvUKP+uYRUQtMmXTllsIeG0NkRnwyyMc69o53yZ28fZ3i22oTt0ceQf7wX
 3TxYLrpqY01kk1jeCY7nMUUWwPJ3urwPnk06nDNwMbWSDXAIcUqSMVjuYOHmM5p1u2or
 TKXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798023962; x=1798628762;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dUBijBJAfC9gWVX8r2H1x0L8MR7zYa6iwKpVJVdTW/c=;
 b=innFFkHremj4k8W90qyIPMMCBsto8zcIe6/JnYoMrVGYl7TR1L8AHItYPZNKn6rhDA
 6c4s2Fc9o99sz2ezOWGrzYuMbELBJCv/f3Vwb3UShB38Q2H6H45O55F0gxaOfockJu1J
 Ml5SA7Uji7x9VluoCK0gYBHNtV1itgKz+49a9u/7fHJxjkm+rAlJc5lwQnE71RXO+12u
 LtKSnKEDPvcxb6inTv4MZQg6S1CosupZSbzugmNYhS+janUaMWIvmcNn6sIBBzSqGdAq
 9uTZk+65jhR3ODKNHXUgV3zeL/ur93jrNeMiJx8ubB/Wmqy/I384jUg3Xrb1S3nNbPTk
 G62Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGaMqFoIxMTm6Zy8dNtGuE6mUc45OGu5sfmPx3ON8RNVZbwesaTk7fIXuVCay6dqcb+/S0isaPnwoxq@nongnu.org
X-Gm-Message-State: AB4q+uEfdbwnZgFA9+LjFMQWOA19YpCELC5yMIXMI1cBluIfTBCcZsk/
 n0dKNy72w/Cqh5c1F8roV1buX/VrEVYq+1/PyNx07Bf3K+zreBHt92NoYFRLPRMEhu9D3iO78YC
 rCAwBA+qZBP9Dp37XtIQkYIcZ0MouzQjGG/duD0CXvA==
X-Gm-Gg: AZFdTZdA+Asb5Mi603bP3s3POVVKepQ+kjA7SvAV+vPNl9pK0q6hHq4C/fEwfObWANR
 5dU07Rue/eA3xemLnUn4mE3m/4jAdMsUnyUgeKEbjcnjja03lPLQTJmFxTdiew69G7s8TJwwjtF
 w1DjQiw8m6D7uw7SpiqLiDyZ6mXaaIQ/PmXIWzbEPPlIajR2rA5rnt9BMfiQAqR6TC6t++IILsK
 +rNp9DNV1yPCzh8r3PFf+5uSHsjjJUQcdlFApxM/5fhsThbcp44P8xhKUyjO9Uc/o72wfmbThsi
 bbscuxmZdzi3sIDzFcmkx4KoOWWKQSdg9cV4Kb9yy+FdlofWuKaoukyffapL1+PJvqWJvJ8AA/v
 Nt/TRKz98Tj2l0m11ypRgYC0ysPwh5zXzJ6tKjpkPZMOZCNxvVXvYObTvvC16TqjMvF4uJxQ5y5
 cYo1731kGTnBVSilZ8lhlML+keiZJIpQDZ6nbAGKyX+nEYQfxWCVTmX9qIvKD22GeYnQV2UXD4K
 H1yuBcP6D+pFg5BPJwWUc1/qorLX/GiC+2VzJ5MLQ==
X-Received: by 2002:a05:600c:4897:b0:4bd:8199:61f2 with SMTP id
 5b1f17b1804b1-4bdccf636c6mr82488265e9.16.1798023962063; Wed, 23 Dec 2026
 03:06:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222144323.26979-1-a.munoz3327@gmail.com>
 <20261222144416-mutt-send-email-mst@kernel.org>
 <CANxpYC8yNCKS6=6MkiYbXQFMiYK5XErgd31nYyUS_Y4jitYpOg@mail.gmail.com>
 <CAAjaMXYwcuVBkDUu1aOjQZXZ4DjdOOH1J09402BeSXYPv7Y5sw@mail.gmail.com>
 <85266876-8052-4e32-a09c-57744d1df39c@mailo.com>
In-Reply-To: <85266876-8052-4e32-a09c-57744d1df39c@mailo.com>
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Wed, 23 Dec 2026 13:05:34 +0200
X-Gm-Features: Aa3M54qnYWML4PgwkyuGTehiieYj_N9tyXbknpNG9pTGleZ1heZpxVrDpTVToAc
Message-ID: <CAAjaMXYH0cCA26JjKi1BTaPOfGz7cBZdVCWEQSW3bh8WEf1KLw@mail.gmail.com>
Subject: Re: [PATCH] virtio-snd: check period_bytes is non-zero
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@mailo.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Ayrton Munoz <a.munoz3327@gmail.com>,
 qemu-devel@nongnu.org, kraxel@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x334.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 1:03=E2=80=AFPM Philippe Mathieu-Daud=C3=A9 <philmd=
@mailo.com> wrote:
>
> On 23/12/26 11:42, Manos Pitsidianakis wrote:
> > On Wed, Dec 23, 2026 at 5:57=E2=80=AFAM Ayrton Munoz <a.munoz3327@gmail=
.com> wrote:
> >>
> >> On Tue, Dec 22, 2026 at 2:45=E2=80=AFPM Michael S. Tsirkin <mst@redhat=
.com> wrote:
> >>>
> >>> On Tue, Dec 22, 2026 at 09:43:22AM -0500, Ayrton Munoz wrote:
> >>>> Check if period_bytes is zero before checking if it divides buffer_b=
ytes.
> >>>> This avoids undefined behavior when computing buffer_bytes % period_=
bytes.
> >>>> Without this a virtio-snd driver in the guest kernel can crash QEMU =
with
> >>>> SIGFPE on x86 hosts.
> >>>>
> >>>> Fixes: 9a0f03f81575 ("virtio-snd: period_bytes divides buffer_bytes"=
)
> >>>> Signed-off-by: Ayrton Munoz <a.munoz3327@gmail.com>
> >>>> ---
> >>>>   hw/audio/virtio-snd.c | 2 +-
> >>>>   1 file changed, 1 insertion(+), 1 deletion(-)
> >>>>
> >>>> diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
> >>>> index 750f9b961e..69f2f19fe4 100644
> >>>> --- a/hw/audio/virtio-snd.c
> >>>> +++ b/hw/audio/virtio-snd.c
> >>>> @@ -380,7 +380,7 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *=
s,
> >>>>           return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
> >>>>       }
> >>>>
> >>>> -    if (le32_to_cpu(params->buffer_bytes)
> >>>> +    if (params->period_bytes =3D=3D 0 || le32_to_cpu(params->buffer=
_bytes)
> >>>
> >>> break line after || pls
> >>>
> >>>>           % le32_to_cpu(params->period_bytes) !=3D 0) {
> >>>>           error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divi=
der of "
> >>>>                        "buffer_bytes, i.e. buffer_bytes %% period_by=
tes =3D=3D 0. "
> >>
> >> Actually I just saw this was already fixed, and just hasn't landed in
> >> master. Sorry about that, I'll double-check qemu-devel logs next time.
> >>
> >> https://lore.kernel.org/qemu-devel/20261202-fix-4998-v1-1-c903b2e6a465=
@linaro.org/
> >
> > Yes indeed.
> >
> > Michael, could you pick up that patch? I could send a PR myself, but
> > it's not urgent and it's only one patch anyway.
>
> Since it missed the release, it now needs:
>
> Cc: qemu-stable@nongnu.org
>
> I can amend and queue if MST is OK.

You queuing my patch is fine by me, thanks Phil.

>
>
>

--=20
Manos Pitsidianakis
Emulation and Virtualization Engineer at Linaro Ltd

