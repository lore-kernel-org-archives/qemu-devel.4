Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871B3606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ro2KpNXb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xidOZ-0008Dj-3D; Tue, 29 Dec 2026 15:02:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xidO2-00086l-N9
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:01:41 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xidO0-0006K8-HK
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 15:01:33 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-ce14e1622d4so2712877a12.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 12:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798574491; x=1799179291; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=C5zARr7nkxzvWDuzBW/h6mdkPSEPGBvq4b0RihYM2P8=;
 b=Ro2KpNXbRAFoYYFNUJly6R9gUUoI1wf9CTCX4PiMVmRP+Y9f39Y4AK1LFgHt/1QD9X
 esR02/Kbxl6qhdggMI9ACaXP2cT2cITGQqebQLzrxY1qTh7EjAoAPkCFlpgxQqhezU3V
 xQ2Xz5EQ7JWM4cc0DJpJET67OTP7Ywvfmd1Yrbhuy3V5sWmOWs8Uo/Qtjm+y4f0gIxsG
 x5V+PUL3Dsg/fXXo0yJwsArYnLGlJ7RLxgkIfDH1D5y17hSF8fmWyx348xZXl1Zz5C2m
 jeI2yNJO7kycQ+/OIPcji0x/VKmklxDnbBpW2h9MbOqF1Ipd/uqRnMwG1kUjNwkJXtge
 DT0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798574491; x=1799179291;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=C5zARr7nkxzvWDuzBW/h6mdkPSEPGBvq4b0RihYM2P8=;
 b=eGPnkyae+50mfVziLspS3Q9Zbqd47PTcROfpKpuVSf8oig5sQxQRcvRogadg2VWI3o
 HdE6bN2VSehQhk5MIXWl96R42ypLlPvdvGWfsQvgwqOz8iGsN7B0UbfCLU4uhYG4bMc7
 r4xW0UNbMfzXvLm39Jg01AtA7Y/TvI++9ou9AZ+52QejRa0NJC+he/PPmImhiMG+QDDN
 B5jUmoJXfJjiKv4XE8Ecgn1xbex0R7WrWV8pWbgxI+v1nABQL9BO/UZGrwSAnM4EV2y9
 M8JIfpTmW5hzUs/yZm55OJjeW0VTUKhOmUxD4UNyDP+fxdY5++mBI/SHlHG4zpwfLE4O
 xFAA==
X-Gm-Message-State: AB4q+uEFbEFLe4QUcU54MdJxwUXsJZdQIhiBxNfIm/IQSpQJW3jHkMVl
 PviyAtEO63DjPsgTit/ydFRuwakPUlWwy169RC+ZUUbolET9xrM5PAvWPMetPKoL8sEwFSsWV9V
 HCyHCnsk=
X-Gm-Gg: AZFdTZdXLQc90YJWfjYJpFUT9PtLh6aX1WmY4aiSMfhTi+IAG3VuNLzoN9TxTVatb+6
 3ceQX/f9dzSLp570sfBVEQ2MEslFLNel2I+IgoihgJADn4aNo4++Px2WFJPI6DZJm9+H2G7DO92
 iaXKyN3DlqLXhQhX5yndwhYXUBcTyWzdpPfb2py9f+2IAdEWqnSoQDpvFaSccuofAv3RGx1NrU0
 ekNP+VR0+zBnUqzk6dGmRP/KJCPNQnoGH6R+fkFapCiSZjF3toRPm37yi76xvhxeR5GBXCN8l7K
 VXDZc54wkPvMXrbpBsDfgkf9s45Q0JhEdrIALDYUgMZ9C/i3As/JGbF9+bmfbQB9KJtYAJ9nTiH
 IaAH3s1M7cT76wz6edGewVkj08q1Ku7K/ck+5Ss4Mp8ZrKz59fosdCS7qLtTKpfZ20In8c+IUlB
 kwzBCUq+6YQingtbUP8PwfvAUVH/m5oHARI8MMIIBbrb5N7h6PprmodbEMLriFFfPS9rUnOU8gl
 9RtztEYsTUTRQNgBFiErQ9/Uu5UiZ1SM5FqfCqNGhlThyriO2vuemdZ+TW8pq08qV8YMMAn/i4n
 +zTt022PgbvoNxr6pxCOdEvjLTqyJsjBRqYeC17iFzkBG3QIky6dqPvyX5yZvLpX4w==
X-Received: by 2002:a17:90b:1a82:b0:3ab:36c4:b4ff with SMTP id
 98e67ed59e1d1-3bbbb4c6810mr19193822a91.24.1798574490448; 
 Tue, 29 Dec 2026 12:01:30 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7415ffd7sm51153878a91.8.2026.12.29.12.01.28
 for <qemu-devel@nongnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 12:01:30 -0800 (PST)
Message-ID: <a1bf0c9c-50d9-4ef8-897f-cdb9bedc0368@linaro.org>
Date: Wed, 30 Dec 2026 07:01:25 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] linux-user: Fix msgrcv() testcase on sparc
To: qemu-devel@nongnu.org
References: <20261229194402.27959-1-deller@kernel.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261229194402.27959-1-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52d.google.com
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

On 12/30/26 06:44, Helge Deller wrote:
> +                ret = do_msgrcv(first, (unsigned long)tmp, (size_t)second, fifth, (int)third);

None of those casts are required.

They should have been abi_*, but that's taken care of by the use of the 
proper types in the function parameters.


r~

