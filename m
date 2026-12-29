Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E782606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:55:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MqUj6rXo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidHi-0006Mz-Sw; Tue, 29 Dec 2026 14:55:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xidHa-0006Mi-U5
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:54:55 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xidHZ-00011u-6n
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:54:54 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8f242854902so4575664b3a.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 11:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798574091; x=1799178891; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=XadYZ893fc7ReDQ1p+7VElc70RgQVHb9kTCDp5Q2wAE=;
 b=MqUj6rXoDFL3v468hClw32TRVZwzQG+aYaiY6X6YxFUXdb2hwvOf8fTmv3MkQ95Zky
 1q/4OKCp86wl7GHW3EMAmJKvYhffYvrrWUIMeb4e/d2WeK3ysQ4oCLQN344kGUZZwmF6
 hY8ZjhuZY4hqvCOzVX8LihJ15R37xxFxH50O8G2VKaEqbfyPR8R0PjyM4sbp75NMlZFv
 rUfl4p1EF0ogmeVgHVlWth3QGS21jRZN0D9bMiUUG2xy9REkD7wyqSTfxJ5vVWRzZtqc
 l3nata0sZLJDk6nl0SVrn5myZDNotyMLMclQeq0TzqPKbI/4K5e0rEQswXlquPCBVH1o
 OgSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798574091; x=1799178891;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=XadYZ893fc7ReDQ1p+7VElc70RgQVHb9kTCDp5Q2wAE=;
 b=tOxoT6i/SaivupJyQFJbTfabfVnwPgIUOjeMm0UWK+qUf+t4UFmjqbORu52vObQply
 b5VuX8k78IhdNS6J0heUuXPSrYRnITOC3ILggKt3i9sojD+krf1ISjNbejRZGTkVSDW2
 J1zTqmj4JcURHG/s/xinJ451jCr5EO+SFe+QiHINSiTmebwx58qtYQAkmgW8GnvRcyoN
 kT2oMYIjcaRNv4R++6vIMXBonHoOxKqUPYWqFIYycYNNSpUDoGFG6smsllJnDOVEgyr/
 a+2UF5mC5qDCJo5KaZxArkryQqiTIOYy3rxNz0B0JB7/aGoR6460SaoY0e8adpIRbEZ8
 DrXQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEJ3HtKcQJ4deSBr8OJudY9R7mIHfc5cRY+xrjCIqlSaaMaRFole6NxLqK8cS+0VJDw+PYkXT2Wos+C@nongnu.org
X-Gm-Message-State: AB4q+uEtWkLpgSfzhavhItHjOr/GGJ4b6y9JoKukf+pVjihX9YLDfLF8
 7MiN6ztZ33B6Wk4l9oP5O0JbHQv4tIU3iBt/iXOtWm5SHqPvxSX+Q3nnPZzngsgcEd/xkCsT8RW
 RhrrUXbM=
X-Gm-Gg: AZFdTZfb6Dge7yINhL81FRhWOa0wSpRzwdCGYaarLLbFjv1hFvXQPtklgAFUyvGPdLm
 OUae0Hn5KFGpREMREv5RsnvyOF72tvo5xBkUGSlBvJAjQ8pMkhnoNrsrKfpmULT8OIa+8TDnhwd
 YRzql9GFJK8wgeIY+kmFX7RPz95nebROPJ8nhebmmLP4jmfhXa1OINQI3TFMstpPXABjP+geKt4
 hQamNVjmoJ7m092OcK9VEycHl46bq0gXGnK34uY/qXQpFvzSry1Rfx6XNNeFiM6Nfx7nLoM4JD2
 CrgdkZZr/u7VdRGzGVXh5yRjqv+8R3qlCBGI7JU7nP7qTJIPWzFEbtz3uoOaO2ddOBg9VdqKXu+
 dz7FAW+UztVmYSmZxwYe0PKX636/QywDEFWm6lFZJMYToH1RqBS8Ik9LwGBLqjMj+eZWtcUvvPY
 p2lCdlqpcNTPZFPkU4dxDGWl3ydjQ65tAi0P9MJpcGxz/hcYY1w1TN57x8j5HPJ8fGdIb4utvVJ
 TcqXGsVm8J5vcRRFyCUWwdscpbG3tI6f39BzCNHg5qvYReAduAKKqfHG4dDVxT5KyhVzq1mKXaw
 nlwxASHkxfDfxr2xWhjxlJgCMCvj2RPOONXaLlHzGCAdGjD4yeshj3nA+Mj8QfzAGg==
