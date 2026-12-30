Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDBD606A688
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbCZs3sl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiqqj-0001eB-Gr; Wed, 30 Dec 2026 05:24:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nagendranjairam52@gmail.com>)
 id 1xiqqe-0001db-LM
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:24:01 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nagendranjairam52@gmail.com>)
 id 1xiqqb-00069I-Pi
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 05:24:00 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3bba3b1ef79so3715816a91.2
 for <qemu-devel@nongnu.org>; Wed, 30 Dec 2026 02:23:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798626234; x=1799231034; darn=nongnu.org;
 h=mime-version:content-type:msip_labels:content-language
 :accept-language:in-reply-to:references:message-id:date:thread-index
 :thread-topic:subject:cc:to:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=miqwH/E9gPQstVme6VDDzQtcogOPDTb127jCejNz4Kw=;
 b=hbCZs3slQaCcRzLkhIcuqjCc0wo54klVNC8Zx6BeuWznvhXYFAODqbyLu9fKrzYe1J
 DT/Tw+/klryAedcRTDft1/lvXexz+FbKvaA9z+0HUFiA/cWuMxSrNhy7UlEBWDoz7OQ8
 pBnjFDd9YZzGhezmM27TjRKAI0n8+rUcrFieCNnl3aBWsMRPxy6jflsMt7SEjhnE5r7e
 zAgu6KTM0K+MA5XvNwc4pEJ2wHvXpg+xc/gcwNV/FV7IzVOFiblnFfNMK3xYRPTo+9Oe
 V3LW56dBX5VOixa2ETRkbYujvVQkmtrHSLa/xbomMaaCj3nyieRh8X4qIhMmQhDOywdJ
 ALrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798626234; x=1799231034;
 h=mime-version:content-type:msip_labels:content-language
 :accept-language:in-reply-to:references:message-id:date:thread-index
 :thread-topic:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=miqwH/E9gPQstVme6VDDzQtcogOPDTb127jCejNz4Kw=;
 b=EyDEM/N3IhsUhkXuKfLg57Sfm77KHZzwTRMrgiz6TsNCvvP4VIubUbJ0nrm5OF4Vo+
 mGfvcKhPui/iiYl0r1AcC/fG08Vxdm0g4S5JNnPdU8iiWjIrQgzzazN2X2sVJLbSmNOW
 HLxMjW5PsOOp2vli/vVeo6Z4tx4BNIo7SlH6uylgcWzLztCYpmPfBdZwcsI09mncEi7H
 t2X4G6cv6U48rL0kU05QvKuGscK0HjxKrpBiflGzYgs8VBxKNlZp2U2+vpGooslljoXy
 Vh5hmJ7FWKQPKFiGU6Tw+AKIDfUK2APCxvWwmgVzViupqzj1F7aRXDy/bHWJZmiYgn+s
 UeqA==
X-Gm-Message-State: AB4q+uFJ07gjYpapV69v59c9eh++68rh4B05h4w8dvxEXBiuXALZ+zJX
 9veTtZvKqQcAZ1ZvFpZBiFX4nZo7DZTi7aVLdKFpOrpW6yX6dBuZrs6h
