Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFCA606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cVKd4JFs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfuvM-0004tE-2t; Tue, 22 Dec 2026 03:08:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfuvJ-0004su-Ta
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:08:41 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfuvI-0001wx-3M
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 03:08:41 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cc751eddf25so349990a12.3
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 00:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797926918; x=1798531718; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YfVIc+HhPlXq0bRqih2/gLTtFS/jVnFhNCDuW33BI8E=;
 b=cVKd4JFsindFBvx2/lGyjIiKNWQlYDvRpj1kHTqX2PvbtsDqrjq6cjyp/8sdR7D5Ii
 uVmTjJNbS4kQszSe2hpEHmVptJav8rManIyg7kzWxiHe0zeHf6xIse6tmcoXKdFyzUjM
 s8bOCVeUIxxZ6+oVj13/i1EE+socw+SNudA8A+yJ4yf7YSaaCNYjN4iA2usDz/SBkskt
 bJoc8hpGBLiLOPZo+GPfwT5Q/bYqQqmJ9qRET1j+6v/qpi4BtPVMdEorpwf9livNruo7
 ZEzGJmUFuXN/rXkQ9YVK7VhdlyX1RuxXvWUf+/0Tgltb/aShl2fg73oJzs8ON2Spp8ov
 updQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797926918; x=1798531718;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YfVIc+HhPlXq0bRqih2/gLTtFS/jVnFhNCDuW33BI8E=;
 b=pN8iM/ntknkf+0SH6FskE4xy83NpR0rDMq6/nC32ZkTWkUcQnG3T8OQflwDz767s3E
 b0ba6Le0njMuyFkzaIvHb835I0QGMTRfcKZrZVpOAZGsZnLJsounBbaNFe+PQbE/Drle
 z5NMnQBusxOX4Zo6e7CzVeW01mpOTtn7R/mDi8NyVxwFPUxIthA6d6y6BQwtmd/nJjNQ
 JJ3qCF8mrDKo2aroHiMdDhs2q00VZUzqMRTaD38E9ufaUjlTNa6jn4OFAd8lNrk0wmFn
 nTCyXY/XF6gtuttIZFWYL6HImz7UAzo8Th3yVZWTMTAUp20zTM6zAW1zky486B2o/wfQ
 nBXA==
X-Forwarded-Encrypted: i=1;
 AL+hErG/I5Qsqm7WCFms2W5ey9YKp6MwSc9QDjUnNDawsAVGSnNB4xLBR158+wqhCPa8/p1tNDpNsi9/7b5B@nongnu.org
X-Gm-Message-State: AB4q+uHzcJm104DAadBxMT+0vw47HLDhQsTlhctkRcUP7AzTLO7pMvLE
 kA/tKNpcQMSiUGQqPWgR1RZdF+3v0YQIKgIR9aybrlCy8C72vfF8p0mXeiE5K4vTzRY=
X-Gm-Gg: AZFdTZcc7MTAxWX1xer3usG811sICtV7U/uxDS40yE/O5ZlKsYo9/wiEIBsLdiW4e2E
 hjuH6Gbmgn6YANqbum2HGzWH2S6QbFJKHFGzUTXvODynFB29QdBCm5sZ9ZubpyLOb/dfT2u+aGZ
 MK0VUC8KuXfMij/qBxlrYFx6Q4O6BPei3RWfy2E/MDK7QpWZl3eLBfqwKzY+8/9n6VOVb8+t8/H
 piKgy1MQcQ4R0PyRQ6b8X0+QAFOQApCYq7ltE5f9sdyeL9g9/xD1GI8MKvb0B31fLl3JP7Aybkq
 BdgrAnL9SpfM5dMhcVl9E/gYFxQZsrKFumIZt3L61TlwIecjUa21mWYLaai9Cj2h/SsSLBSdzri
 ukwZBnQNj1ljFUfkY16oPuPRr4IUIa+FsHtUkXIz/2xFkWWuiorGMeO+oBEoNpALZIE97dxHB9f
 XE0gylq9TpBYysMkCQSVCxz0YNZ5P7ZJ2nktHTeF1Hy3AALtvCNcu2xJFNOFcI2yWpjd+9QMetO
 dzVygF+L9qqPfR523CjVTz/J9P7BQONfbd2pqduOJaO6jwFolFDHMXOLKIEmdwvJGdDUYgPqBhU
 lVn0xlVH/7yr4nxeoe44rEgp6ZZf2WxWigpha6viVBJkyegheerSdFk8t0isgcItpcMmnrKwTWh
 rPyKhiB+AlU/xevI=
X-Received: by 2002:a17:90b:384e:b0:3bb:c2b3:2f7 with SMTP id
 98e67ed59e1d1-3bbc2b30314mr1010224a91.3.1797926917901; 
 Tue, 22 Dec 2026 00:08:37 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb815599a7sm9438091a91.5.2026.12.22.00.08.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 00:08:37 -0800 (PST)
Message-ID: <9e18ab32-a785-477d-9a2f-77d87c8f9989@linaro.org>
Date: Tue, 22 Dec 2026 19:08:32 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] target/i386: emulate: fix translate_res_to_error_code
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Phil Dennis-Jordan <phil@philjordan.eu>,
 Roman Bolshakov <rbolshakov@ddn.com>, Wei Liu <wei.liu@kernel.org>
References: <20261222074500.84259-1-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261222074500.84259-1-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x529.google.com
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

On 12/22/26 18:45, Mohamed Mediouni wrote:
> MMUTranslateResult is an enum of consecutive values, not a set
> of bitmasks.
> ---
>   target/i386/emulate/x86_mmu.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/target/i386/emulate/x86_mmu.c b/target/i386/emulate/x86_mmu.c
> index 8d4371467f..26de056aee 100644
> --- a/target/i386/emulate/x86_mmu.c
> +++ b/target/i386/emulate/x86_mmu.c
> @@ -244,13 +244,13 @@ static int translate_res_to_error_code(MMUTranslateResult res, bool is_write, bo
>       if (is_user) {
>           error_code |= PG_ERROR_U_MASK;
>       }
> -    if (!(res & MMU_TRANSLATE_PAGE_NOT_MAPPED)) {
> +    if (res != MMU_TRANSLATE_PAGE_NOT_MAPPED) {
>           error_code |= PG_ERROR_P_MASK;
>       }
>       if (is_write) {
>           error_code |= PG_ERROR_W_MASK;
>       }
> -    if (res & MMU_TRANSLATE_INVALID_PT_FLAGS) {
> +    if (res == MMU_TRANSLATE_INVALID_PT_FLAGS) {
>           error_code |= PG_ERROR_RSVD_MASK;
>       }
>       return error_code;

switch statement on the enum?
Is this really handling MMU_TRANSLATE_GPA_* correctly?


r~

