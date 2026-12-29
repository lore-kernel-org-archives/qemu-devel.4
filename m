Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B300B606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 11:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QYgTel7c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiVWM-0004nr-SF; Tue, 29 Dec 2026 06:37:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVWL-0004nN-BU
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:37:37 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiVWJ-0006Yd-IC
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 06:37:37 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3bca4bb8f23so681323a91.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 03:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798544254; x=1799149054; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mnOC3YZOe0plqMjSnTUSxyyLZlb209sydLT6+e9vGX8=;
 b=QYgTel7cHZZKOpFvZgiUOhgIZdUIQ7acSCzlgdxDTgnvlig5mjPzM1mf/dlR464ovy
 4zuqx4mwjtzKdUS9DbCua/zwZw8A7245ZPtES2eP9QUocEOko6EjXghFqkHCFPDp9npZ
 tHaaB+MdK8OOdyMlW5DGgSYwyZeKO7sPqLkc81votodkmvNJ/BAnpSeww++2MXAwlVDo
 aNvdhNpA/PNVm8fQMephJ3UN7V5MBaC07P3GSNDnb62hrDvD126HJ0HbG/2lKJ7Qv4eP
 toH38xiid2jvSzUU3jVKXKsJYVAW8eDJWGd4ewNfrpwyAtCz5C5ZrmrN0UNXVqcJTkol
 CSfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798544254; x=1799149054;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=mnOC3YZOe0plqMjSnTUSxyyLZlb209sydLT6+e9vGX8=;
 b=uvwjsUW3QGVLFw2ye1i3cCXoDAXrTT6PLCF9+5atoKCROoVTwoF9vqOM6ky3byrrZV
 OLUZXw+CWqt6MyyqFSFCy6GVPLUJ6no620a639SZrZkw/KsHOzA+6xtPiGmnmXPmi6OL
 cWz6uLeCXV9s1mC8d759Svhze5zuI5cvJXeY+YfmWnu8Hzng2T8AIi95qx1BxE/f800U
 JgTdMNzKN9o6Al5nlWJUEro5rsl5wLrJ49+p9RChCx5F5USW+jYA1CfGlEOd30lApXh4
 S1EAVRUhqbA0D1LJOcirBV788QIz/RtZulHHSaa4YokRWNuQnsp+A2oBSPRu4TlkkhJT
 26ZA==
X-Forwarded-Encrypted: i=1;
 AL+hErGDGevNbnguC9XOJAVmkxavQwf1YYpCNllAKYV84m9M8PKJgrGj8Gq0VKRWdshsZYbz0yRdjDLQqCPE@nongnu.org
X-Gm-Message-State: AB4q+uHqlw3KjWbWp8kfeSs59fyVSNhhlGaBHphMXNyMwc0tXMXsTXXL
 SPxJ/epn3PA9mTGrusNdHaRu2TEt/aYPPphDV+aVXy7qRebd9bnx1+etTNHeppzybj8ZHpakh8R
 b6u/3opU=
X-Gm-Gg: AZFdTZf59sPEDBoO4cqlAJqmxhBIltyTs7VDGTBJlti8KrGfePp38kGN3stnstWw+L3
 e+1jHHH45Wd6rINXpIC9aQiunmDCnuWo1S31rj4TsOixAqWFh4dxa/eZEaltBgIEhL0Tjvqull0
 9QjjWG0tPes724lnF1GfPsIEtqX1XYWGgeEH9bQOmzGOVR3hbzs5XryuA5zZKpjgpRzafswrZZ4
 rowQsthELojB+r1nvlrGK3CQ3ll+yBG6PV8sTrsrUi2d3a5mkxzH+3vAx6IQQTA9ikz+U4zSgUF
 Hs9vDYjEEITJdWX3GUZlFRb9/zM3cFO6uroy+6FEmGeyJl9QtcOr49cP4HgksSVr+QrKFQGTlvv
 FcUa7huZ2mHxAYijuQxEIeFgYHQf+yMuv6ssQceDpZhWvtSEWZS0cmt6XuNh9+/ZtRNUkst9SXA
 9uo/IPBC6O+Mz9FrbJir2DaUBUYLa52TwoUQZRIub6vLpv8HyRpPKf6jbW2ULbbZ4YP4r+cFTHp
 K+Sf792biB209QqXbcuMK+zaQWiG1Xy1RW36fdUIFm+J87MIdR1SxhthqdhGV/LSYub53nmnBwQ
 grPkK+hEDDYURg9HjCbq5FvDFWdDruuK2Cx/jF3CiYnC8l905xSM+mYK19KqyzdtKw==
X-Received: by 2002:a17:90b:588b:b0:3bb:97b9:9829 with SMTP id
 98e67ed59e1d1-3bbbb482f97mr12135115a91.18.1798544253815; 
 Tue, 29 Dec 2026 03:37:33 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9ae221f3esm54119319a91.0.2026.12.29.03.37.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 03:37:33 -0800 (PST)
Message-ID: <a759cf38-0079-4c65-adb3-084ab928465c@linaro.org>
Date: Tue, 29 Dec 2026 22:37:28 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] accel/tcg: Use AES rounds in tb_hash_func() when
 the host has them
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org
References: <20261223102740.80448-1-philmd@mailo.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261223102740.80448-1-philmd@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x1030.google.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 21:27, Philippe Mathieu-Daudé wrote:
> From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> 
> Since v1:
> - HOST_BIG_ENDIAN (rth)
> 
> Implement Richard suggestion from [1].
> 
> A lane layout like Go aeshash.c [2] was tried and gave no
> latency gain and lower throughput.
> 
> AI used for testing / benchmarking.
> 
> [1] https://lore.kernel.org/qemu-devel/80de6667-a072-4b98-9654-546c4d6b494f@linaro.org/
> [2] https://raw.githubusercontent.com/golang/gofrontend/0fe7a277c5d22265a73a4d216bd5d81799634453/libgo/runtime/aeshash.c
> 
> Philippe Mathieu-Daudé (7):
>    accel/tcg: Update stale TranslationBlock::jmp_lock comment
>    accel/tcg: Widen TranslationBlock::flags to 64 bits
>    accel/tcg: Rename tb_hash_func() cf_mask parameter to cflags
>    accel/tcg: Move the xxhash TB hash to tb-hash-func.h
>    tests/bench: Add tb-hash-bench
>    accel/tcg: Hash upper TB flags separately in tb_hash_func()
>    accel/tcg: Use AES rounds in tb_hash_func() when the host has them
> 
>   MAINTAINERS                      |   1 +
>   accel/tcg/tb-hash-func.h         |  53 +++++++++
>   accel/tcg/tb-hash.h              |   9 +-
>   include/accel/tcg/tb-cpu-state.h |   2 +-
>   include/exec/translation-block.h |   8 +-
>   accel/tcg/cpu-exec.c             |   2 +-
>   tests/bench/tb-hash-bench.c      | 182 +++++++++++++++++++++++++++++++
>   tests/bench/meson.build          |   5 +
>   8 files changed, 255 insertions(+), 7 deletions(-)
>   create mode 100644 accel/tcg/tb-hash-func.h
>   create mode 100644 tests/bench/tb-hash-bench.c
> 

Queued, thanks!


r~

