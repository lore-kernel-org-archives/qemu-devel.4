Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66384606A31F
	for <qemu-devel@archiver.kernel.org>; Wed, 30 Dec 2026 05:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Xs20EKdz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xilmb-0006OV-4m; Tue, 29 Dec 2026 23:59:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xilmY-0006OM-Hg
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 23:59:26 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xilmW-0007vJ-Sw
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 23:59:26 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f843a0e381so8648525ad.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 20:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798606762; x=1799211562; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=IctyzRsiehvamUrLGltAP7X3rTQYNe6i1yPaATVHDb8=;
 b=Xs20EKdzQddHKdVh1HhO9HV/sZlUjq7LcOW/NAAdg1d13XNpmeWtVgaDSN68Tlndi4
 nv++jHXbJQOUJTPJBfZnOT7wceikQmwBInsuD6VuOgOQLx15WHJZlsiO3x3HXrg8py9D
 Fg+dckW8PaXr0ESSv765cv1NIDTaSfmGAtnFrO7/vPXd5NfxmJBE9TgtzQOo/eDxkO3z
 qv5RkWn1QYIKNRm1g1G8v6gQOpCw/0U10RQO65Gd0Jc3sAgeg9qDBemqcI7+FxGywTPp
 VwWAop4Ro2LBKB6IiaaGrGn5gLGiw+2Z5JG7/OZed3hGBwvmX47dHv287doZ7fSgZ5dM
 xYIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798606762; x=1799211562;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IctyzRsiehvamUrLGltAP7X3rTQYNe6i1yPaATVHDb8=;
 b=zZSDvugSnKMdTljFOYOS+dvHcmR6AriFSW1C/GZLS67tgyZB1Wum1UJOOrk0ltcOK/
 h/cqsZztgq8ddrc54ypRuS1Icb2aiAkV2cBt4gmn+WXZZ4mSs/i8jWd67JUwzgZ82Xgo
 MeBqaNouOWoGMTQzn/XPSgPor2Gdmm0o596n2nL7H8i7fTczVTrMs02lnQtXk4rsro+P
 ypO/3iSivZ84pki4lnwqhJ8jVJwUmnDiqx7hMITlSyemLkU/Jsua82kgbWmjYbwuDZbw
 LXwYkwGrbVSDb+wTCX9B5ArHc8I8KuuBWvJMkfi7B/w+QJ3T4PVPa3/eivZ2siSRDg60
 k7TQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEVgFgmh4wkCARXOZAzdHJoWUiBhevIXLokfujysjHKBtS9qkyl4L+XSkofBLUzIgrSFJNMHaUG/dWB@nongnu.org
X-Gm-Message-State: AB4q+uFYg5sCe7g5bUZKVKmeHH3qoG2IsdFxXdBaFdZUR/+EDkT6/Jx/
 Klju52lMLKuSl5+e5kHFIpkbS/ADfZvP9zVk/MO5wRkQJ/tMGS/CofiEnE1SWw7AtJs=
X-Gm-Gg: AZFdTZc77BUCvUB6dWM6wF7p+9Xbey6q3mPFrxIvAHJ/PN+HbDiRLlDex+Pyz3cRN48
 ikYBxWZKMcvwShd61fs7UVT0y6EYstyI4GOF6tG5+5YteI2kSVN5ZINXqF4gxGjItxpILhjwTYH
 00VKALyI60lf4cKJgpx7zX95PgZrFQWD7LvDBRAoK+zSEHS+jDwJy9zNLeypVkkuDjyGieFQBL+
 UEibKA7X1/4zXgrIugpeDZuQQWxoO1g+AZ9mHLG/H9jdPtrPQJnlu0My9kIW/dZGgnJSiWVYhgR
 EQeplWIN4gdu/5cUGvkmjY8PcqwM3S409DYWSFxp8lk57G9f02yg8FODGnsVkhYy1WlHMuAOO69
 gGSLujkTArVOdjOEVrOm6oWfRSpYjDW7tD6Jb+P8Z3iURjnqOd0XlK5dcX2mmNsOF4Zzu3t5X2x
 SQhxLRL1+lJezkGEW91Nwncl4oNU0BLDn4eIcJVU+09pGRSxTlzeRxSej7Q5AFbwKYLd9SePSvx
 ULbsKSZ4ley+SKI4f1gY0SxAgtgqoC84pKijqpSOJXN2VJFvrJm3qq3l+I064wwBpCEc6reAuqd
 hE1qV314g5ImKdR/b1R2xhbwjMEWHZgX3yjf+D9r+ihyHuoF+wt9kObrb5gliN7OP2YmOw==
X-Received: by 2002:a17:903:1a4e:b0:2ed:146c:cbbb with SMTP id
 d9443c01a7336-2f77210dd0bmr208344425ad.17.1798606761557; 
 Tue, 29 Dec 2026 20:59:21 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f598647f55sm211449035ad.72.2026.12.29.20.59.18
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 20:59:21 -0800 (PST)
Message-ID: <6517fe43-9c35-461a-88a8-d3b33e4a8e2c@linaro.org>
Date: Wed, 30 Dec 2026 15:59:14 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] linux-user: Fix msgrcv() testcase on sparc
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, TAKANO Mitsuhiro <takano32@gmail.com>,
 Michael Tokarev <mjt@tls.msk.ru>, =?UTF-8?Q?Alex_Benn=C3=A9e?=
 <alex.bennee@linaro.org>
References: <20261229215808.52295-1-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261229215808.52295-1-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x62b.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 08:51, Helge Deller wrote:
> From: Helge Deller<deller@gmx.de>
> 
> On sparc msgrcv() calls the ipc() syscall with a very special encoding
> of the parameters. See the sparc_ipc() function in kernel for details.
> This patch fixes the testcase introduced by commit e7ac9cf0354b
> ("linux-user: do not write mtype when msgrcv fails").
> 
> Fixes: e7ac9cf0354b ("linux-user: do not write mtype when msgrcv fails")
> Signed-off-by: Helge Deller<deller@gmx.de>
> Cc: TAKANO Mitsuhiro<takano32@gmail.com>
> Cc: Michael Tokarev<mjt@tls.msk.ru>
> Cc: Alex Bennée<alex.bennee@linaro.org>
> ---
> based on feedback from Richard Henderson:
> v3: rearranged code, avoid casts, depend on SPARC64
> v2: changed casts

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

