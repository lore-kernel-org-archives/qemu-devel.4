Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457BF606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VmXI5MCP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xib31-0007qS-W1; Tue, 29 Dec 2026 12:31:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xib2b-0007lw-P3
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 12:31:25 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xib2a-0005w6-22
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 12:31:17 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4ef905a69b2so4106932f8f.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 09:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798565474; x=1799170274; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+Om/M+Cyk9fTNrBiZoMPhUUEi8x+WCnwNRLAITlJyOA=;
 b=VmXI5MCPEQfTt45aCufiDybbkmSsOszVU7aPcOrXeCONVQRo0YpTuf2r9BLC0ZIeUX
 ErKULgtqp0+9oMC8VFzHlZUKq3A8glVITN8Rp3ISCMrjJWORslpMJ0JL+4h+3sfn16lO
 R6FR+SQLorDMDajiwvcmfwo91bly1rwe7aRb+TflXNRDZ/XB6aWduBhvTyo1lpo0wKVK
 JYE+cqgTZBXaZFtakQao+a9mfs0DWsYBy37nJigBXREDfz4qLW8xzRaY74XSojhVJPkH
 jNEqvfsUml4ViqC+XNT1ROM9LD8zUdhLM3d3eqgc9alkl0r8cC6l7+6GGQowIx4cB4Xe
 GfUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798565474; x=1799170274;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+Om/M+Cyk9fTNrBiZoMPhUUEi8x+WCnwNRLAITlJyOA=;
 b=r6KpnlGFagUNMeRaT2od4vkQqwS/Dnn2tX9oP1FYJUOSwLT0q7MfJL4wLTowAYvwvh
 fyoprantaMq5yJVl980ZkXIR7nEoRbsiuMspWuQjcyweP1Tl8X0zSpzetsxF7B9JRZyq
 13nYPcQQ0Y/ZOGV/MjSeMGPJbWf1NSwarwqHXe+YG/06+2JcVQ25TditgC9cxq2Ii6n3
 VONiLiI2bnIAWCaHPoVCgkfqIbXoc8r6Q/xo54Nfx+iGB/bImlnVH6bAzYsvplGPEZhJ
 9z5pQDAHS/gVIvKR3STYa967dr0fMhA9tJG6hE6bTVaHSedhsJCM0FIxJmMNiJpEuuYl
 A5yQ==
X-Gm-Message-State: AB4q+uFeRuMNF4UmMtowAxJlmVnP3alA8w5eczm3ooklf4vH5Jf/0hmz
 N1CI74gKtW9TVVqEdB/1DHeEmIN4S/BLF5nZmVse+Mt97Ct7ZxSg7RjB32RRRDMgtFs=
X-Gm-Gg: AZFdTZeqmKRyMnbGPe2n5DfjDVOosa3BKsMa5Gh24/AAGwckrzz7YWnuDmnzV25eLy3
 EHCQK67VwsuW1Z0VIR1HT2MpvWZZSQse2qXM8wHuRRsbPeMwLewyjfW8dd4W+uh5qMgXvXP4zXg
 De/oyxRnjohrfauaI6E7/rSNTT75HrBNF9cV4SIMFcYzWL+QwtdGydhNeVu3cHixPem+nS/krLW
 rPMLOx6hmndWwX8DoKQtHlmIPNg7tyVhsI731WWArG3qVMgGpHhyHF4uCbsQzyfhVI12+k8xa2g
 1I5k7GzKP/+Bt0HcCwMqGKavpRyzWxYlwhSfX8sJgZzEKl7IPqPtCcps4aCzN6WDX+Lid2dJsWC
 qwkeTJDhvM83aEf1fABH4A8t2EEqnVtNe8lrmuGoaGbxtGQ6jRGP0EKxJc8MqIlnZuFCsrQLEWN
 ZficQDRQ0xdXtY0HA0C01dGOVUiYtclk8e/c0HydJg6CLNDc3IH6DZ+A/AK+wCR9xczZ8zISdJN
 I6PgKBcKI5YZt8bQKKjkC41FzvdR+Agl30+bVFdFKuxNsoMklar/XtS2QMR/SxoD1/B5n6sDa+a
 0p13s38RZ5U0rOjZNFlfyb9hEcQ3EF3U8cU4rQDovzscZPojfA==
X-Received: by 2002:a05:6000:40dd:b0:4e5:11ba:915e with SMTP id
 ffacd0b85a97d-4effe7bd462mr44563131f8f.43.1798565473686; 
 Tue, 29 Dec 2026 09:31:13 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa439c8b8sm66646063f8f.19.2026.12.29.09.31.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 09:31:13 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 024FA5F7A5;
 Tue, 29 Dec 2026 17:31:12 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: ahhyoushh <iush.wrk@gmail.com>
Cc: qemu-devel@nongnu.org,  mjt@tls.msk.ru,  takano32@gmail.com,
 deller@gmx.de,  pbonzini@redhat.com,  marcandre.lureau@redhat.com,
 berrange@redhat.com,  pierrick.bouvier@oss.qualcomm.com
Subject: Re: [RFC PATCH] tests/tcg: restore sparc64-linux-user tests
In-Reply-To: <20261229154011.1241016-1-iush.wrk@gmail.com> (ahhyoushh's
 message of "Tue, 29 Dec 2026 21:10:11 +0530")
References: <20261229144328.3024415-1-alex.bennee@linaro.org>
 <20261229154011.1241016-1-iush.wrk@gmail.com>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Tue, 29 Dec 2026 17:31:11 +0000
Message-ID: <87cxqkj8o0.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42a.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ahhyoushh <iush.wrk@gmail.com> writes:

> Hi Alex,
>
> Patch 2/2 of my FNADD/FNHADD series [1] adds the same SPARC64 cross-compi=
ler options and Meson registration. The changes outside tests/tcg/sparc64/ =
are identical apart from the MAINTAINERS entry.
>
> Could you take a look at how I=E2=80=99ve registered the FNADD and FNHADD
> tests in tests/tcg/sparc64/meson.build to avoid conflicts when
> merging?

That bit looks fine, but the restorating of the sparc64-linux-user tests
is definitely a separate patch as its fixing a regression.

>
> [1] https://lore-kernel.gnuweeb.org/qemu-devel/20261224085907.3257824-3-i=
ush.wrk@gmail.com/
>
> Thanks,
> Ayush

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