X-Received: by 2002:a17:90a:c10f:b0:3bb:f26d:4b56 with SMTP id
 98e67ed59e1d1-3bbf26d4c06mr16108308a91.13.1798574090795; 
 Tue, 29 Dec 2026 11:54:50 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bbd176597dsm38046252a91.11.2026.12.29.11.54.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 11:54:50 -0800 (PST)
Message-ID: <1bb96c45-8ad2-40b6-b9ed-dc78d443328b@linaro.org>
Date: Wed, 30 Dec 2026 06:54:46 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/7] accel/tcg: Use AES rounds in tb_hash_func() when
 the host has them
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org
References: <20261223102740.80448-1-philmd@mailo.com>
 <a759cf38-0079-4c65-adb3-084ab928465c@linaro.org>
 <775a4286-4547-4b4c-a7f0-521ec95801e8@mailo.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <775a4286-4547-4b4c-a7f0-521ec95801e8@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x432.google.com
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

On 12/29/26 22:49, Philippe Mathieu-Daudé wrote:
> On 29/12/26 12:37, Richard Henderson wrote:
>> On 12/23/26 21:27, Philippe Mathieu-Daudé wrote:
>>> From: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
>>>
>>> Since v1:
>>> - HOST_BIG_ENDIAN (rth)
>>>
>>> Implement Richard suggestion from [1].
>>>
>>> A lane layout like Go aeshash.c [2] was tried and gave no
>>> latency gain and lower throughput.
>>>
>>> AI used for testing / benchmarking.
>>>
>>> [1] https://lore.kernel.org/qemu-devel/80de6667- 
>>> a072-4b98-9654-546c4d6b494f@linaro.org/
>>> [2] https://raw.githubusercontent.com/golang/ 
>>> gofrontend/0fe7a277c5d22265a73a4d216bd5d81799634453/libgo/runtime/ 
>>> aeshash.c
>>>
>>> Philippe Mathieu-Daudé (7):
>>>    accel/tcg: Update stale TranslationBlock::jmp_lock comment
>>>    accel/tcg: Widen TranslationBlock::flags to 64 bits
>>>    accel/tcg: Rename tb_hash_func() cf_mask parameter to cflags
>>>    accel/tcg: Move the xxhash TB hash to tb-hash-func.h
>>>    tests/bench: Add tb-hash-bench
>>>    accel/tcg: Hash upper TB flags separately in tb_hash_func()
>>>    accel/tcg: Use AES rounds in tb_hash_func() when the host has them
>>>
>>>   MAINTAINERS                      |   1 +
>>>   accel/tcg/tb-hash-func.h         |  53 +++++++++
>>>   accel/tcg/tb-hash.h              |   9 +-
>>>   include/accel/tcg/tb-cpu-state.h |   2 +-
>>>   include/exec/translation-block.h |   8 +-
>>>   accel/tcg/cpu-exec.c             |   2 +-
>>>   tests/bench/tb-hash-bench.c      | 182 +++++++++++++++++++++++++++++++
>>>   tests/bench/meson.build          |   5 +
>>>   8 files changed, 255 insertions(+), 7 deletions(-)
>>>   create mode 100644 accel/tcg/tb-hash-func.h
>>>   create mode 100644 tests/bench/tb-hash-bench.c
>>>
>>
>> Queued, thanks!
> 
> I added QEMU_FLATTEN in tb-hash-bench patch and was about to respin v3,
> do you want it or are we good? Thanks!
I did it.  And merged now too!


r~

