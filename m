Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46837606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 03:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cpPO0u7M
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgDTP-0006p7-1f; Tue, 22 Dec 2026 22:57:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <a.munoz3327@gmail.com>)
 id 1xgDTN-0006ov-43
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 22:57:05 -0500
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <a.munoz3327@gmail.com>)
 id 1xgDTL-0004SN-7X
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 22:57:04 -0500
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f7726a6457so7233415ad.2
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 19:57:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797998222; cv=none;
 d=google.com; s=arc-20260327;
 b=QEM2OxuBsE0CByDuTdaPwYV1dG/a56hBlpERK8Y+UXazHq4IjZjlxvmAvVhqMy8BsV
 H2luQejHiKlg18874VSfXJ9J4VHc8TpWEfBjHlFnOuvY2gs85xTx+VYZgYEkXQmvMFSi
 4450w7zdQF4+qGX1cBiHUodW89yrTestcrPdW7d2NQ3Zketgf1bojgtNTxLw+MgXDiLV
 gvxjHrhikbl7xzmuFt9OjP89poX9TTB/PYpY18LKIlzJYcnkYjbZU+AooKaogGOlD2NF
 z/Zc7yPWcEHAERqtKkznUuupRuq6DAXOySCluwzTxLj1/9NGM27vQ83MkV68rQXVr4WZ
 0eUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=yQq2a4WUe5ru3YsvUUcE1kZSWTYq4c2KGf9AkUT9v+4=;
 fh=VMBcTtk9EoCQjPoXKa+XC9fdHCNawGoNs4dsDDMvstM=;
 b=kWEX3uhR1CwwctxWhvkKqFr34DN5TRa+p09C0d9cZhgFVoft0a5bzdnqJXa/+T9kY4
 AwwdDrShSoSJu+2eGLQKsndmMVSO7bubZr2I2Z8DbV4mKAGHR7VmaX0uzYfZ0a+ZkgwP
 8q5Vll6t+9c7m74reOlnetfvh8Ak9Aw8mIPXGJMKJAO85sJgtQ/Umrwb1F3uSZ4FF9Z2
 GW+Z8ZLJhp1nUJyIJBS0KzvnYopRd9Xdb2WTtXH982uydqmd+RQPRzKzl3hnjuRSdjVF
 yYS1hf+Cb16VHamLnUnAq4c4k9AD8jAITlSutk6z677VrV3IicVt0pJBMyM9UuRMi29s
 BHRw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797998222; x=1798603022; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=yQq2a4WUe5ru3YsvUUcE1kZSWTYq4c2KGf9AkUT9v+4=;
 b=cpPO0u7MzdOLGyb28yXR7GWSOVv9Ht3J9TUf/+a8BtyAJf/6rqWxm3dcJk8zLii9W1
 recBiPQCIIqPm8YVIiWM8IA83FlUYuX33e0Q5j8Qh9nTXWjunRkJSLKwVvVVEHnlXcuW
 RFkjaRu2ihV9/aPacbsCo2L0KAW7AVdLQCrJ17sRMH8eaVdU31HmAOXgJUmJ5/omkw3Y
 Y/xHXMYoi+sFFNyYnLLynAjI+EOeMgaeQ5ZF7qU2Q/ulF1baWnvGXXXkAKxJ8v3gvH5S
 cqPZpM6Hrnc5BbWHrkusVt8dLveyqId6EFBE4zMCXHL0zPSvM65l8JJvpwmwXhDPCGI9
 og0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797998222; x=1798603022;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=yQq2a4WUe5ru3YsvUUcE1kZSWTYq4c2KGf9AkUT9v+4=;
 b=CALWTf21aC972oFf6W705K0Ph2RPv/87tJVzKRnDpV4z6t0+gSUBdqyVjGcTSTfwr4
 SWz2IR7B9+HgRkfirtIEdAmoBsYUchmrX9blLdhC4cnMxVGjZd2gdIfrtrKQTr5ylCKE
 70d1yRLUGOizy4wkRb1BZQpohIPlz4KW8q6zHC7ZG8Z6nw2Yw4F0Dp1/qYZwXJDz+Ldg
 BbLKY9TVLd4HJoO+zn06bsNlb5VxuaAU8AKmEBjPRvGcAgzVJ4j2xPjzJpQ13aTpVp7A
 XQZoDdNYVIStzWpDTQcPfHUf/pPIvo1ISJQXzAts50VYrDlH5aF+k9N77YD7tzZYne2V
 QJXw==
