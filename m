Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F0C606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 16:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=WCcGUIU7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiweD-0005LY-Nx; Wed, 30 Dec 2026 11:35:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xiwdf-000574-Cr
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 11:35:01 -0500
Received: from mail-ot1-x32b.google.com ([2607:f8b0:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <max.chou@sifive.com>)
 id 1xiwdd-0001xU-Is
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 11:34:59 -0500
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-868794f0d31so822971a34.3
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 08:34:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798648496; cv=none;
 d=google.com; s=arc-20260327;
 b=hdS7PHepJ+u3789gZIP0G1tiH5zOpkBufdXuQzBPriCGb2qO9oTMvGmBQdSJE2alif
 eW4gHJBHh9GfsXt23wEiTIkr1q6D11ow1pyoEA3LHFIFOb0Sv8DHzlcI/7i83ELawAqX
 lwRgRI2FZ2S9ZRc3xCoBC1Z2RoX1J3JTRYBImeejmaDETBo3GcqvcftNWY4iaz8kthYD
 8SLqN4C70mGjjOVwuQ6+BOkNqpOqvopWZUu4h7/6es3gw5hf6mWHjuxsyEqE8zPaTCnQ
 IczoznNS/lv2XGdAuwsK731warv9O9SUC0wwBuHB8fU4PG5/fgtXFa13oP1zuqaUODEo
 c22g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=eIwMVBBoNBuoJo2wrTE3KWNlJ2u/aJp9TB2NAMRkMRM=;
 fh=p3SHTbFOq2qdK7GmMtM7YnQy/Cmke069VqjuwX302jM=;
 b=EDZyGbc3gcgVtlBv3FqqzAgsjWk9nzyjoRyVX/mrCXdfFzmGSz1B0JNBFSGlAbtUE1
 Oxp5yWayxDcSyfPh4k2RXBtOEeypDmhanlPDY8PoDx65oZj6i/dG3uzYlRPFBj7DUIg+
 68Rte/kZHya/orENkRVpBEJFJNcsD0XrSNezQtA4XBCJIBAgw1q4D2DMDBBt3N9mHo38
 6YPSpjx4gZaPITkwWLaxSIJ+LJtagss1ZqpTRGVyJNNAZU5j0t6++jZqk7WtXooVR5S6
 xQBmx/tWjN0d4JzvlTj/KqpT+V3JRykNlyPB7BRf5Dqf94H/R3DB5E4f+KMn55deV3MB
 lEZQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1798648496; x=1799253296; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=eIwMVBBoNBuoJo2wrTE3KWNlJ2u/aJp9TB2NAMRkMRM=;
 b=WCcGUIU7YJpwRKID9FpuccCgpPkcFB6VO255rPlWwqc4yOSDmOqhFbwdu4LSAtQRBm
 OBdukVzOfYJgEHogkSq6vw+voTGjPiS4E0f7tDtJAUirvSE+QSNApNYWJzrMKuC7lSUa
 nkptc15uvUO9hgFE70Q9IUYOthGqHKDCIiwDg6uh1ruUzXi+0V6hmDGgbead5SWThfxO
 xtmgmQZNV9CsKSOycl/Bktt2DAacersuR8DnOwvrcwkhV244B0XTWnYAU1F16qQxiiTd
 u/OuSfVrXC1f3zCoafl/ka/+x6z0ixJtnbewXFiXa2WFYIyyW0vM0u+WUSUpMzrUt4MP
 aOyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798648496; x=1799253296;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=eIwMVBBoNBuoJo2wrTE3KWNlJ2u/aJp9TB2NAMRkMRM=;
 b=VFYxzwRmE9q6ppMr8+4kSYkkVdMAzmh7yxQIJJsUcLqhsHQGVSilLpic5AfCpZSsZf
 weL9xZTC+622OeGGeF3CWJSwg2T1iDwnB56zVF108hTti3ui/509uzZvW0y+Em5Brk57
 Xu1ZHZF5X8wGqkc7u/5uH3+DPEEVwQifaNtpFkIj5mmJFdzUfyqwMvWx8v1zytmI/iMP
 ilaG0FVa9jpt4CEZdYM05ZgBSbOnOSdA6I0l2KnD3tfeb64qjKfYOCg38vozokjyGD45
 5IszEVRJYz8Wd9PLfy5Epop2GAOte16eXxgXVLY8Sy6WxnR2xUnE+2En4Bl1ERa7oqQ0
 izwQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFY59AyxR8M5zMTFHYA/LeMpGSl9xz8h/P5p0HamfSKQ/GjBSjCIY7gvdCalbCYUIEMWgS0yUP4S4jy@nongnu.org
X-Gm-Message-State: AB4q+uHRaP5QO1Cm1lRIm3BiL0XZkB3795+MyJDEl5k+yR78XOfyNBdE
 J6ELsmy0LSeEq347NCvWEgcL2eGEJ+zRPjwmUpkA88A/dE1K6y/cbnokjXYB58ovBYeqVqbQ4w/
 WPCm8yoozieJzFJ8dp4hL73URmXZPPtxJH0zWVi+7qA==
X-Gm-Gg: AZFdTZcfaW6XYi9ODBKtEe1Gaj6sV3DZRc9++B7fSlyEpSRujDRtS1DFCXmSrUAsHX4
 HfeznsqR7tq+/hnts7JgANzxxcMO1BnQlg7t7aofnWykipMlf+EUsag0XQMda87rJf1apSqY6kg
 T3nbvVM9QKNiHrW0S8NXKpOGQ+XjQqJ9VtRpHdQKwM185i3G6i3zMdkrtHdGkdBhVwHn/9yQxAD
 dNUaRIjx0WMlYvsysE2cx+BMYcK+O9/e6eNr3TQ490ZZ83hXbYnjRP4TmP2kOFwlOtlZrS8MARp
 t87E2XhAvggScryFcuPHoEiNcximj8OrDRMBHRQaKi6vuAKf/2fSQ+NpQd/3xKJyOuY8Yi+YWTX
 TnHiN+Sbo4+LaUH1S5l+iGPeEMVwIDw9AQG3eOmpN7AvXPE2DTCcBLeqj8n/aNA3VB3IxE2Nkv/
 3BCNnI4ob5jOSUoK6jTHVnlEjI7p1TLwqlFLTpjUrRm83wzTr3tPbzMZ8NHXz/t50UK1cTRCODG
 Fkr
X-Received: by 2002:a05:6809:2408:10b0:58c:f9b1:98dd with SMTP id
 5614622812f47-58cf9b19beemr10338743b6e.7.1798648495714; Wed, 30 Dec 2026
 08:34:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225-test-riscv-fs-tb-flags-v1-1-716a59b0267a@gmail.com>
 <b0c64c1a-fcbf-45a2-8059-649fd583dab6@oss.qualcomm.com>
In-Reply-To: <b0c64c1a-fcbf-45a2-8059-649fd583dab6@oss.qualcomm.com>
From: Max Chou <max.chou@sifive.com>
Date: Thu, 31 Dec 2026 00:34:45 +0800
X-Gm-Features: Aa3M54pmm7wmTscYE2sVhEj9T9I6CidEnYc1of6UGsLaAZU8f8OnBMA2LNAHpAU
Message-ID: <CANiaA1u7_jgdTFYc84UrFnYO=nWSdnumgY94d=PD86uzGXBJCg@mail.gmail.com>
Subject: Re: [PATCH RFC] target/riscv: fix mstatus.FS dirty tracking across
 chained TBs
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
Cc: WX Chen <wxchen0913@gmail.com>, qemu-devel@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, 
 Weiwei Li <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Chao Liu <chao.liu@processmission.com>, qemu-riscv@nongnu.org
Content-Type: multipart/alternative; boundary="000000000000a9c8a40663dc7c2f"
Received-SPF: pass client-ip=2607:f8b0:4864:20::32b;
 envelope-from=max.chou@sifive.com; helo=mail-ot1-x32b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000a9c8a40663dc7c2f
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026 at 04:00 Daniel Henrique Barboza <
daniel.barboza@oss.qualcomm.com> wrote:

>
> Please add a:
>
> Fixes: 055b0d88ee ("target/riscv: Set mstatus.FS dirty when scalar FP
> raises exceptions")
>
>
> The patch LGTM:
>
>
> Reviewed-by: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>
>
>
> But it would be nice to hear if Max has comments/reservations about it.
> Max,
> feel free to chime in.
>
>
> Thanks,
> Daniel
>


Hi Daniel,

Thanks for the ping. I'm planning to review this patch soon and will share
my feedback with you and the list.

Regards,
rnax

--000000000000a9c8a40663dc7c2f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div>On Wed, Dec 30, 2026 at 04:00 Daniel Henrique Barboza &lt;<a href=3D"m=
ailto:daniel.barboza@oss.qualcomm.com">daniel.barboza@oss.qualcomm.com</a>&=
gt; wrote:</div><div><div class=3D"gmail_quote gmail_quote_container"><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:=
1px solid rgb(204,204,204);padding-left:1ex" dir=3D"auto">
<br>
Please add a:<br>
<br>
Fixes: 055b0d88ee (&quot;target/riscv: Set mstatus.FS dirty when scalar FP =
raises exceptions&quot;)<br>
<br>
<br>
The patch LGTM:<br>
<br>
<br>
Reviewed-by: Daniel Henrique Barboza &lt;<a href=3D"mailto:daniel.barboza@o=
ss.qualcomm.com" target=3D"_blank">daniel.barboza@oss.qualcomm.com</a>&gt;<=
br>
<br>
<br>
But it would be nice to hear if Max has comments/reservations about it.=C2=
=A0 Max,<br>
feel free to chime in.<br>
<br>
<br>
Thanks,<br>
Daniel<br>
</blockquote><div dir=3D"auto"><br></div><div dir=3D"auto"><br></div><div d=
ir=3D"auto"><div style=3D"font-size:inherit" dir=3D"auto">Hi Daniel,<br sty=
le=3D"font-size:inherit"><br style=3D"font-size:inherit">Thanks for the pin=
g. I&#39;m planning to review this patch soon and will share my feedback wi=
th you and the list.<br style=3D"font-size:inherit"><br style=3D"font-size:=
inherit">Regards,<br style=3D"font-size:inherit">rnax</div></div></div></di=
v>

--000000000000a9c8a40663dc7c2f--

