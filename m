Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330DC606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 07:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsWJp4RU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xftvF-0006PI-HC; Tue, 22 Dec 2026 02:04:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frgnd5433@gmail.com>)
 id 1xftvC-0006P1-Oe
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:04:31 -0500
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <frgnd5433@gmail.com>)
 id 1xftvB-0007I4-85
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 02:04:30 -0500
Received: by mail-ot1-x333.google.com with SMTP id
 46e09a7af769-866146dc791so633983a34.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 23:04:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797923066; cv=none;
 d=google.com; s=arc-20260327;
 b=FRB6SNPOKXukkN3X4hUYgtqEPGvyBYb3DroC8gz1BS6/XJS/R9lHTebpn5aseT9DRI
 kezFYC2pZpUVbwoFmtopdkPtW0QWNwbET+P8qCXZZsIgLqwAOmWrxbySOPOuEyLub5RX
 WfH75rrNcOBKCrj3ogu2aZArVEDc0HgSMAsa+VbKstjQ79fE/uPtitopaIE+bOpJfJ34
 mPYtC5zaEL3rX3qAFFlIitjm8El3d4Xn9VaWUbZUNlNMCh1nVBfFolScGTdhQovE/wCS
 1kxDo16nWONh2Zv1tjjAu2GswQvw00r+SIkTUidhwyieGNC/mWESRkX15vzHi3U7uLuu
 9Pjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=3hskxum9nf8EEzwKMiQ9VpMME0So3JS6F5ICtbi5CfY=;
 fh=Aa2bKAtzcyV7SDcOJJhT0FuFKRkCKhBa2kI141gmFBw=;
 b=h2QD3YG0q1kA090xrBvAAoS8QEiozHClo79rlONJONdW69jivwWfakVQWXBuzDfSm+
 u1NG53sC/7Nrj9Qg9o6JmXLuiHNpwC3Qpqxn6gwqIh0+umAelfi7UyceKB+ek/hrCPKL
 60PdYhac9C/T8/qUp1TsKA5FkVPuGbThF9Umi0qv2iWhPV4QoEOB5fgCElhMn3c5XnJL
 7BxrK1/RAVSfQP6Qs2T2ostO4i2bqC6AgyT2OiRzAglSPgmktMSZ//vwAI0wCBFbVe39
 aAATpp0GbEULAjSu48kvtRpyfkdMHcZJ6htW6NJnT1IO8MtEouOGHngQAOW89RHQu2AE
 tlrQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797923066; x=1798527866; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3hskxum9nf8EEzwKMiQ9VpMME0So3JS6F5ICtbi5CfY=;
 b=EsWJp4RUDT57SkyerWB40uSeL2m49NPwwdk1YypA6WntPsbulWfKe8vQWD/vImCu81
 rY/gtLLYm4qn01WL7LSMnRBfnPEGsajkUHrBOpWZgfL2ho2pWV5hDNNDMJNiTutb0WkS
 bRWMrJgArpv+9wFCngu+3dT9GzHwloABzxiDGBPDzr1q9Tr9CNfjs0ga+HhcEoV0F9DV
 vfrwguMReLeP6KvbGG0SZIEIz9b12UkVVwX2Cjl20bVRKwnt4OsiarbRAKS+IF71ZZ9Z
 BeQn8S/rBMCjbH5+/XVf/DpC7aZfA+QadFxNJwsvZvktzNSdGQ0z/B2S03JuB3YSy0F2
 CRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797923066; x=1798527866;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3hskxum9nf8EEzwKMiQ9VpMME0So3JS6F5ICtbi5CfY=;
 b=MgeE8YNnFd5B7M7Cu1knq61aNjWZoGAqMA4Kdk2EQO9OYtQDImjEwY3qk3EjosB+3z
 nrjKKBPvPuSul6OBnPZ36z2Y6U1ev+nUAeFVqEg7s2KflgzyqdgqPyCBYeQelJaYMJqQ
 ZMG6rPfZ0HoChGqMu3G4p5C3Ra9TM+VrCwv+40kJq8vUr6Onkft06s61m5hhNwKKrYct
 V8QLVq8SKNrJLH5nCVnt5znb1FretkosafV2JMKYOOtaJmm5b2os990ZojUvxG993y1n
 jeumQ84+SKr21QiEiAec+q04vUSP11YKW7VRnOyM2fyOSjnMIdTrxqXEz1zG/E4G6AXE
 1zzQ==
