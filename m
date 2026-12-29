Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD78E606A68E
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KHXpoeq4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidxK-00039C-0N; Tue, 29 Dec 2026 15:38:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xidxA-00036S-1q
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:37:52 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xidx8-00062g-8l
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:37:51 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-ce15b24ec2fso2607735a12.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 12:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798576668; x=1799181468; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4bvoGjRmhJM09UCMQK3pwoFNuahFzxVnAJjEBJCK+a4=;
 b=KHXpoeq43I/RQWvdyWtcZZZ3mA/e9zpRWPk+qt+FmY4v2HWvnv/4tt2gDgo/HttxFd
 psh9p7zfiiOJu2kiyrzXNeB6fchUAAcXMQoXQGrCc+ivdrSFmN95qRo1AI6WeNqNUnDO
 8881gDL9k3Ht8uuml6XJkhCqfF2UvolgiV+gwLCPIxUoyhBblo1a4EICIlBaw5bhrY8w
 /+j4nMCXeg1yFe/7QUyABfbBnuE1BFXcwEbtDzgQv/SE6NkTSgIQe10S+mLVZGCSwiY4
 5PuLBfeQYjbGK+zTZjvppUPuXSZgKIfgxVMb6lsUR61A2WZ/UaCkMlNgod+YkBJPaAhG
 PBAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798576668; x=1799181468;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4bvoGjRmhJM09UCMQK3pwoFNuahFzxVnAJjEBJCK+a4=;
 b=Ac80magavrXRyQX1ftt6l0Kz802/PhIDuJnsgAHIJo1C9CddQ2Bi5P7yHITtJ4C63V
 wBuYBn6pUxNNqlK53arGnGNOb4jRfF/gw9j9A4P3EpI2zj7d4dXB/mT2qTM4ruqMlme1
 KyOQfa6kuxFdg3GvBb9VJqeh4KC5WfypK7DvtYasbyL2TEgvWSHzw7vRNXDRKCettNSh
 JXGKNI+BucCyPn8fAFIiImRye6PaDJ99plBFgDEryfFg0HX8eNghE7gh9iv4sIOJNKet
 0ZDJF1d3psCZL3zc3BrIIRlKHL2EyR6cyRNcHbZg+mOgiomgwwHt2YubH1/WVT8Vl+9Y
 rAPw==
X-Forwarded-Encrypted: i=1;
 AL+hErH/YuQUB5KD54uNnxDpLksVTBemftfwoLJlolwRkTkP+Wx3/9glJrrW1Ydfra96RdQpn0Qtv5CPZ6Lf@nongnu.org
X-Gm-Message-State: AB4q+uFgMAbeMJu3IqgrO7t6QqR9oYkRxoZqZPMXwfP0OlObtqNz2sPb
 KnFZHJDL1EbW7wJ7sR6hd9vnobVffgo0dsXRBYQC3oqeNEot2HAdzcsR7hl1GBu8E78=
X-Gm-Gg: AZFdTZc6mOlw2hqGcwFzpwZHBDXeaUyoV2k2zfZVJEpZp79BY0oq29tW2tGAy5z5pH0
 kL+ToWsjvTs4ZmUD0lzgsdbHPI5q22FxFG/YRLg4xsHwlKJW0HDwyKn65ffb0bWAAYZJ3qziCCS
 ++zRGb/4mjJfa8iMaWxw7bPWuRzPtLH/dF32aO/8SpYi7tw0Mf40cWtUpCfdt713RATjXVgs8SD
 GIoaHLjCXoPY2zILLI67vdgLNoQhN+pDCs78v8Kl0Y4n8MR7nJ1KpFdJy7kpfzbuvtH/D4ef4Kk
 coN5Ys+6dCJnlVI3K5lq6Fwc59dbHyCtB8fnMGiXiLsNAPfAvcBxVM9RX5lBZSVXEQ7qb4T3mGz
 w70M1wfsq4zsNfUa4UJh7kuehy5LC9Rkl7cjiWbr/IDfEs2vcss6zal14o1NhdnPScr5s+0GgvJ
 u0A3EyKX+5LR8CPJ41/lLKzU78PWXCWm8Al4qcYQfObSo2RlYYHO/EiVbGgSY18/BtiOjfBRLSi
 srQ2uWBeIlsOc8wdcVc87dW+DxtAx/cD58VuYgg6221r4z01EIUy3fHhuBFoK7QZxX98gFuEnhx
 gDDEeJt9ZGTr4EyH6gXNMHvrF89jzX2b6/7RtMiX/yDrSoYGyTa1VTaiaZob2we1uA==
X-Received: by 2002:a05:6a21:918f:b0:430:f67:f72b with SMTP id
 adf61e73a8af0-430dca37bd0mr22258458637.21.1798576668223; 
 Tue, 29 Dec 2026 12:37:48 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d34fc6csm22411319a12.23.2026.12.29.12.37.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 12:37:47 -0800 (PST)
Message-ID: <ad4a67d3-c0a2-4c40-bdfb-832908dd279c@linaro.org>
Date: Wed, 30 Dec 2026 07:37:42 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] linux-user: Fix msgrcv() testcase on sparc
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, TAKANO Mitsuhiro <takano32@gmail.com>,
 Michael Tokarev <mjt@tls.msk.ru>, =?UTF-8?Q?Alex_Benn=C3=A9e?=
 <alex.bennee@linaro.org>
References: <20261229202155.43835-2-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261229202155.43835-2-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x533.google.com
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 07:21, Helge Deller wrote:
> From: Helge Deller <deller@gmx.de>
> 
> On sparc msgrcv() calls the ipc() syscall with a very special encoding
> of the parameters. See the sparc_ipc() function in kernel for details.
> This patch fixes the testcase introduced by commit e7ac9cf0354b
> ("linux-user: do not write mtype when msgrcv fails").
> 
> Fixes: e7ac9cf0354b ("linux-user: do not write mtype when msgrcv fails")
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: Richard Henderson <richard.henderson@linaro.org>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Michael Tokarev <mjt@tls.msk.ru>
> Cc: Alex Bennée <alex.bennee@linaro.org>
> ---
> v2: changed casts
> 
>   linux-user/syscall.c | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/linux-user/syscall.c b/linux-user/syscall.c
> index 2308163d78..4345cdcb1e 100644
> --- a/linux-user/syscall.c
> +++ b/linux-user/syscall.c
> @@ -4676,7 +4676,12 @@ static abi_long do_ipc(CPUArchState *cpu_env,
>                       break;
>                   }
>   
> +#if defined(TARGET_SPARC)
> +                /* sparc is special, see sparc_ipc() in kernel */
> +                ret = do_msgrcv(first, (uintptr_t) tmp, second, fifth, third);
> +#else
>                   ret = do_msgrcv(first, tswapal(tmp->msgp), second, tswapal(tmp->msgtyp), third);
> +#endif
>   
>                   unlock_user_struct(tmp, ptr, 0);
>                   break;

(1) TARGET_SPARC64
(2) Pass ptr, not (uintptr_t) tmp.
(3) Don't do all of the other locking/unlocking of tmp.


r~