X-Gm-Message-State: AB4q+uFK9iC0kW//5Dwl0rCpUGm2QpnGzM+7OsdmZcBuRVB321f9Ayn3
 pDvzLHyJ8pHcmNnzzkBPBmqyD7q3unoyw+LUSPgxlA6SrzLFjLRW/p8S7yxUXhUaRrws+OO8l69
 5YjOJPbqSTthsDHZdSHmOpc2hNYW/7Lg=
X-Gm-Gg: AZFdTZeOnuPT6gf2EmwyImDLHcjunq2COs9fdjgv9vx7XVjWuzPqwbOqfuyXMFFp9Hw
 xW8lyaQTHav/vadt6GQC/9122XJuegkDpb1TkSXJRM89RPAWtSs+wU4NNvrIw91fbzsX+Ht6ufi
 MlkKtah9JjZDsA9GROgXhG7rDJIpEJkc/ZbwR/gn94vmxO0pQQzMPgkTun07QcHPtQiiHS4MgGb
 N4peESASyaDHtYnzEfSVatFDkbN7h6Wu9oQkRXfFH2See22AqAJxkR4oYAqsjWDQ/WnYNwjd4Dz
 tFuP11Tqm+W54+Hla30HG8JaYgNQXXGSjmhYHxYTMRXI6Ekzvgwnkz2cbh51Ja1DM2UoFFtRAGk
 G66fydnTp/g6eF4FXX8OfqPN7yclRw4DPb942rzrVqdxGSS68t5vuPYZf+T2odpD8C2Re0bWQw5
 VJCXQCulgcyWNJIb7bMhTz8MS06b8iLz+t4uErEhZKf17fN58pscCdgX46iqgNZ7B19g6C
X-Received: by 2002:a17:902:e551:b0:2f7:395c:56fb with SMTP id
 d9443c01a7336-2f771d480f1mr38851215ad.2.1797998221637; Tue, 22 Dec 2026
 19:57:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222144323.26979-1-a.munoz3327@gmail.com>
 <20261222144416-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261222144416-mutt-send-email-mst@kernel.org>
From: Ayrton Munoz <a.munoz3327@gmail.com>
Date: Tue, 22 Dec 2026 22:56:50 -0500
X-Gm-Features: Aa3M54omrgKxCVoJ6u1v6DC35l5H8EYfSbGxI9DBnTmcIlaR_VfUy75DaMwJcDQ
Message-ID: <CANxpYC8yNCKS6=6MkiYbXQFMiYK5XErgd31nYyUS_Y4jitYpOg@mail.gmail.com>
Subject: Re: [PATCH] virtio-snd: check period_bytes is non-zero
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, manos.pitsidianakis@linaro.org, kraxel@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::62e;
 envelope-from=a.munoz3327@gmail.com; helo=mail-pl1-x62e.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 2:45=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Tue, Dec 22, 2026 at 09:43:22AM -0500, Ayrton Munoz wrote:
> > Check if period_bytes is zero before checking if it divides buffer_byte=
s.
> > This avoids undefined behavior when computing buffer_bytes % period_byt=
es.
> > Without this a virtio-snd driver in the guest kernel can crash QEMU wit=
h
> > SIGFPE on x86 hosts.
> >
> > Fixes: 9a0f03f81575 ("virtio-snd: period_bytes divides buffer_bytes")
> > Signed-off-by: Ayrton Munoz <a.munoz3327@gmail.com>
> > ---
> >  hw/audio/virtio-snd.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
> > index 750f9b961e..69f2f19fe4 100644
> > --- a/hw/audio/virtio-snd.c
> > +++ b/hw/audio/virtio-snd.c
> > @@ -380,7 +380,7 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s,
> >          return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
> >      }
> >
> > -    if (le32_to_cpu(params->buffer_bytes)
> > +    if (params->period_bytes =3D=3D 0 || le32_to_cpu(params->buffer_by=
tes)
>
> break line after || pls
>
> >          % le32_to_cpu(params->period_bytes) !=3D 0) {
> >          error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divider =
of "
> >                       "buffer_bytes, i.e. buffer_bytes %% period_bytes =
=3D=3D 0. "

Actually I just saw this was already fixed, and just hasn't landed in
master. Sorry about that, I'll double-check qemu-devel logs next time.

https://lore.kernel.org/qemu-devel/20261202-fix-4998-v1-1-c903b2e6a465@lina=
ro.org/