X-Gm-Gg: AZFdTZcpkNae04qYlxuLX320XvJ8nZ8muRRNKjljFoEtUyV1UJBPTKQbp2NbfBYoTp3
 MbDzkOOtE2cFr9ZecAeNWnB/ZyzRWiMOypiGb3rg9HJHpBn2oRF7F6yWpAjqkOUBc5+1KUbzjbo
 cCF+WM3yeQgmsk+IVMjmJ5LgPMyDERplcPkAgUvXd/lWM4lVYmNtMotvOCWfm0zXaOMw8mcBYUb
 PdMmmtN+vfFTfjxru0uJyqHfXrtHfm/475gnCCGX2HcvWis62ikZZQlkIYdJBnvzsG7a3aeeVmj
 pTKR6Jskden1ammWrvcH09uBBNXiglHVoxoeD0aeKJB8c3+CxvYTVLjscgFc72f9I3N9Guz61Yc
 IWax8QOV3/pe5xoc4G1W8p4ZzjPrdpKbbQDmL5bAG833bPJMgfeKwFku3D/yYmRXwcd8r80LtU3
 AMKi4nSbRDuePXh5qlppaHU5if5ZYSfSeIExJMK0pG6pmdkklauIcU7QToLB7XKmIfQNM/7lXQX
 sIEEAPQGxobnIkXFOIDIq3N+8T40UW9C4pRSMIZxSKKLBBujomVLv27U7nSz0PQEErcGJv/OWgG
 QQemb0X4mdnvSk61t9RPnYwtBiCtqogvKPlM4EOTg53XNF8j0Eth06DIGY0Cnqn1lT3gWneTW/6
 zPhgp76Z0ZhWgVni0V/MtE7OvLHeV+BaQMFGvoB1gJQqVRFUpAQo=
X-Received: by 2002:a17:90b:4a12:b0:3bb:9904:9a55 with SMTP id
 98e67ed59e1d1-3bbbb8db930mr19415969a91.61.1798626234194; 
 Wed, 30 Dec 2026 02:23:54 -0800 (PST)
Received: from KL1PR02MB4579.apcprd02.prod.outlook.com ([2603:1046:c03:37::5])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb971ad0c3sm23173181a91.1.2026.12.30.02.23.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 02:23:53 -0800 (PST)
From: Nagendran Jairam <nagendranjairam52@gmail.com>
To: =?iso-8859-1?Q?Alex_Benn=E9e?= <alex.bennee@linaro.org>
CC: "qemu-devel@nongnu.org" <qemu-devel@nongnu.org>,
 =?iso-8859-1?Q?Daniel_P=2E_Berrang=E9?= <berrange@redhat.com>,
 "philmd@linaro.org" <philmd@linaro.org>, "daan.j.demeyer@gmail.com"
 <daan.j.demeyer@gmail.com>, "peter.maydell@linaro.org"
 <peter.maydell@linaro.org>, Alistair <alistair@alistair23.me>
Subject: Re: [PATCH v3] hw/core/loader.c: Add Extended Tektronix HEX file
 support
Thread-Topic: [PATCH v3] hw/core/loader.c: Add Extended Tektronix HEX file
 support
Thread-Index: ATJqZzQ0tfjkQmGGSiA+vRF9inUfE2ZmYjdyQWZNVnZBZk1WdmZmd3l6y6Sr1wCAOkl9Yw==
X-MS-Exchange-MessageSentRepresentingType: 1
Date: Wed, 30 Dec 2026 10:23:50 +0000
Message-ID: <KL1PR02MB457975C742639BAA639522ABA220A@KL1PR02MB4579.apcprd02.prod.outlook.com>
References: <20261112184949.1042-1-nagendranjairam52@gmail.com>
 <87ik1r673b.fsf@draig.linaro.org>
 <CAEAkEp7jbv=uZS61Yd6V-zfNr6cp-MjgHBStC08ft3qROfE2bA@mail.gmail.com>
 <87cxrz5ylw.fsf@draig.linaro.org>
 <CAEAkEp51T7DH1LEsvvnsf6rKYXQx7b-hC-HmDt9BRxezXJLekw@mail.gmail.com>
In-Reply-To: <CAEAkEp51T7DH1LEsvvnsf6rKYXQx7b-hC-HmDt9BRxezXJLekw@mail.gmail.com>
Accept-Language: en-GB, en-IN, en-US
Content-Language: en-GB
X-MS-Has-Attach: 
X-MS-Exchange-Organization-SCL: -1
X-MS-TNEF-Correlator: 
X-MS-Exchange-Organization-RecordReviewCfmType: 0
msip_labels: 
Content-Type: multipart/alternative;
 boundary="_000_KL1PR02MB457975C742639BAA639522ABA220AKL1PR02MB4579apcp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=nagendranjairam52@gmail.com; helo=mail-pj1-x1029.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_KL1PR02MB457975C742639BAA639522ABA220AKL1PR02MB4579apcp_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable




