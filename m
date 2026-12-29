Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAA0606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=y3L7+Uco
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xid9c-0003GP-8u; Tue, 29 Dec 2026 14:46:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xid9V-0003FC-0J
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:46:34 -0500
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xid9S-0000nc-VT
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:46:32 -0500
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-cd61cef87f1so2686153a12.0
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 11:46:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798573589; x=1799178389; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:from:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=H92yUkk83feUXcXaVrfuNIspdwDoEIaT5Bv736/lLS0=;
 b=y3L7+UcowP++hkfdtJrv7qs4aiybzGoaYh2KJ6q5sFze/5P8G/kH3KJmqtz+P0nE5T
 lFEUTxl+H9rEY6lgLRSrkujQ9Vdm4yKQaitSJ6YLcdlj/r7DOiTwPMIpM+riWJ7iVu4g
 FnbaJF3lPtg79dupPfRShKJ4Ao0K9t4oWJt+LYC4WmiFB+2xPUSR+ceE5xWjUI53+l0p
 Zao1Ju1mvbpHyfr+K2O6pKZfj7jkIlWx5c3ec2ZVn4D7kmOTg0kqxUSiFh+iWFm5H7FR
 VMQSoMRzIbC/RDKvmaEALD6qorYAY2QmyPKA05yIwp5XrP3QR4PXpUqc4wcoBhPPfG64
 05SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798573589; x=1799178389;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:from:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=H92yUkk83feUXcXaVrfuNIspdwDoEIaT5Bv736/lLS0=;
 b=msF/+dSq3Xz007mho9YzYv1Lra4wOqoXpxXV1ynGgLgtGunh4SRxRqtmSIK5fJUSpJ
 76ISXP6i2BNznTqrg6NTv7QlqqlR2TJ3ErRvzdcDlf3JbLcvkAVkci/U1+e2HVhD/G+s
 KCkuKePXqf7fLTti1TqF65zOAJseVUFOXZFW5zY2dYQhO9jJAEhF+5Yp7MkD7BdZMmgz
 Jrrn5s7B0FEnTxS67Jzi2z67zhkHeVSh5AHpBDKHQhQ19DcKN7/JEfK59LatOa9H2KJn
 ttI0B9sNUKI1U+DXaMtH+0xwCV4s1NS/w6OXXO4vad8dv6q5Jg46ARAPnLduoktlpqRF
 36vA==
X-Gm-Message-State: AB4q+uHPSR77EhdI99ZTyVpkN/CqEMvA0Mg3CjxLNKgE8M1W5xMVi8Nz
 B9Gy7axn5r+S8KnLdkybHNLBR76jl2BabYTbn7ASoME33N1wadzEnPY2QihtnuwXDAzjgI3VSXo
 wnfkDvgU=
X-Gm-Gg: AZFdTZfwlYb5TDm6ZhVA8z0c4AEFf60LAxEIIiBUJ64v+cNI63BRhCQSh7mnsBgHQ3E
 xMzy+8FF+Sn7jT2mfaPuoqBSnXVx/4oUw04Zfkzl+pb3tD3boZ3rrAv+icsOauskNWFsdYaX1M2
 uDTdx5eyDentTDxXP22TKssSu/zGwUcS5qn16sGtjTy9hbHNdkWT7WqGXZgm2soEOa4X4R0xqc3
 TPDjk5G2oq48Nitrw/JKQ0LbV/6LjuKcHV3tP+zY6luhk6HdMpxHOuiq4MJ2ZJtK2RrkyFqO86J
 +G+z8krFaR1qN6ddGiv0XBEBhqXme2cxfyPiIikePLCGs9P6JMEPTzHckypbEmJkFLzQiGj9RDC
 XwVgkyPpTLtrKiwZXGLnOkYLwMCYmkBXgJ9JoX5eabCje/+j5igmpGSksL7tTzdtT26CZ0YAl0s
 sX6eLMadRhFu73DhQs3nUyOzEesdHMF9JBzC+0s/sgcwJdBnrk5vtkzHpgfDFGYFZV6QnvEGsNS
 1+2Zvl+ZxdfDxaTxLNgkc8KLTUjENNDyfNI5TqCOCoRg/ycSycxPrZ6O1WYa79x3bHmoX4IOaNc
 zWLINI+1dva16xfIfvnnXU3JRWi585Ew4d66JipBzsqrZmWU/VsCg2x9qdWPpL5goQ==
X-Received: by 2002:a05:6a20:3d05:b0:42d:4238:d366 with SMTP id
 adf61e73a8af0-430df9dd4d6mr20811053637.59.1798573589004; 
 Tue, 29 Dec 2026 11:46:29 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce4534dde92sm13146631a12.0.2026.12.29.11.46.27
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 11:46:28 -0800 (PST)
Message-ID: <54ed626a-7f8f-4f16-8f59-75e68b556a74@linaro.org>
Date: Wed, 30 Dec 2026 06:46:24 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/36] tcg patch queue 20261229
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
References: <20261229115314.2458236-1-richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261229115314.2458236-1-richard.henderson@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x534.google.com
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

On 12/29/26 22:52, Richard Henderson wrote:
> The following changes since commit d8d713c81edf8f2392b8010c1802ef478d6ac118:
> 
>    Merge tag 'virtio-snd-reject-pr1' ofhttps://gitlab.com/epilys/qemu into staging (2026-12-29 07:36:19 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/rth7680/qemu.git tags/pull-tcg-20261229
> 
> for you to fetch changes up to f4632c891957d07666845c88094e105ad35c92f7:
> 
>    accel/tcg: Use AES rounds in tb_hash_func() when the host has them (2026-12-29 19:07:24 +1100)
> 
> ----------------------------------------------------------------
> accel/tcg: fix counter underflow in victim TLB accounting
> accel/tcg: Yield round-robin execution when another vCPU wakes
> accel/tcg: Widen TranslationBlock::flags to 64 bits
> accel/tcg: Use AES rounds in tb_hash_func() when the host has them
> tcg: Report error instead of asserting on undersized tb-size
> tcg: Introduce vector-scalar min/max operations in gvec

Applied, thanks.

r~

