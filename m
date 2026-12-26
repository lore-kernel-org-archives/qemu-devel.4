Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE69606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 11:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ip35R6Tu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhPW7-0005Ho-Sw; Sat, 26 Dec 2026 06:00:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xhPW5-0005HR-Kd
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 06:00:49 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xhPW3-0003w8-Vp
 for qemu-devel@nongnu.org; Sat, 26 Dec 2026 06:00:49 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so1554357f8f.3
 for <qemu-devel@nongnu.org>; Sat, 26 Dec 2026 03:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798282846; x=1798887646; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=btUwalKb3MfI7p2XgQPoLJZePedJ76+gMODs6Tb3RzM=;
 b=ip35R6TuadKAh3x97lFDVwTJJzgKT/9O195GsxHsJCb+4IsGQA5ANF02mRBs0U9ZRt
 KUegC4IbVA+3gLzb2lqdU8V8cyADsEaiT0n5PFakfKFa9wlUJtzw7PI5X66rPy845yOR
 PYeT2xUR7sMMmhlWFvJ9EAkR4An67SJ4rmpKLZjk2SGWiGINz6PCQUin9rb7szVghprJ
 YVkN4cNYsd88W/B3cBgD2w99y+ACnibd+TEnO1C4LLghzGwqD3WxOD0jUYlE8MmdpqOj
 NaSHQsX3n+FOLq94cITo5QTVNW4vGK00mnnJ5CY18B4NXZ/QFgLHLANZhMy56p8kw8Ke
 e+DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798282846; x=1798887646;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=btUwalKb3MfI7p2XgQPoLJZePedJ76+gMODs6Tb3RzM=;
 b=OJ+n4FtFePUovhOd3IUZkShtoOZTf8J/ge2eLVLIYJ/xMcfIMPcT+KsY8ByGSo1HF6
 X2qKSzWHjgrBN3t+SHO/3WFNnJ69PqPnr/uFkXvNb63wnqQxIWbieo3B3hrn2pkhEBxE
 P9fH1OGnhUZ0CSu0pfqUoTGhgaoQW/P/qy/7YAZAbKJ2lH6rZhRL+4jUS8zALFHplIsd
 FKCB1CAt3kF55GY9Ft7AcY0R7xEe7ZOgmDa/0NjoW6et0n5XNvUdSTyegz+xJJYyC8eX
 akNQL5AOXaLDqf1VGOlZWmKLg8nQ9+ND2qxdb2tltAIHGFO/YkTlpVqcYkOqHR19LdGa
 LYmw==
X-Gm-Message-State: AB4q+uGaTW9hB6GDyeVKjv1N2fJB82xxNSBVKjwXOzIxLgwocGGiflJX
 8Ulo9XS+jRNhqueY7HFmihOwUzahPxxB/gaHsvdt968gDqt21X8YYOwqMruFWtPv948=
X-Gm-Gg: AZFdTZcV1q8qc2NfBzwyN0KeBQ5HzjpHMjXsUVvfKv4/XjSkOkFgGixJIIaHM8TifX9
 91hUPnf/m3eSS4Cz8JUvLqqT0I9+1/bk60lcrDLyHLSH5HmwmNktmi0+TyHKnsYrlaUG5n2rpxd
 rp3SyEejxZkKxvbvgVY/ZTFWjtVlh7cntAz+SjvFADkE7Kf4CloK57zVbEIsAls2GA01f+vFmYR
 mrvvhwv72332UYntQH9DYYgwq6nh6DczihsttkINKTA1ISEi+QcKs4Y1rskI2XS+eOzMPp5WuC3
 LGKCSBOWlq1t7grfOoyQJSPOyU32J2aPEcotYqu9ZRwQ5suqFs4X8Gb2DcMoqvJwNHXA/SGYILL
 zASlu3bFOy22jAwp6EY9KqkmjFXfkw6B8uSOw3XkSeIjvUQuwWvTeJdEORR9z83CSN46jkF7PS7
 jBUcrlV1CGStonHA5/nWobe+IjuJWSo9fV84pQXOTpC96KZ4QGPpBYzpabM2L9Y1XKH919rzA9h
 RktkdSbnNFK6gYQuIYNsf/s6l9G3cQwTP2wlR+Jg8bdxg1M8Ziacn3PMOn0nIcIYNi5obr5ovUg
 Djhlaz2XlvG2WFDO7Ak4FtwZRSvCs8XVmlyzdO95rlxHtYNm+A==
X-Received: by 2002:a05:6000:2f89:b0:4f1:5817:ae2b with SMTP id
 ffacd0b85a97d-4f15817af3fmr5995416f8f.2.1798282845948; 
 Sat, 26 Dec 2026 03:00:45 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff4c22bf5sm32067297f8f.54.2026.12.26.03.00.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 03:00:45 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 18AB25F8B7;
 Sat, 26 Dec 2026 11:00:44 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Alex Ivanov <alexivanov@google.com>
Cc: qemu-devel@nongnu.org, richard.henderson@linaro.org, pbonzini@redhat.com
Subject: Re: [PATCH] accel/tcg: fix counter underflow in victim TLB accounting
In-Reply-To: <CAG+10Pd+ixSECVnBTzRv9KHxQJC7GMPa1_AxCEzuoTVsR+nHWQ@mail.gmail.com>
 (Alex Ivanov's message of "Fri, 25 Dec 2026 12:53:11 -0800")
References: <20261225163135.3822200-1-alexivanov@google.com>
 <875wwhktjp.fsf@draig.linaro.org>
 <CAG+10Pd+ixSECVnBTzRv9KHxQJC7GMPa1_AxCEzuoTVsR+nHWQ@mail.gmail.com>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Sat, 26 Dec 2026 11:00:44 +0000
Message-ID: <87zetsjogz.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x436.google.com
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

Alex Ivanov <alexivanov@google.com> writes:

> We have seen this a few times on several simulation workloads. It
> depends on the code placement.
>
> I built and tested this standalone reproducer against upstream QEMU
> 096b0687e608, with and without the patch.
> See the workload source in the attachment.
>
> Workload details:
> Machine: QEMU mps2-an500, Cortex-M7, TCG.
> Dependencies: Clang, LLD and qemu-system-arm. No OS or external firmware.
> Operation: Enable the MPU with privileged background access, then
> repeatedly disable MPU regions 4=E2=80=9315.
> Iterations: 50 rounds, producing 600 MPU_RASR writes.
> Variable: Only code placement changes between the two test cases.
>
> The key is that the instruction page and MPU registers compete for the
> same software TLB slot:
>
> Address                                         Initial TLB index
> 0xE000ED90 =E2=80=94 MPU_TYPE        0x3B
> 0x2000EC00 =E2=80=94 conflicting code   0x3B
> 0x2000F000 =E2=80=94 control code         0x3C
>
> Median host CPU times across six runs:
> Conflicting code placement: from 1,371.75 ms down to 25.28 ms with the
> patch (54.3=C3=97 speedup)
> Non-conflicting: from  25.61 ms to 25.53 ms
>
> This independently reproduces the 53.9=C3=97 improvement reported. Thanks.

We are hoping to remove the victim TLB this development cycle in favour
of a full interval tree covering cached translations so it would be
interesting to see how this test case holds up with the proposal:

  Message-ID: <20261222110135.3769238-1-richard.henderson@linaro.org>
  Date: Tue, 22 Dec 2026 22:00:43 +1100
  Subject: [PATCH v4 00/52] accel/tcg: Use IntervalTree for breakpoints and
  From: Richard Henderson <richard.henderson@linaro.org>

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