________________________________
From: Nagendran Jairam <nagendranjairam52@gmail.com>
Sent: Monday, November 23, 2026 13:46
To: Alex Benn=E9e <alex.bennee@linaro.org>
Cc: qemu-devel@nongnu.org <qemu-devel@nongnu.org>; Daniel P. Berrang=E9 <be=
rrange@redhat.com>; philmd@linaro.org <philmd@linaro.org>; daan.j.demeyer@g=
mail.com <daan.j.demeyer@gmail.com>; peter.maydell@linaro.org <peter.maydel=
l@linaro.org>; Alistair <alistair@alistair23.me>
Subject: Re: [PATCH v3] hw/core/loader.c: Add Extended Tektronix HEX file s=
upport



On Fri, Nov 20, 2026, 20:39 Alex Benn=E9e <alex.bennee@linaro.org<mailto:al=
ex.bennee@linaro.org>> wrote:
Nagendran Jairam <nagendranjairam52@gmail.com<mailto:nagendranjairam52@gmai=
l.com>> writes:

> On Fri, Nov 20, 2026, 17:35 Alex Benn=E9e <alex.bennee@linaro.org<mailto:=
alex.bennee@linaro.org>> wrote:
>
>  Nagendran K <nagendranjairam52@gmail.com<mailto:nagendranjairam52@gmail.=
com>> writes:
>
>  > Add support for loading Extended Tektronix HEX files through the
>  > generic loader.
>  >
>  > The loader parses Extended Tektronix records, validates their
>  > checksums, and loads the data at the addresses specified in the file.
>  >
>  > This allows Extended Tektronix files to be loaded directly without
>  > manual conversion to another supported format.
>  >
>  > Tested by loading an Extended Tektronix file containing a simple UART
>  > application on the RealView EB machine. The application executed
>  > successfully and produced the expected UART output.
>  >
>  > Signed-off-by: Nagendran K <nagendranjairam52@gmail.com<mailto:nagendr=
anjairam52@gmail.com>>
>
>  Ok before you send another version you should consider:
>
>    - split whitespace and comment updates into their own patches
>    - include a test case for the loader to show its use
>    - verify the whole series applies and builds cleanly on upstream's mas=
ter branch
>
>  And the cover letter for the series should also include what changes
>  you've made between each iteration. You can also include a summary of
>  updates under the --- in the commit messages.
>
>  --
>  Alex Benn=E9e
>  Virtualisation Tech Lead @ Linaro
>
>    Ok sure, but where do I upload cover letter and testcase means the bar=
emetal build through which I tested or just overall summary
> of how did I test?

The cover letter is part of a multi-patch series, there is tooling you
can use to help prepare a series:

  https://www.qemu.org/docs/master/devel/submitting-a-patch.html#submitting=
-your-patches

For the testcase you can either publish a binary asset somewhere and
write a functional test:

  https://www.qemu.org/docs/master/devel/testing/functional.html

Or work out how to build one of the tcg tests and package it up as a hex
file and add a run to test it.

>      Nagendran
--
Alex Benn=E9e
Virtualisation Tech Lead @ Linaro

>I'm currently unable to run the Python functional test infrastructure due =
to Linux/WSL environment limitations on my machine.
Would it be acceptable if I provide the tested .tek firmware as a test asse=
t for validation along with the qemmu command line I used which will be use=
ful for integration into the functional test?
Thanks for your consideration

       Sure Alex , I will check all these and let you know

