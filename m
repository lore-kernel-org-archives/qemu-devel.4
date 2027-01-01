Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B90E606A31F
	for <qemu-devel@archiver.kernel.org>; Fri,  1 Jan 2027 23:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=T6MVZhq3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjlw9-0000sg-Lw; Fri, 01 Jan 2027 18:21:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjlw7-0000sI-1E
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 18:21:27 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjlw4-0004o4-FO
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 18:21:26 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38431138772so10661497eec.1
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 15:21:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798845682; x=1799450482;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=+/jr/8iKwwwapmPClzb5BWKPRKqd2c8YTVusKkbtGLs=;
 b=T6MVZhq3fRVorQY8BrQxA/L26Hnst2/Kd74x96SqsOFSuS1qJYf9YxuU70np/iGUIi
 C79YZAfDdUmZLe16BMsNj7WBWMjPWDsv7uJdB+i9eASuKpvWcLB3LWFQt47LA957aaUS
 hVbmlB521YqCpc1V63cxSP61fCQWJiJI4h5vAkx+3VGNJOOgktoTaYhS3RfAwYTNtiLw
 g6tvMN7XUZk2+MYjZSIcV6vccFkxBDTWd2K0smSCjS25hEA0qId7yUOoXwQKCB6QGo1O
 TESKMpINvdZedHWrE0le/iLLRLAnw3yDR9I4ysn9vvZ9za6PVHNAPiHoD36yTYu99bCH
 3Tbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798845682; x=1799450482;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=+/jr/8iKwwwapmPClzb5BWKPRKqd2c8YTVusKkbtGLs=;
 b=mGRL5GvRW5s5Tzaoav2sObUj0IUGZ36Fvti7RCeiPB0WSqr3KV+Ss1AkKaXHhlEtkT
 7h35PYa4crJBA7l/CdECx0HpOMFUbHhVAZQD2HoMHavW6VwW4LMFkPTTIe8wHMWuE0rl
 d8mgsGzxTDyozO4ZROMC10vjuap2YaBgyg+10Bn2VRah8D7AdYg8VFCP3SDJyRjl10o2
 enGIV5DujpoaoXtBC7ne44dLpi1fgf/CzVx2jtgndkcUWqovZmzZMfr9h3SUD/6xukAg
 r2h9Z7C5SPcq44vKZWhKwY8ltVoxRlKe9rU5ykFEt+34ZyGeE6REIIEmz2Ghi4nXIJeb
 FgTg==
X-Forwarded-Encrypted: i=1;
 AL+hErEdLhZ7TuRY5hb1Qmph3ASvVFQrDWRN69djz44f9v1fHMFzDONq6v2ZT5IvARVyEnm/WzmwHo/Y5um2@nongnu.org
X-Gm-Message-State: AB4q+uGfhzyBsB4aBSrhAFa1w21VnBhGjChHJGc0OHhv7ain6T+ViNZ2
 W6hqCMpT10m/6QRaxsh4/X6gf7tFE+RdnF3XYYlKgkCdwVtyfVlwuUemkgA83m2PjOg=
X-Gm-Gg: AZFdTZeCUHlLimW3f+rC3smxb1xmO59V/a5qGgt0F8LwrSe1DSNrQocmt7o9Q5cwCgn
 cOIRsKFqaKpEF2gPI8/pWll9pAEiYNBlnPdrBJgCaUx+F23gu9EFd7MOrtsG4FaQ/dd53rHG3Gu
 t7hZ94fsFJxtRyoCYWgNl027LqeJkW29NQrcnEtxYdvgc2o5zPtoe4sk/JoQKdcT6dfElgjlTTL
 xd4FJKEOnMdcO1IssAdvY2w5/NuJ1ER4n9YI2klpF8hUSk5tB2GzcipyD5qCnioF1pm8kuxiy3E
 Zfai0hf4GKUGjxYT1vHK46hLYEKIK2zLDw43oIEisTvtbsosZmAKiWasX28UMHBrimBNKJfEV1Z
 In2SoX/KRpQPwzcQRQyqQgg5LwnXwDqUhkU3KDmUyMYnBPXDfpqPppEeDlgEcX3R0YCKHe9Q9OF
 1O/HOJ8X+GqoRLQeJMATjs5w49/0AXMRMN33a6axC7cZ7EZv+rm2ftWGrgJUEXL0LtITGDRAI0r
 zXcKWxh/RzeuSGwZLaIibzpBS85hJ18fhcp8XQl5R5jQF+kPdKusmVc/17D0L5rP8DlAHumg97o
 tXDY+mu8zWb96i3NXxiPdDKRC1H4StMQCSEcp6Ba6BOD9A2JtNi1Z/UYnoccsfX1REfBluUF/If
 gpZjNrxcjekm5HQ==
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id
 5a478bee46e88-38b181e7639mr47969930eec.4.1798845681881; 
 Fri, 01 Jan 2027 15:21:21 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d267a474csm86738838eec.22.2027.01.01.15.21.19
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 01 Jan 2027 15:21:21 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
X-Google-Original-From: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <5ebade83-2846-40d5-a881-a484c4e3c6c9@linaro.org>
Date: Sat, 2 Jan 2027 10:21:16 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/s390x: Fix CSST with a one-byte store
To: Quintin Kong <quintin.kong@foxmail.com>, qemu-devel@nongnu.org,
 qemu-s390x@nongnu.org
References: <tencent_7BDE74E0385708AE9C67D0F8F6EAAC1E680A@qq.com>
Content-Language: en-US
In-Reply-To: <tencent_7BDE74E0385708AE9C67D0F8F6EAAC1E680A@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.com; helo=mail-dy1-x132a.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 10:48, Quintin Kong wrote:
> CSST with store characteristic 0 stores one byte. This is a valid form of
> the instruction, but QEMU crashes with an assertion failure, because its
> runtime alignment check does not handle this case.
> 
> do_csst() uses extract32() to take the lowest sc bits of the address and
> tests whether they are 0. For one byte, sc is 0, and extract32() does not
> accept a length of 0. So the assertion fails, although the address is
> fine.
> 
> Calculate the same thing with a mask. For one byte, the mask is 0, so the
> result is always 0. Extend the test to stores of 1, 2, 4 and 8 bytes.
> 
> Fixes: dc95b31dac65 ("target/s390x: fix CSST decoding and runtime alignment check")
> AI-used-for: code(partial), tests
> Signed-off-by: Quintin Kong<quintin.kong@foxmail.com>
> 
> ---
>   target/s390x/tcg/mem_helper.c |  2 +-
>   tests/tcg/s390x/csst.c        | 22 ++++++++++++++++++----
>   2 files changed, 19 insertions(+), 5 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

