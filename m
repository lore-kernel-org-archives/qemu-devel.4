Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC63606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nCbx5uG7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgJoc-0003Xo-9w; Wed, 23 Dec 2026 05:43:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xgJoa-0003WU-Ti
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:43:24 -0500
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xgJoZ-0005RF-0V
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 05:43:24 -0500
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4f13ac1b5e1so850729f8f.2
 for <qemu-devel@nongnu.org>; Wed, 23 Dec 2026 02:43:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798022601; cv=none;
 d=google.com; s=arc-20260327;
 b=po7u4L8bEJZuiMu8Ot2/NSlEaNEv1K6bAMfWTYvU4JTCXX2v6AEvrMeBwRhkGCD1Jg
 xFwDBee0axE69zSg3EG1wKTsZcJpjiD90HhsqK1adSpqEeKOD0/dMnpZTDlYXsw/1U7z
 KPqb53JeeHHhCMyQjQDkW7Jf3BBMs1bSHLjenmd4NwuqbD8r4SRnTkCOYp1o3tM+A20t
 naGqg+PGihuQRnLB5xH29CdGcXyDM8I3/hjH17Bs1QfkuCk52nU1ZWiiDINPMW2U4rWH
 ih37H0Wn9O6pCALROAQS0E0xj0YHmXgeYVEuuMxqf/zTq+dCQNZSnEDBoN4CCopdT/E3
 0Xsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=fmGoKJuOdmpZUCX9wcUKPe+bYv4IxQWboPxhkp0Y1fU=;
 fh=lbdRqlTcYQTBXHLBdaIx0wWO6Vrd5Rv6ZDoqtcEtHN8=;
 b=hOiCBm7nGVdsFHtJ787WRsFo0M/+klfxxrqqysFzHQ4lTZe4LM7OWPRin/vIYK6AHy
 NBSMd536n8yop1CkOI5io6xReecUCg04BoUP0lDj+ZtWS0APTHGvdiPRzLLfFIiNd5oC
 /RiSKdf9d84LhpeAC/WruZd5Nx2AoNf98ZjcALfWm7AIw5Y223LZrxmLxI8kH6cOnWR8
 S8q+Nv5IqH11I9QE/5KPuNUfQLCRUxVYUqSaO31dzAY/n/li2EolPtaMGUWHzfQdQiRQ
 0mZqb9YaVaQQzJMlgT9Ii+8zsMCN9najad0TXordNeKEVQadM4qU5Hxm9A12RTwLJDrf
 o8xg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798022601; x=1798627401; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fmGoKJuOdmpZUCX9wcUKPe+bYv4IxQWboPxhkp0Y1fU=;
 b=nCbx5uG7emy/lDKlouhGXXfTqH8KNlTmeN7/B3ghemRZOot7G3/zJEQzzYbDs6spgG
 X0QLjN54x9QmMnPof9bzhsM1t0+lBLR9D8AyakcaajMxaC2VWDxdHblW5hN32Nw4cDn8
 2KYph6c1Agz8i0XpihdAtcTNunvVc6XrbOc4cmqUc8nQFIyyLk+5y3nqS4oOS2+TqAjM
 o/8kvd2YwP6hqlPzaql2D9Ehd/Zr+7K6yuttQ0ZExKibUL9dd1BNMPtqliD/MUjzDV2R
 AnHGrwqdOEFgExp6vuSXNto40L3aO1kuOkZm+z0ori+t1oxGW6Da99OgMx3BBrghxTdq
 hUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798022601; x=1798627401;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fmGoKJuOdmpZUCX9wcUKPe+bYv4IxQWboPxhkp0Y1fU=;
 b=Tt7qK4SyEuTclJgXNJP07RLCarqUf4l0Tk9iJ99GhN9UfR/3VJ02ubJK4P9Xh17Q0c
 zLldmTdPuWGeCQ5M0CVVjDrl4M/UI5kk0ZZj9Us3ctgij5Mnwj+D2u1Q1VFesTaUY0QA
 8E1PbZAorxbxgyT1xCK/Ad4FoPk+4zYH2jJPSCtzXH4wjcw2QQyIIQRIO78ayRdAUZaA
 sHPmGvdYomKoJs54FIvqyUAnIl1Uqqib182UwnrK2XWjaTu94an5Washtu9mqlMaV+5o
 BL5svztMRs5rZ1jUbMsLMteODlulLxJj3iZdyrjNMCwXuza7myMQaJwoTHLIRHVetyRD
 rX0Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGvnh8GiES+gmthcwqgI/dQK5v2UoWEgVI5zX1bBATEW4bpcbI7CrBaHml6dVoEw7goLSw0/MSssTiB@nongnu.org
X-Gm-Message-State: AB4q+uEwNNtrNmf7oGhG5yFzD5SIpbeEhwQu9S+VZs8oo3HQw5k/SBJa
 l5ir5EHXLeUeIxocy0meHdk9dWQCLASDETv4lFIbo22X/OCBMUps5BmAvdFbjfBmIWKSYBcTcsN
 Nhiv4AeqlIFbw/q33L+pvVpwt5TIXT/TIEzpUhNvSh6IpRS65FTHwEWQ=