--_000_KL1PR02MB457975C742639BAA639522ABA220AKL1PR02MB4579apcp_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div class=3D"elementToProof" style=3D"font-family: Aptos, Aptos_EmbeddedFo=
nt, Aptos_MSFontService, Calibri, Helvetica, sans-serif; font-size: 12pt; c=
olor: rgb(0, 0, 0);">
<br>
</div>
<div><br>
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<hr style=3D"display: inline-block; width: 98%;">
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<b>From:</b> Nagendran Jairam &lt;nagendranjairam52@gmail.com&gt;<br>
<b>Sent:</b> Monday, November 23, 2026 13:46<br>
<b>To:</b> Alex Benn=E9e &lt;alex.bennee@linaro.org&gt;<br>
<b>Cc:</b> qemu-devel@nongnu.org &lt;qemu-devel@nongnu.org&gt;; Daniel P. B=
errang=E9 &lt;berrange@redhat.com&gt;; philmd@linaro.org &lt;philmd@linaro.=
org&gt;; daan.j.demeyer@gmail.com &lt;daan.j.demeyer@gmail.com&gt;; peter.m=
aydell@linaro.org &lt;peter.maydell@linaro.org&gt;; Alistair &lt;alistair@a=
listair23.me&gt;<br>
<b>Subject:</b> Re: [PATCH v3] hw/core/loader.c: Add Extended Tektronix HEX=
 file support
</div>
<div style=3D"font-family: Calibri, Arial, Helvetica, sans-serif; font-size=
: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"direction: ltr;"><br>
<br>
</div>
<div style=3D"direction: ltr;">On Fri, Nov 20, 2026, 20:39 Alex Benn=E9e &l=
t;<a href=3D"mailto:alex.bennee@linaro.org" id=3D"OWAb63ca385-670a-2ced-03f=
8-0de4baaf240e" class=3D"OWAAutoLink">alex.bennee@linaro.org</a>&gt; wrote:=
</div>
<blockquote style=3D"margin: 0px 0px 0px 0.8ex; padding-left: 1ex; border-l=
eft: 1px solid rgb(204, 204, 204);">
<div style=3D"direction: ltr;">Nagendran Jairam &lt;<a href=3D"mailto:nagen=
dranjairam52@gmail.com" id=3D"OWAe8a4b7cb-6ca7-039b-cfe4-094dc2af13e5" clas=
s=3D"OWAAutoLink">nagendranjairam52@gmail.com</a>&gt; writes:<br>
<br>
&gt; On Fri, Nov 20, 2026, 17:35 Alex Benn=E9e &lt;<a href=3D"mailto:alex.b=
ennee@linaro.org" id=3D"OWAac496b8a-efdf-d5fa-90f1-b00414438dda" class=3D"O=
WAAutoLink">alex.bennee@linaro.org</a>&gt; wrote:<br>
&gt;<br>
&gt;&nbsp; Nagendran K &lt;<a href=3D"mailto:nagendranjairam52@gmail.com" i=
d=3D"OWA3836e0fe-dff7-82d1-eb4d-65d9ee81f887" class=3D"OWAAutoLink">nagendr=
anjairam52@gmail.com</a>&gt; writes:<br>
&gt;<br>
&gt;&nbsp; &gt; Add support for loading Extended Tektronix HEX files throug=
h the<br>
&gt;&nbsp; &gt; generic loader.<br>
&gt;&nbsp; &gt;<br>
&gt;&nbsp; &gt; The loader parses Extended Tektronix records, validates the=
ir<br>
&gt;&nbsp; &gt; checksums, and loads the data at the addresses specified in=
 the file.<br>
