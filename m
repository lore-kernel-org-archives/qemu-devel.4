Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F16606A334
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 17:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=KWYtUVw4;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LDQvUdvq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg3rt-0002lK-2y; Tue, 22 Dec 2026 12:41:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xg3rr-0002ku-OU
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:41:43 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eashurov@redhat.com>)
 id 1xg3rp-0000ak-N5
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 12:41:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797961300;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=SdyNiCxgVDNb/QEoiAsuZR0qh9nDabLkvI6yJyWFQFc=;
 b=KWYtUVw4VVzxDTomLgxmf4ssUiBhywrY9Uvq+9qtL1yBFXMl2Q3bvp5q4UOx/+QerpeZrw
 oq+7P7NJaPxCTrGIvd6uzxZALv9qI6DS7+DKvw1QSjC1effFxH2sNcv6tk/PoPKaxxAoud
 0jqQIHdWsxyUyEBZRnDJydI//3bCXzg=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-261-fOqQNYccPi-jve2u2mik5g-1; Tue, 22 Dec 2026 17:41:37 +0000
X-MC-Unique: fOqQNYccPi-jve2u2mik5g-1
X-Mimecast-MFC-AGG-ID: fOqQNYccPi-jve2u2mik5g_1797961296
Received: by mail-lj1-f197.google.com with SMTP id
 38308e7fff4ca-3c07202ac07so4299291fa.3
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 09:41:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797961296; cv=none;
 d=google.com; s=arc-20260327;
 b=q/J42U/o9+IogQQwufigytLdWVQAmqOQQvpBZduCilY+V8kQc6Cv4Vs0Zec0Glc8sL
 ook0tJO4re+kMzL2PHcgFKXnU/qz/EaHVFf8UCGaEFkawmRbeMOKU+eJxhCenUfoYmoA
 Er3wolCWlxx+pixGIBQxjvoI5gDWxxdAptFTuCILtHpelsws0k6WTDxI0QhW4OCvp9E5
 OYqYYbHu9ymMExwt1V5Mc2BI7lIyl+aSSucQW9rBuLtUN3yf4Dw9e3R39Z+94DcxT3qH
 dcMwWf1juEJdHA0myutSWWLRQS5+7Y8r34wxRCUpuR+4p+cPDl1fNXeilVXRDYyKYQH8
 Fwbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=SdyNiCxgVDNb/QEoiAsuZR0qh9nDabLkvI6yJyWFQFc=;
 fh=/zFh+9tWfZJPmaMRomQUd8/w+tTMDLzvJuduyG0PghY=;
 b=dxA5Pbkcb6kONWGGQWAbXa57B/HJOGamxI3E2LG3yzJFV8li5tyU5rKbVC1YXZ7ccg
 lKG3mt+vSk9212jurH0p8del/nAhsw+hHOj/F5xYpqucir+Fxn23pkYiESCI+xFNfiLo
 x7r5m7luagooDzlLS1A7kmpNcoPpGGVu8lnLBJwww7CZwxdZhm6oj2p9HRu13xHqC2M6
 fB5OPEJabILjL/9jq5JiJgNtQy3FMqNPYfxqEioHbaM3fxfO6JHDVNdk8tkGASUz7uhx
 NP/Go9GZ7bhQ9FsLiQb8QrjD20+/CCOR0y2effbJvhMANYkJlDEFDJyXUAp6ao9HMBX3
 Xeqw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797961296; x=1798566096; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SdyNiCxgVDNb/QEoiAsuZR0qh9nDabLkvI6yJyWFQFc=;
 b=LDQvUdvqrF+a6h9+IPtmqVFp7grqkjFlAsxeyqEuAvvK58irzR+W61jtPquBShLkrw
 nLIFg4unDuyXBWdhHyQKn7JRXR2xnQHUat6BVuD5fThfAa8vg6tCw/UNF6FN02hU4hFx
 jB0d4nJm3ScTFG+MtUrWnH64E32rihPLplZ2UubcfCeqSwJYuXLeKHw1KykkW6+4jCX4
 DiLoAQBe24Qd0nBme0NFYt/ab204kyPnwezAbLhnNt02uEZ1vkn1grqrLtdZRmI0ZRng
 jfe+bKqP86FQ8rzNaZdALW132zyeg6LfwfhnzFqmQrWZ3OcB9yWE26xi0jipFUECMc85
 WxxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961296; x=1798566096;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SdyNiCxgVDNb/QEoiAsuZR0qh9nDabLkvI6yJyWFQFc=;
 b=oJcWk7trOHU8/sHd8o2KWy3TdqGuo0oCg6pSVo8tKoUS+F+lm29M57w/Zh9b7uUKwO
 YCm88+K5/CdwLfsUqNLvl08bkK5vB9/VazDw3POn2z1Tnj4uquIgpJ92yLl/uqKIJgSP
 CEjBaBwSHpu6nSK0FPoYP0RG3VQtrh1ZmaSWKxDHWZMaEpNs9E0iDeTup1mcd8nYXmLk
 MOfUAsCkgkaa8g19+ZFoLGyp9JY7jzWJV9wmBCFlo7956BqdPKtw0yRfohfLW9qn1aOD
 e20x1/H0do8vENYwm9fOwSTwVawnf4sByGbUhSXQAIyxA8Xl0DDXpanRQtmPepc/Y9os
 4iBA==
