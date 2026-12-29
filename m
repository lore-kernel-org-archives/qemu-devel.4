Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47867606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 07:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uoBkLa6S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiROl-0006G9-Qk; Tue, 29 Dec 2026 02:13:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiROh-0006FO-Ae
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 02:13:27 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiROf-0006sf-NW
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 02:13:27 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3bbdb234b1fso2418212a91.3
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 23:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798528402; x=1799133202; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=TMMpFMvhvHsfGSQCgw56muLR51vJ8RlAOWbSXR+gbEs=;
 b=uoBkLa6STV6MYnOz8iliUZpEmP7BM4/tJGpbXfwRmhHuF02JBTt+esLsGlgQbwdVjl
 lphM6LZ7a5Qju1u+1BcjcakeLs2waAI5oXjg3xpqv6Ib/6PMYhS35BFvpUK628tCnM29
 CNAJkzmj+/xyXpq1OutMy2vQ8uaT+qFR5ZEZnM2zsQZrh4yDT5QAsbUxRfrLR05xF5fl
 ZSxEXM3Poj7DLWJQaX4hC9deqEU6pdVEC82bsUF4K/SABLVVIz1dkKPxlT8l299aLtvW
 jlw+IA/ejanBRuwuQ2vw45U3zj2byUQDiwRehZfla2KxpAPQy0TCtnk1Efw5BkCil9B3
 Z1Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798528402; x=1799133202;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=TMMpFMvhvHsfGSQCgw56muLR51vJ8RlAOWbSXR+gbEs=;
 b=aUXRkECW7lzgOTymMlytN/JOJH/f7zP40GQBxJKd7nTeodwiVuJQTm6yOalkW0Wpio
 DuhtORlehm759yXXglkpr6mF5fj6DGhL1vh0amAKQefEhjIXGOBwxygkR32lF3qFR3R5
 OY8B4cWwZ8YCpyGFKg1OMUEJ0xf0woNNESJpRAB1eDXZr/ihIrIgsZReybZJTtEK2oge
 uhTiZ/503qQHrkeh04byCU/coExSwf0DSd5TN8fAEwSEphYpkZ1CSdDTjVuzpZqR+vg/
 WDrurOJ2VFI0SF5vpk3jzmpJnKwsGKRq6+qWDzJiDbThGaeBCzqvGg6ihzhWgRG8/XBj
 CyLw==
X-Forwarded-Encrypted: i=1;
 AL+hErEhnc6qEeUyXvjdtYg9BYV3wFyGwWPtRCQm1AUyTP0kKbdDf3fufnT99mtbz/o2VVX7Y2kIGF8RfwLO@nongnu.org
X-Gm-Message-State: AB4q+uHH7Zl4ezEsrqkmmsG0Q0W5e74UcdrLOO9IA854+xNWiOX7cSSg
 TE/rVeGVKSW+V7LVTA5n/34kQhqHaon6M2nZdC97NIsS1ikwQ7KMgKkhNDMmxuGdVAs=
X-Gm-Gg: AZFdTZdwElWDX97F5phbIzQMr7DuLjw/rBTGKWDzt/Gu+V6l8s6b4m64JsVu41yWLXa
 /1jaz8Xo3AYw3M08kbYWSQUeg/H9PyNG5mtkgBW4EUT49rRTxCvBRyG1pluuAsZi6tm8BbW5S2F
 1/4o7jWQ3ubokkctffwIGQ8xiFk1ijqxpcI0aR6lrdpmzgCHLFf1uzSJOz3N6qLXrRvyAG0+7Ch
 b4dMIHKFGfpKshrbXj/ZOAF7x+ZU1fPuTIOT6iYI+k0iim5zv8JmbqouguIachpyf6K4AWJMwuj
 jZZ5Sw/qyOsGKJ9VRdscgtwpQI6Df0bn/Mc/lPAolFqvfU+GPhxkJuepa8jcLlmMFNA/SlxBNwh
 2PohAtgBWjge52bhJABJUU4sw3n7vjRXZc6A5E3HXjHYvCgzWBkmPRGbwmuIpi0UnyVl2cWjk1R
 qEYvPnTJWhS3AhA9khug7A+7NCsSgp/p8ZY8sFf0efOTNF0ZVjpW5Lcdb73uGtsLHqM2z7KjrpZ
 xXmnfgma//XCDSEdWLteyMF1HWhN7KTiMRRRzk2inGDrPKdoQ76o8ORoc2zcj/+CUNTTSm0X597
 NiperXeL3ULSWCixX20UgPjJ2QGqSw2RtG+xQUu6giiLRtdQY2Kt15KIy5guXJXaQw==
X-Received: by 2002:a17:90b:1a8e:b0:3bb:96e5:4cc4 with SMTP id
 98e67ed59e1d1-3bbbb4a0461mr18964652a91.22.1798528401583; 
 Mon, 28 Dec 2026 23:13:21 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb8c08bab0sm26170488a91.3.2026.12.28.23.13.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 23:13:21 -0800 (PST)
Message-ID: <c660b358-3b31-4c54-bcde-bf8534ed08e3@linaro.org>
Date: Tue, 29 Dec 2026 18:13:15 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/23] accel/tcg: Widen TranslationBlock::flags to 64
 bits
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org
References: <20261223103130.81198-1-philmd@mailo.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261223103130.81198-1-philmd@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102d.google.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 21:31, Philippe Mathieu-Daudé wrote:
> From: Philippe Mathieu-Daudé<philmd@oss.qualcomm.com>
> 
> Since v1:
> - rebased
> - Widen CPUPPCState::hflags (new)
> 
> Wanting to support another MIPS ISA I realized all the target
> flags are occupied. When that happen we use @cs_base as extra
> jocker, but then I remembered we aren't restricted to 32-bits
> anymore and can convert TranslationBlock::flags to uint64.
> Hence this series. Doing so I noticed RISCV MISA handling
> could be a bit simplified using full cs_base jocker card.
> Notes taken while auditing uses also committed.
> 
> Based-on:<20261223102740.80448-1-philmd@mailo.com>
> 
> Philippe Mathieu-Daudé (23):
>    target/arm: Widen CPUARMTBFlags::flags to 64 bits
>    target/arm: Update TB flags split comment for 64-bit tb->flags
>    target/alpha: Use 64-bit TB flags
>    target/avr: Use 64-bit TB flags
>    target/hexagon: Use 64-bit TB flags
>    target/hppa: Use 64-bit TB flags
>    target/i386: Use 64-bit TB flags
>    target/loongarch: Use 64-bit TB flags
>    target/m68k: Use 64-bit TB flags
>    target/microblaze: Use 64-bit TB flags
>    target/mips: Use 64-bit TB flags
>    target/or1k: Use 64-bit TB flags
>    target/ppc: Use 64-bit TB flags
>    target/riscv: Use 64-bit TB flags
>    target/riscv: Partially revert use of tb->cs_base
>    target/rx: Use 64-bit TB flags
>    target/s390x: Use 64-bit TB flags
>    target/sh4: Use 64-bit TB flags
>    target/sparc: Use 64-bit TB flags
>    target/tricore: Use 64-bit TB flags
>    target/xtensa: Use 64-bit TB flags
>    accel/tcg: Update TranslationBlock::cs_base description
>    target/ppc: Widen CPUPPCState::hflags to 64 bits

Queued, thanks.

r~