&gt;&nbsp; &gt;<br>
&gt;&nbsp; &gt; This allows Extended Tektronix files to be loaded directly =
without<br>
&gt;&nbsp; &gt; manual conversion to another supported format.<br>
&gt;&nbsp; &gt;<br>
&gt;&nbsp; &gt; Tested by loading an Extended Tektronix file containing a s=
imple UART<br>
&gt;&nbsp; &gt; application on the RealView EB machine. The application exe=
cuted<br>
&gt;&nbsp; &gt; successfully and produced the expected UART output.<br>
&gt;&nbsp; &gt;<br>
&gt;&nbsp; &gt; Signed-off-by: Nagendran K &lt;<a href=3D"mailto:nagendranj=
airam52@gmail.com" id=3D"OWAea28fd37-db1d-f989-7c9e-d301661754b3" class=3D"=
OWAAutoLink">nagendranjairam52@gmail.com</a>&gt;<br>
&gt;<br>
&gt;&nbsp; Ok before you send another version you should consider:<br>
&gt;<br>
&gt;&nbsp; &nbsp; - split whitespace and comment updates into their own pat=
ches<br>
&gt;&nbsp; &nbsp; - include a test case for the loader to show its use<br>
&gt;&nbsp; &nbsp; - verify the whole series applies and builds cleanly on u=
pstream's master branch<br>
&gt;<br>
&gt;&nbsp; And the cover letter for the series should also include what cha=
nges<br>
&gt;&nbsp; you've made between each iteration. You can also include a summa=
ry of<br>
&gt;&nbsp; updates under the --- in the commit messages.<br>
&gt;<br>
&gt;&nbsp; --<br>
&gt;&nbsp; Alex Benn=E9e<br>
&gt;&nbsp; Virtualisation Tech Lead @ Linaro<br>
&gt;<br>
&gt;&nbsp; &nbsp; Ok sure, but where do I upload cover letter and testcase =
means the baremetal build through which I tested or just overall summary<br=
>
&gt; of how did I test?<br>
<br>
The cover letter is part of a multi-patch series, there is tooling you<br>
can use to help prepare a series:<br>
<br>
&nbsp; <a href=3D"https://www.qemu.org/docs/master/devel/submitting-a-patch=
.html#submitting-your-patches" id=3D"OWA630a3416-7e41-8273-f56e-4a8688f10fd=
2" class=3D"OWAAutoLink" data-auth=3D"NotApplicable">
https://www.qemu.org/docs/master/devel/submitting-a-patch.html#submitting-y=
our-patches</a><br>
<br>
For the testcase you can either publish a binary asset somewhere and<br>
write a functional test:<br>
<br>
&nbsp; <a href=3D"https://www.qemu.org/docs/master/devel/testing/functional=
.html" id=3D"OWAe5b79435-8be6-61c1-750f-cd6bfe90577e" class=3D"OWAAutoLink"=
 data-auth=3D"NotApplicable">
https://www.qemu.org/docs/master/devel/testing/functional.html</a><br>
<br>
Or work out how to build one of the tcg tests and package it up as a hex<br=
>
file and add a run to test it.<br>
<br>
&gt;&nbsp; &nbsp; &nbsp; Nagendran</div>
</blockquote>
<blockquote style=3D"margin: 0px 0px 0px 0.8ex; padding-left: 1ex; border-l=
eft: 1px solid rgb(204, 204, 204);">
<div style=3D"direction: ltr;">--<br>
Alex Benn=E9e<br>
Virtualisation Tech Lead @ Linaro</div>
<div class=3D"elementToProof" style=3D"direction: ltr; font-family: Aptos, =
Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helvetica, sans-serif; fo=
nt-size: 12pt; color: rgb(0, 0, 0);">
&nbsp;</div>
<div class=3D"elementToProof" style=3D"direction: ltr; margin-top: 1em; mar=
gin-bottom: 1em; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontServic=
e, Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
&gt;I'm currently unable to run the Python functional test infrastructure d=
ue to Linux/WSL environment limitations on my machine.</div>
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Would it be acceptable if I provide the tested <code>.tek</code> firmware a=
s a test asset for validation along with the qemmu command line I used whic=
h will be useful for integration into the functional test?</div>
<div class=3D"elementToProof" style=3D"margin-top: 1em; margin-bottom: 1em;=
 font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calibri, Helv=
etica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
Thanks for your consideration</div>
</blockquote>
<div style=3D"direction: ltr;">&nbsp; &nbsp;</div>
<div style=3D"direction: ltr;">&nbsp; &nbsp; &nbsp; &nbsp;Sure Alex , I wil=
l check all these and let you know</div>
</body>
</html>

--_000_KL1PR02MB457975C742639BAA639522ABA220AKL1PR02MB4579apcp_--

