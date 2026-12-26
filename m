Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298C2606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 00:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sxX3pdz3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhFPm-0002kK-TC; Fri, 25 Dec 2026 19:13:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xhFPl-0002k8-3l
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 19:13:37 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xhFPj-0001FW-BU
 for qemu-devel@nongnu.org; Fri, 25 Dec 2026 19:13:36 -0500
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3bbeab7f0c3so1148250a91.1
 for <qemu-devel@nongnu.org>; Fri, 25 Dec 2026 16:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798244013; x=1798848813; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=A/eIsFLJmIcGDCblzHDIK8pyYzbrQqe6q3O8UOe8z5g=;
 b=sxX3pdz3YTy67/2SjxPxSnJpQbsQPP2VkRRIC6HB5tcl7JHTUTo1tgbwdoybARY2ht
 DWdacXaz9c8R5Se8e6Q6L7pd1XCQosK2CDkspTrcIbhd/UCZol4EiRzbHIV7YrhDUdx/
 MWy+nNEQo7tzGKjh3wltkDc/E0c6uL45uZjcDvAnjMVstu2JHcm+VhOVN0YlFy/NAcsr
 JuxfbiObDtvmLnO+wbSlAI1h4IJRAOubaX6PXvdO8OIvf3OWXKTxsha4Qakj664mul4L
 COXiYMbFuNKq9GofOkFt0O1D/WpeL7zqaDXMAyKWHvN4sjg33xIb/RW3wdV3zOA4FBfp
 bPIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798244013; x=1798848813;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=A/eIsFLJmIcGDCblzHDIK8pyYzbrQqe6q3O8UOe8z5g=;
 b=earkHEez4KK/7VcUaPUKck+m/i6df9RaEXRH6KfftvFG9v5N1rvV+tTPbtzlr2uDPy
 BL1OA2KNdbmV6zKrqwFRQ2FrpC7Pw6ey19BwiufMxQNL3sgz37SLXjn1Wbrcv7Uyvbnr
 nYWb5vQB93Ew6Fr6MBkY0e5Q/uMOdE2GJnjDLSeTmXch8Og4cytxqqRduzt1MhUymV3L
 yLw2YKPfyvb/C+G9UBCMsjDUVwj//B2ZcfkiCdmiQZrCt/1Qx0gXYsBYLrQfeKQqctq2
 0q+YifkmZ5pS+X0lXJk7UXAwxsnTn9F8nB0TAq2RhyZW4D7JYH8zDV6rK4B+/D+c0GjP
 w5vQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGQ/HUPxVfcTqux3RtAq3PbFvoENl4zBBsy1MR0wk9k+csH4/T2Feyhr19jGREPoNB4JcYEV1xbbfbI@nongnu.org
X-Gm-Message-State: AB4q+uGBYWB49bATeIA8Tfn1CMHoOTHRVMqitInhGTMMtRnqlyh5kq8E
 fyDIqvMxVjjEmspbrUswQdfkJP+yp98XX6BYyngtCaBRVxRX6qX1t5kpgZJqXuia5v0=
X-Gm-Gg: AZFdTZdm/nxICiuoC6mRY+aT/WRu9RbN1MpVhk6TR9nLel6otS2O8KX/Id7zBVKOjZK
 zH1PP82CSCbLnCphY6XTvPto/agHdduzlnX2/PgCDwuHm0w23aKGWKa9TvN36moD7QeX+EmWVAY
 qzzHDE3gZ+M7LjsYFAVf7OrGAqdnGx/CJYr4o534ncdgBfR2FXAZEVeos7xEUSX/42wDBRU5hrf
 3R/tuk8/Jvog0m4BdL+Hn7cT58S08VesAQz4XrzP+eByqUV8GkqTETJFiTRdBau7VF6+Auw4m46
 DPWOQctOTLP9Cmq/zfa1BEzuiNz5hMC1e5BCbTiZCBZ5cvayvso5Cgh0sneOLbtS44svCBFfq5r
 DUsX3CNCunbNEEpWBX1Ukwhlb4D+bxN79Cx0o43LSdEZfx215HN8WpT6v2YhPTEs35+B5OpBP6O
 wAIYsQPgFOK5JlAE+PcZBu2Nrjv//M00w6AXg0GuCQxpZxIOJ5prR4JcPLB4ZzUpKa3rDOo70EG
 grhn80qaQ4bQieFGcuXIPEZRJWBJl9iu/Ra6nzUFGGryRSrf9rVtMW1n1aMfjkK06MdMM9J1agh
 iCmVmfathLwLtLNEIxoIf4uybmjW5CUIyzTH5cQTD87BeYaarjCpcx/DI+sf8KDEsDDVYT0wnEv
 jk8D4Arl/3apLng==
X-Received: by 2002:a17:90b:3f87:b0:3a0:d7f2:5a58 with SMTP id
 98e67ed59e1d1-3bbbaead430mr7564010a91.3.1798244013375; 
 Fri, 25 Dec 2026 16:13:33 -0800 (PST)
Received: from [10.192.128.227] (27-32-214-46.tpgi.com.au. [27.32.214.46])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f715e8eae9sm125809125ad.58.2026.12.25.16.13.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 25 Dec 2026 16:13:32 -0800 (PST)
Message-ID: <bc081e89-4f84-4549-9c0c-c1c49e23a367@linaro.org>
Date: Sat, 26 Dec 2026 11:13:27 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/3] IDE patches
To: "Denis V. Lunev" <den@openvz.org>, qemu-devel@nongnu.org
References: <20261223165032.2946860-1-den@openvz.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261223165032.2946860-1-den@openvz.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102e.google.com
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/24/26 03:50, Denis V. Lunev wrote:
> The following changes since commit 096b0687e608d8b29fb16768af27c46bb4a44da1:
> 
>    Merge tag 'pull-riscv-to-apply-20261222' ofhttps://github.com/alistair23/qemu into staging (2026-12-22 18:48:38 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/dlunev/qemu.git tags/pull-ide-2026-12-23
> 
> for you to fetch changes up to 0db80653c221ef69a9dfef32ff6dce5230ca5dfc:
> 
>    ahci: Check Bus Master before starting DMA/FIS engines (2026-12-23 17:32:22 +0100)
> 
> ----------------------------------------------------------------
> IDE patches
> 
> - fix two crashes on a division by zero in ATAPI PIO reads, both 11.2
>    regressions: one after a migration in the middle of a read, one after
>    a reset with a read in flight
> - do not start the AHCI engines after migration while PCI bus mastering
>    is disabled, which corrupted guest memory or failed the migration
> 
> Signed-off-by: Denis V. Lunev<den@openvz.org>
> CC: Richard Henderson<richard.henderson@linaro.org>

Applied, thanks.

r~

