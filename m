Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 404DC606A69D
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FQa4XsdF;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H3iYh4w3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg7I2-0003Px-AZ; Tue, 22 Dec 2026 16:20:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xg7I1-0003Pl-E5
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:20:57 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlureau@redhat.com>)
 id 1xg7Hy-0003jS-9Y
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 16:20:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797974452;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NkQiAdcrdnyU8Sx16/3FIf+x4uZPs8P+2B7Y6gA6BLw=;
 b=FQa4XsdF/9+34rNF8gJRKeJb1ZyiGWT7759N088iw2f9pxFGCquea5KGHfAlhROBVO785T
 ZjNw5xL1SoL2oM21bfZBK8yBBpgee3HmwBvRROkYMw9nS2Rbj/TPG7APEiY0o1VqxeYEKu
 2JbSBjnFgIVNnmOnfqz6QbZW7QwfN2E=
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com
 [209.85.214.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-117-dQ-hxMNoPrCDe4uE0OQ-sg-1; Tue, 22 Dec 2026 21:20:50 +0000
X-MC-Unique: dQ-hxMNoPrCDe4uE0OQ-sg-1
X-Mimecast-MFC-AGG-ID: dQ-hxMNoPrCDe4uE0OQ-sg_1797974450
Received: by mail-pl1-f200.google.com with SMTP id
 d9443c01a7336-2f77ed2aefcso7742995ad.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 13:20:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797974450; cv=none;
 d=google.com; s=arc-20260327;
 b=WM5eg+kWU7zB0Q3FqqvrfpwyPw+3Axoxk31jHOUs2k8URvDF0IYurRG0Yw3ooshdzW
 6HfAeOs6oMrUKpw/LAtkTIiemSwR5Yh19hbv8hkXVPNCK/Fjlu8n2YEWZewXGNz1gm5Z
 wWcKy5XCbnF5cHokPaIOTFM1jr0XUppVjDZyqFZU2/V3C/5kPNEO1ZIDx60gUEuncqoe
 9CNTwCYNkGdz4ddQXwPdn+u8oMG0ZITNj3HnpxEGAdeWEQpup34TJ4736jrM8HmdyeYI
 t8xwyfCz/mYZETIsTxwU6Ny2wb6wNw+o28C8+scszpeRnscILjcWMVdDwRUnXVKBr77N
 NHbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=NkQiAdcrdnyU8Sx16/3FIf+x4uZPs8P+2B7Y6gA6BLw=;
 fh=HjeVY4D9xFwhi+HBHd7JT/Mqo9uoEVztpSw/pIyObfA=;
 b=b/8DeynwcXdRODzQvPT64xcj+/BQDUtfHEh0p5vdTw+Xd/8EoxU3LyzENLWDJQYqmB
 6/BTJe1irtp22Q+Hs48po4G3qZFbAI1yUFbt9PZBEPd7dtV8+glEnyHbx8ArpSIeHoZn
 ILcj4moc2C7TbdYn8Tbqq78WIFU5VHnwC/yq6AZOPHZ6amZYCbwsWF0/jgFSWZCv7Jz/
 PRpf/rtG2OffrVv+YwqwiadmKskCTKytpyWnDLvFUH6ShRCgLzbLey3FisvtPSKAmY6/
 l5zjq5uuefWG/RtkAVD8k+Ea69btd53m1mf8EkiWhjwUApPWQ0nl4x84euKnInN0+g84
 UeAQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=redhat.com; s=google; t=1797974450; x=1798579250; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NkQiAdcrdnyU8Sx16/3FIf+x4uZPs8P+2B7Y6gA6BLw=;
 b=H3iYh4w33BmBAELYrFZGJmjYzpwGEEl5CxqdBgCjrOll+BI8WAtecE8Bz+tFEZpcFG
 A2qHY9i1Zf/wsH6VOVD0FMknIIMSyMu0W69QtdSsg7n4LMHL7KI1I+EqbElK29H+sDvq
 68Itofd/eyVHiZGrdUIeh4Wdr2yso5zeqSDwXoMBai+1/7aDIdwtYW0Wc0MFmPUOAme8
 LQpFNf+Kupy2wRtx34ETQ2in5x+0c8MW8K2Bt76xVTjuRnZIG/mtbcVjjq0bieEDybfl
 dePgpXTgklczsciSVOMpBonF9d6Mw7rlv23ATJTM7NBriLQYEjdPYBnRw68Q4tM3z0JJ
 LSgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797974450; x=1798579250;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NkQiAdcrdnyU8Sx16/3FIf+x4uZPs8P+2B7Y6gA6BLw=;
 b=cNZfN1AEgGGMAaRq/ANOxCggXeFp3nlRgKf7ZA/HJEQ9fcDB5KH/+8z4VKj7bBlCMC
 bjMiDKZyfJH2sJyuRA5jctiXmvbpFpGvhYFvGdFnRwZgID7M0/FcKnuJ85W2c2J+Vx2b
 3yaSIDpraBoc5aPLzuT/72nddgq8M2t455THZ+9FrfxPl6/CLN0b8Ko/n3zvGIYbUUbC
 9abC5/LwU5JvLP4pKj8QCn/GeWxyCpxoAkUpkrnsMq+P7iUjSoipkhaOQf6bcewHpDXZ
 ZeqDdSgiVRkhKrBNuhe4qMLh9VQ+hKCamHtrCeGowD1JsbirwXtt8uxFBmSQXvtlhCqJ
 +J/w==
X-Gm-Message-State: AB4q+uE3+v/O1zyDUJwzyb1vaoob+NNz7Ub9VsF8QBPBOfqHPVJ82pYj
 10+/rkrrZnrLhit153mgciTy0n2HwktDGgHxGnlhvRiAvJIT7RZblro4QwOqNIkILG4l+pplahT
 0RS70EGX5wPWOqF1b2mc5qy3wekDcU6hMq6zsbMpd4fnVe6Dg++05pXiu7GGDR3B+700/orem7p
 VVMGJoyQJ6JQNMjUU1HNcMtxEkSPV/9wc=
X-Gm-Gg: AZFdTZfkI0h0eXlCXF65MPeRhZZTHpMkreHE/B6dOWyHBrxjY7X5URkWubcezrRY/K+
 VOKqD8NFi3Sj9+HdhuKyMc9c9lC5fjtm/4llUgGOqJ3i+hfH1sEoHjXdmlYqUkeS+ugToVqXF2o
 ARde7QRPzG9qbZSDjDRh43WE0+9vk8Ze5eQb8Ud8aUA9E2bJU3laxB4cP/dBftyl12Mhc692wOP
 Hxpda+qRyG1bIi7B/56dJbGPNxesnV9cPiECGz3gFZY5LlUYFGr87RtFwXJuj8DDEkySXf13688
 oGojqLbw6pri
X-Received: by 2002:a17:90b:1a8d:b0:3bb:721d:d69e with SMTP id
 98e67ed59e1d1-3bbbb7e0191mr2573632a91.45.1797974449562; 
 Tue, 22 Dec 2026 13:20:49 -0800 (PST)
X-Received: by 2002:a17:90b:1a8d:b0:3bb:721d:d69e with SMTP id
 98e67ed59e1d1-3bbbb7e0191mr2573614a91.45.1797974449044; Tue, 22 Dec 2026
 13:20:49 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-ui-spice-dependency-clean-v1-1-57116fc904f6@gmail.com>
In-Reply-To: <20261222-ui-spice-dependency-clean-v1-1-57116fc904f6@gmail.com>
From: =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>
Date: Wed, 23 Dec 2026 01:20:37 +0400
X-Gm-Features: Aa3M54oYEYH1btseU3dE0wJnKATcOG8ppcKYeTf0beCwioyDPVdbNp-xf6AzNi0
Message-ID: <CAMxuvaz=ft6=gtYtd0br6n6ESkwuYovd1WHCtUbXRxsrquU_sA@mail.gmail.com>
Subject: Re: [PATCH] ui: propagate Spice headers to UI consumers
To: Vatsalpatni73 <vatsalpatni73@gmail.com>
Cc: qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=170.10.129.124; envelope-from=mlureau@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

On Tue, Dec 22, 2026 at 9:43=E2=80=AFPM Vatsalpatni73 <vatsalpatni73@gmail.=
com> wrote:
>
> Building with --without-default-features --enable-spice fails in ui/ui-qm=
p-cmds.c with "spice.h: No such file or directory".
>
> The ui dependency only propagates pixman. With HMP enabled, migration/mes=
on.build adds spice_headers to system_ss, masking the missing dependency; d=
isabling HMP removes that include path.
>
> Propagate spice_headers through ui so consumers inherit the include path.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5215
> Signed-off-by: Vatsalpatni73 <vatsalpatni73@gmail.com>

../configure --without-default-features --enable-pixman --enable-spice
&& make succeeded here
what am I missing?

> ---
>  ui/meson.build | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/ui/meson.build b/ui/meson.build
> index 39829a2c6e..ba558b7e6c 100644
> --- a/ui/meson.build
> +++ b/ui/meson.build
> @@ -51,7 +51,7 @@ endif
>  libui =3D static_library('qemuui', libui_sources + genh,
>    dependencies: [pixman, spice_headers],
>    build_by_default: false)
> -ui =3D declare_dependency(objects: libui.extract_all_objects(recursive: =
false), dependencies: [pixman])
> +ui =3D declare_dependency(objects: libui.extract_all_objects(recursive: =
false), dependencies: [pixman, spice_headers])
>  system_ss.add(png)
>  system_ss.add(files(
>    'input-barrier.c',
>
> ---
> base-commit: fed0d8d56bfb507efe66c757cd0b8e41dac3e61f
> change-id: 20261218-ui-spice-dependency-clean-d570eb05895a
>
> Best regards,
> --
> Vatsalpatni73 <vatsalpatni73@gmail.com>
>
>