X-Gm-Message-State: AB4q+uH4qy8sIYL6NrxK27Xn/1S0Z3obUWPouVfh2EQHbNvUn7xasN4K
 X4b/AxxZ39wJYoogTMLaI+n7HKOQE33w9HwOz8zcB9DHu/bw4gKDtJFjARcPWQHUzsncM76KiXD
 5TrZ/QVtGF5yPvnjF1YALFyrllMf6UDovrLuhEUJEcNhSYwIrjxFFQho+TpdQo2FNgOLmoaydPA
 aU2XXYKGNy+gwoUi2xKedPPFJfVdC90zQ=
X-Gm-Gg: AZFdTZetbT3rgUyDMa4TqlO2fviE8zueuywSDxfOGp7TFNCRN/gNoTKuAaV4wV6e+J/
 n3zb6nDb255Yz2jwwMxkXBsB0X1dj07EcDTFn2dg3qTL3izTCjkXqiwPLfotdBGeukA6LtoWCIP
 P2YvfTnOx1GLvZdOyVbA7nUf+PFh53LzzqyTCZeXaf+1Mh6oykhS+Yz4Pe5EOvnOk3AhzhJYnm9
 SViXxT0AVfR7VvTykVyHbgSavPLAw==
X-Received: by 2002:a2e:bea6:0:b0:3ac:e25f:3082 with SMTP id
 38308e7fff4ca-3c254b1f629mr8001121fa.23.1797961295759; 
 Tue, 22 Dec 2026 09:41:35 -0800 (PST)
X-Received: by 2002:a2e:bea6:0:b0:3ac:e25f:3082 with SMTP id
 38308e7fff4ca-3c254b1f629mr8001051fa.23.1797961295362; Tue, 22 Dec 2026
 09:41:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217132313.3978365-1-eashurov@redhat.com>
 <20261217132313.3978365-4-eashurov@redhat.com>
 <20261217145944.155819-1-pbonzini@redhat.com>
In-Reply-To: <20261217145944.155819-1-pbonzini@redhat.com>
From: Elizabeth Ashurov <eashurov@redhat.com>
Date: Tue, 22 Dec 2026 19:41:24 +0200
X-Gm-Features: Aa3M54qQfeXqq7JmmZ618AAcGPnb47JyBHudHbIosgETOvHIJ6INRU0p11UwR1g
Message-ID: <CAK957kEb_xkuJ57j8N1s0tUA1hmc_4aBr_AezbV3Gz6Fh-no9A@mail.gmail.com>
Subject: Re: [PATCH 3/4] scripts: Convert qemu-version to Python
To: Paolo Bonzini <pbonzini@redhat.com>
Cc: qemu-devel@nongnu.org, kkostiuk@redhat.com, yvugenfi@redhat.com, 
 marcandre.lureau@redhat.com, berrange@redhat.com, jsnow@redhat.com, 
 peter.maydell@linaro.org, mchehab+huawei@kernel.org, 
 pierrick.bouvier@oss.qualcomm.com, crosa@redhat.com
Content-Type: multipart/alternative; boundary="000000000000548f5d06633c7cf1"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eashurov@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000548f5d06633c7cf1
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

I've addressed your comments in v2 and sent the updated series.

Thanks for the review!

On Thu, Dec 17, 2026 at 4:59=E2=80=AFPM Paolo Bonzini <pbonzini@redhat.com>=
 wrote:

> On Thu, 17 Dec 2026 15:23:12 +0200, Elizabeth Ashurov wrote:
> > Replace qemu-version.sh with Python to remove the shell dependency
> > for native Windows builds. Preserve the package version and Git
> > version lookup.
> >
> > Signed-off-by: Elizabeth Ashurov <eashurov@redhat.com>
> > ---
> >  meson.build             |  2 +-
> >  scripts/qemu-version.py | 39 +++++++++++++++++++++++++++++++++++++++
> >  scripts/qemu-version.sh | 25 -------------------------
> >  3 files changed, 40 insertions(+), 26 deletions(-)
> >  create mode 100644 scripts/qemu-version.py
> >  delete mode 100755 scripts/qemu-version.sh
> >
> > diff --git a/meson.build b/meson.build
> > index 698f864214..b90faf9223 100644
> > --- a/meson.build
> > +++ b/meson.build
> > @@ -3560,7 +3560,7 @@ tracetool_depends =3D files(
> >    'scripts/tracetool/__init__.py',
> >  )
> >
> > -qemu_version_cmd =3D [find_program('scripts/qemu-version.sh'),
> > +qemu_version_cmd =3D [python, files('scripts/qemu-version.py'),
> >                      meson.current_source_dir(),
> >                      get_option('pkgversion'), meson.project_version()]
>
> Same comment as the previous patches.
>
> > +def git_describe(source_dir):
> > +    if not (Path(source_dir) / '.git').exists():
> > +        return b''
> > +
> > +    try:
> > +        result =3D subprocess.run(
> > +            ['git', 'describe', '--match', 'v*', '--dirty'],
> > +            cwd=3Dsource_dir, stdout=3Dsubprocess.PIPE, check=3DFalse,
>
> Add text=3DTrue and, again, there will be no need to handle CR or
> do the os.fsencode() below.
>
> Paolo
>
> > +    return result.stdout.rstrip(b'\r\n')
> > +
> > +
> > +def main():
> > +    source_dir, pkgversion, version =3D sys.argv[1:]
> > +    pkgversion =3D os.fsencode(pkgversion) or git_describe(source_dir)
> > +    fullversion =3D os.fsencode(version)
> > +    if pkgversion:
> > +        fullversion +=3D b' (%s)' % pkgversion
>
>

--000000000000548f5d06633c7cf1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p>Hi Paolo,</p><p>I&#39;ve addressed your comments in v2 =
and sent the updated series.</p><p>Thanks for the review!</p></div><br><div=
 class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmai=
l_attr">On Thu, Dec 17, 2026 at 4:59=E2=80=AFPM Paolo Bonzini &lt;<a href=
=3D"mailto:pbonzini@redhat.com">pbonzini@redhat.com</a>&gt; wrote:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border=
-left:1px solid rgb(204,204,204);padding-left:1ex">On Thu, 17 Dec 2026 15:2=
3:12 +0200, Elizabeth Ashurov wrote:<br>
&gt; Replace qemu-version.sh with Python to remove the shell dependency<br>
&gt; for native Windows builds. Preserve the package version and Git<br>
&gt; version lookup.<br>
&gt;<br>
&gt; Signed-off-by: Elizabeth Ashurov &lt;<a href=3D"mailto:eashurov@redhat=
.com" target=3D"_blank">eashurov@redhat.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 meson.build=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=
=A0 2 +-<br>
&gt;=C2=A0 scripts/qemu-version.py | 39 +++++++++++++++++++++++++++++++++++=
++++<br>
&gt;=C2=A0 scripts/qemu-version.sh | 25 -------------------------<br>
&gt;=C2=A0 3 files changed, 40 insertions(+), 26 deletions(-)<br>
&gt;=C2=A0 create mode 100644 scripts/qemu-version.py<br>
&gt;=C2=A0 delete mode 100755 scripts/qemu-version.sh<br>
&gt;<br>
&gt; diff --git a/meson.build b/meson.build<br>
&gt; index 698f864214..b90faf9223 100644<br>
&gt; --- a/meson.build<br>
&gt; +++ b/meson.build<br>
&gt; @@ -3560,7 +3560,7 @@ tracetool_depends =3D files(<br>
&gt;=C2=A0 =C2=A0 &#39;scripts/tracetool/__init__.py&#39;,<br>
&gt;=C2=A0 )<br>
&gt;=C2=A0 <br>
&gt; -qemu_version_cmd =3D [find_program(&#39;scripts/qemu-version.sh&#39;)=
,<br>
&gt; +qemu_version_cmd =3D [python, files(&#39;scripts/qemu-version.py&#39;=
),<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 meson.current_source_dir(),<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 get_option(&#39;pkgversion&#39;), meson.project_version()]<br>
<br>
Same comment as the previous patches.<br>
<br>
&gt; +def git_describe(source_dir):<br>
&gt; +=C2=A0 =C2=A0 if not (Path(source_dir) / &#39;.git&#39;).exists():<br=
>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 return b&#39;&#39;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 try:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 result =3D subprocess.run(<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [&#39;git&#39;, &#39;descri=
be&#39;, &#39;--match&#39;, &#39;v*&#39;, &#39;--dirty&#39;],<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cwd=3Dsource_dir, stdout=3D=
subprocess.PIPE, check=3DFalse,<br>
<br>
Add text=3DTrue and, again, there will be no need to handle CR or<br>
do the os.fsencode() below.<br>
<br>
Paolo<br>
<br>
&gt; +=C2=A0 =C2=A0 return result.stdout.rstrip(b&#39;\r\n&#39;)<br>
&gt; +<br>
&gt; +<br>
&gt; +def main():<br>
&gt; +=C2=A0 =C2=A0 source_dir, pkgversion, version =3D sys.argv[1:]<br>
&gt; +=C2=A0 =C2=A0 pkgversion =3D os.fsencode(pkgversion) or git_describe(=
source_dir)<br>
&gt; +=C2=A0 =C2=A0 fullversion =3D os.fsencode(version)<br>
&gt; +=C2=A0 =C2=A0 if pkgversion:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 fullversion +=3D b&#39; (%s)&#39; % pkgve=
rsion<br>
<br>
</blockquote></div>

--000000000000548f5d06633c7cf1--