X-Gm-Message-State: AB4q+uEb+wSGzJDa93EFJVExWDX9+k8JfqJ8wB5YEGZfB9B1Py+UJKVy
 7QCu7rX2v93qfwmEmOxJxbicnT47N3pnZ/+xLO9b2OKfeJKfNriH/vusODHqwvHGsb6R/srfN0j
 rN2tTztDsop0uZEUZbaKuGtnOYsUTm3EJcGDd
X-Gm-Gg: AZFdTZdePjjXRbGu+uDzQ7P+sYOM9Nx6xxOcNn4FWQpmf3yswz1V4bYEAdHif25ITpv
 SAyhud7sNRJ8wkk6d5/xtwRw6rwb5fbRj8Przc9Yt41DVPvUyeZ0RECk6TP389f4ILQSYIh1LVC
 +5B5ndnddcKRIR8d9DP4ExYnIGxynJM4KMWYHi7EJqhXintFYlgC6GsNRJDeO3o11BV9kTpecx+
 YGz9suegalxpaoPLre9sVtFNA1s0SJG+4hN7VDgn/P0UtbNgd87QavFCzODt8MJrO5iQDE2ovTA
 oaSDu3OmgEJ1fZRNfkL1WRN8XZEYzpLT2+AYozTfsF2EeZWlKsTAWsTmRDztQGPLQsUz8en38gV
 U/a/7Ntb4vuyYFJ6apkxfEy7DAy4kIxPQ3plQZtghz/1pUVvy2MUQ72WeKCAp8RpIiF84LY1M/G
 3iNeQL5O59JO5fUuikWaNwQQvFsZ2tDJ2IViJaOLMh5zryqwRDER431CkVhR6/RyVrkX/e6moCf
 emMdoY7a0cBD2d39jE=
X-Received: by 2002:a05:6808:1903:b0:57f:dd4a:329a with SMTP id
 5614622812f47-5892d1904c9mr1791547b6e.24.1797923066024; Mon, 21 Dec 2026
 23:04:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208145343.2677828-1-frgnd5433@gmail.com>
In-Reply-To: <20261208145343.2677828-1-frgnd5433@gmail.com>
From: =?UTF-8?B?5YqJ5a625oiQ?= <frgnd5433@gmail.com>
Date: Tue, 22 Dec 2026 15:04:19 +0800
X-Gm-Features: Aa3M54q9uDwLaP8EnO_u2z4_8cRDC2enV24haN7FRZuhuWCWLsF7Y5oG_f96TYs
Message-ID: <CAE+thJmCC6NBHb8FKEcXKacLRjgEokia246K_hMgXy4Wj5Qefw@mail.gmail.com>
Subject: Re: [PATCH] hw/i2c/pmbus: fix the STATUS_WORD bit set by
 pmbus_cml_error()
To: qemu-devel@nongnu.org
Cc: Titus Rwantare <titusr@google.com>, Fabiano Rosas <farosas@suse.de>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::333;
 envelope-from=frgnd5433@gmail.com; helo=mail-ot1-x333.google.com
X-Spam_score_int: -7
X-Spam_score: -0.8
X-Spam_bar: /
X-Spam_report: (-0.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HK_RANDOM_ENVFROM=0.016,
 HK_RANDOM_FROM=0.999, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ping
Greetings, this patch is still open, and the bug affects the PMBus
status. Please spare some time to look at it if available, thanks!

https://lists.gnu.org/archive/html/qemu-devel/2026-12/msg01878.html


ccoliu <frgnd5433@gmail.com> =E6=96=BC 2026=E5=B9=B412=E6=9C=888=E6=97=A5=
=E9=80=B1=E4=BA=8C =E4=B8=8B=E5=8D=8810:53=E5=AF=AB=E9=81=93=EF=BC=9A
>
> pmbus_cml_error() ORs PMBUS_STATUS_CML into STATUS_WORD. However,
> PMBUS_STATUS_CML is the command code of the STATUS_CML register
> (0x7E), not the CML fault bit itself.
>
> With 0x7E in STATUS_WORD, the host may see errors that did not
> happen, such as PB_STATUS_TEMPERATURE, PB_STATUS_VIN_UV and
> PB_STATUS_IOUT_OC.
>
> To fix the issue, set the PB_STATUS_CML bit instead of
> PMBUS_STATUS_CML in pmbus_cml_error(), and add a test to check that
> only PB_STATUS_CML is set when the fault happens (writing an invalid
> page).
>
> Fixes: 38870253f1d1 ("hw/i2c: pmbus: fix error returns and guard against =
out of range accesses")
> AI-used-for: code, tests
> Signed-off-by: ccoliu <frgnd5433@gmail.com>

