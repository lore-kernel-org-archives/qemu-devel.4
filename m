Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79618606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frNoZxid
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfyUq-0007LD-JU; Tue, 22 Dec 2026 06:57:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfyUo-0007Kn-EN
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:57:34 -0500
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xfyUm-0003zp-Or
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 06:57:34 -0500
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-c599d98db65so97485966b.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 03:57:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797940651; cv=none;
 d=google.com; s=arc-20260327;
 b=Y7rPOL0fR0vyuDJbKqTqEhk149L5UdECP6+1q1mgxS9YDV67f3/U1XEsAuiMSiM+n5
 0OKLofF67Q8bwv8mlAkQfloPtj4yUeWok4yRD7nveUvTr0+pwGsd2nKM5uqS9adtxesJ
 KSl7VnJafccm6COSrZCA2YLmCI9oRmbcdqqxHzOI3iQrcvc9EaOHFfvtwWMpsTGDN3Ii
 R648ZgGuZYIVOm/HLWEQDtBW6NNmptcHR5mS1tBgSxsG0UjSn2kVQoBQssqhHWcjoEis
 lesIMDZWmslY77OZF7GTIkxSzLnW0RRUfwAXDdyYOcbdqho5T2FYj/8BYxxCnS2sUbr3
 xMIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=DpwQXaGemf7oclWcokrGLlH8CGLf30YONdZOHIvyCe4=;
 fh=2X2POFGw41bYky6COotgThWlfwu4ICOq/Xv+iC8HZdA=;
 b=mPHFrhWxKy+foCLGySc5cG5IlH7p/sG5AtjFyKOZt+BUJ6d6ye64l70qqqBsyO+3/U
 Ql4Ja5sxq3KBopK8zMg2uQ9vupVf4GkjgyrIMmjCaZNHquSjSucZt4vKERQjqVW81DQb
 xftd//nQVy7Xz5QD3fvO4eKVh41UVObbUMIEEBfBSSyeJUzsI1iK4ZXnuvUjfCZVYYdk
 yON88bILKVkwrd3UPwKjSVWpQQ/Pc++0SWma1Z7z/aUgm7tDXK2Io6hp83nxx6WUcv4P
 l1DSJkmD6qTFO1iU59n8iv2I6eyRicSWDnz/wBXHgZq3/I98ILke2hOHwUsMyOUwYYiX
 2Ncg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797940651; x=1798545451; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=DpwQXaGemf7oclWcokrGLlH8CGLf30YONdZOHIvyCe4=;
 b=frNoZxidtr+9DN8PPQgXXeCV4dswo5ZAX9sPuTR4xFXd84mYs0+g5hvUn/YNG+ko6F
 U01hLGXu/e4nP5Dhy/5ABgtZAlntYJg5OfRz9VQxlDtzYQ+CHZUTgFcB2VT9++hdmWdA
 yWJU149fS9GOkB3q5DcStc2i+oMjB10v8a2pVkPH4C+75WtMt11R+MMKSsSinJ6AE2Q/
 rNMsnhNwevFZQL1BTuuriRC8EmEK37TdipnfnUbaV3l+q7A0uNjui0yC6OLhnKL6mvJJ
 OjM0fSkfHeleIzA19mEHw+5wPLdnsnJAsKIc42plLiBVEooeWTCsJDWMY4fIfcRZ4IBa
 KghQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797940651; x=1798545451;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DpwQXaGemf7oclWcokrGLlH8CGLf30YONdZOHIvyCe4=;
 b=feWeZ4XmRj5feELl3BxQUO6TmKw0Qb7yV2p7WLYIgH0VCD1moH3lJijn07kdFlqPQk
 RcD3ZjU54RTQqLUOvG+B70y8CNgI9y32zaSzCZK7KUE51dbEZMckKeEVOlLIB1yi9rhe
 mC3Xmeod0iRCwcVcbM7CUrK9cXAu5soknWoUn3wKwy6lg/wCOewrKABO5CQoTDT2Q17W
 Vf10wRLT59UNpkMkclZ2Ufp+u+nBsmONHSCKOlTf28cBSMJo2RCIHRNJRlHXIWIbLnm2
 IiBrCwBYihWiDXF267/sfYPIZhObL4989Hynlr4k6hnDvSzN7VlM2KgTje4w+4CdynUp
 H9+A==
X-Forwarded-Encrypted: i=1;
 AL+hErHHMQZ0el6FoRqSXS5AAwAjm81NxMPI9oqeJz9UfLZ63/Lyn+oqA/r0KKuaO9D7SakCxNNVy2BaqRSa@nongnu.org