X-Gm-Gg: AZFdTZf8NPNEP0gC6BeD0sUwSsRveW2bdKz2nF4lWRq7RfY5vMu1FGXyuBbG2q9GuWE
 O9USAyyuO4TmgdTnXQbxsuXqqRtPiWIXB84qrMJQWCvoNorQeaCgd8vFV+p5doUbPin7LqnyqVo
 Gg8ULns4TKDuQSznFCU/OS4/SJArqGRLX3vg9n1UBTywFGBTgY1+NqYd5mEurf9RbwHIjKI51z+
 ZDAepkFapURN3CD/Rqzs1yBDNPIf8KyNTyB75iYUL68Bm1XRN6wOgPVqIfCOeEGiRfcT9MVLeut
 gbCAOd62Nx/T74V9Fqv81jlPCpdF/z18LC8YzNQ1PHkq3WH8Ow3HWZtkc96SuNiUauEr4VjCln+
 hsDJk8LU4j9bKKWGvnHhN+1h1mPQgOFj2lEN+W0fOu5OKzXsGG3n8QElnglZfIlXURpZGBWwFdw
 SuEhQ9QRnZr6ptjEMBow+X6MXpoDitoFBTRt7r5m1QN//ZHu619TMkJm3MSeAiBvuHtdFHlnE3F
 LrpvX69nFQQV61BzE/3A9MZHHFUU7bXnmpJL4Vk
X-Received: by 2002:a05:600c:4e08:b0:4bc:3399:c9bb with SMTP id
 5b1f17b1804b1-4bdcf8c05ebmr88091985e9.14.1798022600862; Wed, 23 Dec 2026
 02:43:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222144323.26979-1-a.munoz3327@gmail.com>
 <20261222144416-mutt-send-email-mst@kernel.org>
 <CANxpYC8yNCKS6=6MkiYbXQFMiYK5XErgd31nYyUS_Y4jitYpOg@mail.gmail.com>
In-Reply-To: <CANxpYC8yNCKS6=6MkiYbXQFMiYK5XErgd31nYyUS_Y4jitYpOg@mail.gmail.com>
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Wed, 23 Dec 2026 12:42:54 +0200
X-Gm-Features: Aa3M54p5sAkMK-RTGqE25yUgTtAvb3HPfChm2gjvjIHIYm3ENB7foRuiJXnTUdg
Message-ID: <CAAjaMXYwcuVBkDUu1aOjQZXZ4DjdOOH1J09402BeSXYPv7Y5sw@mail.gmail.com>
Subject: Re: [PATCH] virtio-snd: check period_bytes is non-zero
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Ayrton Munoz <a.munoz3327@gmail.com>, qemu-devel@nongnu.org,
 kraxel@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x432.google.com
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

On Wed, Dec 23, 2026 at 5:57=E2=80=AFAM Ayrton Munoz <a.munoz3327@gmail.com=
> wrote:
>
> On Tue, Dec 22, 2026 at 2:45=E2=80=AFPM Michael S. Tsirkin <mst@redhat.co=
m> wrote:
> >
> > On Tue, Dec 22, 2026 at 09:43:22AM -0500, Ayrton Munoz wrote:
> > > Check if period_bytes is zero before checking if it divides buffer_by=
tes.
> > > This avoids undefined behavior when computing buffer_bytes % period_b=
ytes.
> > > Without this a virtio-snd driver in the guest kernel can crash QEMU w=
ith
> > > SIGFPE on x86 hosts.
> > >
> > > Fixes: 9a0f03f81575 ("virtio-snd: period_bytes divides buffer_bytes")
> > > Signed-off-by: Ayrton Munoz <a.munoz3327@gmail.com>
> > > ---
> > >  hw/audio/virtio-snd.c | 2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > >
> > > diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
> > > index 750f9b961e..69f2f19fe4 100644
> > > --- a/hw/audio/virtio-snd.c
> > > +++ b/hw/audio/virtio-snd.c
> > > @@ -380,7 +380,7 @@ uint32_t virtio_snd_set_pcm_params(VirtIOSound *s=
,
> > >          return cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
> > >      }
> > >
> > > -    if (le32_to_cpu(params->buffer_bytes)
> > > +    if (params->period_bytes =3D=3D 0 || le32_to_cpu(params->buffer_=
bytes)
> >
> > break line after || pls
> >
> > >          % le32_to_cpu(params->period_bytes) !=3D 0) {
> > >          error_report("%s: 5.14.6.6.3.2 period_bytes MUST be a divide=
r of "
> > >                       "buffer_bytes, i.e. buffer_bytes %% period_byte=
s =3D=3D 0. "
>
> Actually I just saw this was already fixed, and just hasn't landed in
> master. Sorry about that, I'll double-check qemu-devel logs next time.
>
> https://lore.kernel.org/qemu-devel/20261202-fix-4998-v1-1-c903b2e6a465@li=
naro.org/

Yes indeed.

Michael, could you pick up that patch? I could send a PR myself, but
it's not urgent and it's only one patch anyway.

--=20
Manos Pitsidianakis
Emulation and Virtualization Engineer at Linaro Ltd

