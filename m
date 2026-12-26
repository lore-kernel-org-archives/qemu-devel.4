Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B956606A31F
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 00:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gyhESONn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhFQ2-0002oO-EY; Fri, 25 Dec 2026 19:13:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xhFPz-0002n9-9v
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 19:13:51 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xhFPw-0002K9-Cj
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 19:13:49 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f7a4fad4a4so14929705ad.1
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 16:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798244027; x=1798848827; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/fuSwoIMBwxcjtDVwzrYcbM9qn+Zs7a7iBLYh3Q9r5w=;
 b=gyhESONne9xja/TxPz1XPwv88+ihS1Kc86srC0b4vcBR99u6kmyUjYOmQDe6qwgoKy
 /yhvKUNC0n4UXvFhv+Vx8DXaM1bbhDmUnPZ/lMmhxUm4iHaxFfZwmm2hPJZ6TUyE4Tvp
 Elfsj+uQQvIABe/1w9QSTM8+6LoY0bkLk8l6y8IBUH/ac7rTdhDO745T8U67DPVVhGVO
 zkbHjGk1IDoQCNKRJpyrzp0psKfGEMSGxi0aXr7zRSo33WMjnoF1iah/fTekuuHGw+z7
 +Mt7bKK9CZofTztEeJ5LnCRZv3a01/gQGwWVyg/T37OpjmX18Q/ZkbdKQ4G2KFDBNafQ
 lYzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798244027; x=1798848827;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/fuSwoIMBwxcjtDVwzrYcbM9qn+Zs7a7iBLYh3Q9r5w=;
 b=e/joo1JqBvRMBar8vPttna7NpTailjJ+F5AYsZKHBZIhXG665X3AgTmmlZ512/R7iU
 99L5ToUi1iP44r42tX1a8k2kR5sQdB5mbu4qhi65nZOsg5YFGsG9AG9t4v4tT3xJddJ9
 j6V/brjJvqJu7O3ZDE8+BWcw4FRul/ICrozK1oTk7eTVa49s8p/CFDnLqv1CdKEBVOx0
 gEqu2zYRIrQj4hZ/ORcM6vk576QnhAc5zEFGY7B7As/LSEr2O5D2FPFAnIvsQ6tE6C+G
 5IUn7/r2EvO/9PfOHSHmOYBzHl/JtmJ98tTS3TfxbxjmCQxheTT6bXsuwhX+0pJd+Quj
 RQfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEQXDQs4SFKzDttJFUMC8iBTguowFiCxVufSL3LQZjh3syAeQmfIKEY2fHOCUZRp41rBWywYjKtkt4k@nongnu.org
X-Gm-Message-State: AB4q+uE+SI8CLwyrvfkE+ezoHLdNQbG2CkNMZUKkNSctKGVwsALFBqPf
 IbvibCK0sQ4UOAPXQxSLvYEv7EuEHgb9xF1VRPZ6rs78wjMikoMEatksEZPY8bsqjy20doBry0a
 BIjclyUs=
X-Gm-Gg: AZFdTZc+PIoP9Oihbkc9LphtsExo9xLDrwQmFTLeRC0QQk5F+r1DaITR/sL7aA9vwvy
 6wpH87/Y2of+t7Cpx7lMEWYKeOeRbCCrJzkpEU/gnrBlAh94ssS/XeKl47P+gLnI/dX1BpzUbQI
 DCsBITHfaybB7MLADa8PP5rMzSsujETfoxbFn0jz6DaBtebLopEoG1MhiEn4E5f9QfadteBAsyV
 xIutt83mgSBOKWwAN3sZa6+Dp1pknZPIifnjwalwPPhLeIbUwT31GNfAVE0pTEwQXV9eXNOkzOo
 nlE4jcpGyRuQt8GGOGhGjc9Awlvzv3tbYKSbWc0EaUz9f87RBEARpoWUV73kUPiGcOnVSAFd5jt
 s30Obw+EIonoGqY1ifAMIpteRVFuN+v5DMzHGTkdJMWWZHvPnIL3F523TYdPquh5wM8Dze1BYsT
 3nigQ3ZfFLVjda9c4lFVyXVnSPnQiOXaStQ/5Xia9mvTLGVkRILWTnawGP4PT5faQ6Z1vV+rxdM
 Q9cM3R7a9rqylqYUym+a5OYByk4EhZW2W2JHUcxYAQUcmrikcRhFdkWuIqfePd2WkRYAdN/kvoc
 IIiy+QHgJkSxpwM2eJD7YVdgTB9kRk2mz0lZKxAC9pPpN+sUtMLDfsCAJDc5jPw+ooK2ChZtvpM
 pxi32iJMj7itlxSc=
X-Received: by 2002:a17:902:dac1:b0:2f7:23b6:8569 with SMTP id
 d9443c01a7336-2f7659c4dabmr100445045ad.22.1798244026513; 
 Fri, 25 Dec 2026 16:13:46 -0800 (PST)
Received: from [10.192.128.227] (27-32-214-46.tpgi.com.au. [27.32.214.46])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f75afd35cfsm99912365ad.51.2026.12.25.16.13.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Dec 2026 16:13:45 -0800 (PST)
Message-ID: <180c950e-4faa-462f-92b8-09a30cdec685@linaro.org>
Date: Sat, 26 Dec 2026 11:13:40 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/14] Misc target/ patches for 2026-12-24
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org
References: <20261224162454.29493-1-philmd@mailo.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261224162454.29493-1-philmd@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x630.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/25/26 03:24, Philippe Mathieu-Daudé wrote:
> From: Philippe Mathieu-Daudé<philmd@oss.qualcomm.com>
> 
> The following changes since commit 096b0687e608d8b29fb16768af27c46bb4a44da1:
> 
>    Merge tag 'pull-riscv-to-apply-20261222' ofhttps://github.com/alistair23/qemu into staging (2026-12-22 18:48:38 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/philmd/qemu.git tags/target-misc-20261224
> 
> for you to fetch changes up to 86ca68c5edc46f2279f90f0315d7bfe3737b51b0:
> 
>    docs/about/emulation: pin the Lorelei release used by the dlcall example (2026-12-24 17:23:07 +0100)
> 
> ----------------------------------------------------------------
> Misc target patches queue
> 
> - Constification (vCPU state, Xtensa ISA tables)
> - Use CLAMP() macro
> - Return per-thread ID on macOS

Applied, thanks.

r~