X-Gm-Message-State: AB4q+uFSp8UsLnJEjQY0iJ4Ri8/GCuZEluqthhBTs6BVkcC6qJF42g1k
 YK2qUELovrAWxefu2Buxq14Ifp1pH3Z+dCCdgZks4iC9qktGTgjzcH+I6d3zCg26wfCQ73NaYNW
 iKrRnZAAN5ZFGj9TQhoRfpeZDLOHrCisixIRrumxacg==
X-Gm-Gg: AZFdTZdKtXD3LL+iMQQi+b1RPCP4Lja7smOGVgHNkHZShyAgqCcQK6JSzgU55cw+YB/
 2SCZ+Cqa1DkA91HRo2vX15G5rgf8YzYppbltNuSbA7hmRBVU9VUgDkiFkh76u0aae5CfAri/kTI
 +V0V111wSRP11J+d9K1lAMddJSTqmRS24tFOEK/d7ORmniPjPy/49r9GxP5I3ToE/r7Jd8U4Bhm
 8xn021gq7CC3zdrLZE/RJM0b7aVIq8ktmrAr7jkXCAwEg6vnQf9yKdGxr+NrMhQC686B6/iZU3E
 YkflapWiknjrvcg4JzfcwGw1LVVGazyPi8ycSDO2EI9onOE+AJmaxCoVPIgn+PdsC/p0XhHFgu3
 gtcllO99OkjjR5zpFmtxobn7F+t+c2nLeVXPrrfKlbbY2jl/YWIl8r+5XeZW8y7CRNiB3cGJJcj
 YC2dOPruEGnYwB+hB6ZjkBCsbt05NhOKs=
X-Received: by 2002:a17:907:7b82:b0:c55:a0c8:f8fb with SMTP id
 a640c23a62f3a-c59ea5fdd48mr118974166b.7.1797940650565; Tue, 22 Dec 2026
 03:57:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <netklzcgngffjfgcq5m2z6fwwj66zy7h2xl55ucw53pomgrgvb@bsljtwcxgq6n>
 <20261218073423.2462044-1-radu.pascale@nxp.com>
In-Reply-To: <20261218073423.2462044-1-radu.pascale@nxp.com>
From: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 22 Dec 2026 05:57:17 -0600
X-Gm-Features: Aa3M54r9TpS8SwYxs7kx8cHUpGBmGwdryxMjRZpyMKPtQTpQV7sYnlVkDP2wcNk
Message-ID: <CAHDi9tqD+dBoTEoqdL+M58vk6hLTiTxX9B1g0Pj6NBS14MP7Vw@mail.gmail.com>
Subject: Re: [PATCH v2 0/7] Add i.MX95 machine and EVK
To: Radu Pascale <radu.pascale@nxp.com>
Cc: asrinivasan@oss.tenstorrent.com, qemu-devel@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x62e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Radu, Simona,

I tested this series on an x86_64 host with ASan, UBSan, and LSan
enabled, running device-introspect-test, test-hmp  (with the
qapi-string-output leak fix applied), and 20,000 randomized/boundary
MMIO read/write operations across the newly added devices (Analog, CCM,
SRC, MU, LPUART, and LPWDOG).

Patch 3/7 ("hw/misc: Add i.MX95 SRC implementation"):
DEFINE_PROP_ARRAY and DEFINE_PROP_LINK_ARRAY in
hw/misc/imx95_src.c still pass the trailing element type argument
(uint64_t and DeviceState *), which fails to build on current
master now that those macros deduce the element type automatically.

Patches 1/7 and 3/7 (hw/misc/imx95_analog.c and hw/misc/imx95_src.c):
Clang emits -Wc23-extensions warnings due to variable declarations
immediately following case labels (dfs_en in imx95_analog_pll_write()
and pdn in imx95_src_pd_write()) under -std=3Dgnu11.

With the DEFINE_PROP_* arguments adjusted locally, the series builds
cleanly and passes device-introspect-test, test-hmp, and MMIO fuzzing
under ASan/UBSan/LSan without errors or leaks.

Best regards,

Alejandro Lucero

El vie, 18 dic 2026 a la(s) 1:34=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> Hello,
>
> On Thu, 17 Dec 2026 14:57:18 -0600, Anirudh Srinivasan wrote:
> > I am in the process of adding a RISC-V machine [1]. I created a github
> > repo that pins each of the fw dependencies as submoudles, builds fw
> > images in CI and publishes them as tagged releases on github [2].
> >
> > Maybe you could do something like this.
>
> It does seem simpler than using Buildroot, I'll look into this.
> Thanks for the suggestion !
>

