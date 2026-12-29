Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B05606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 21:35:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SUJsxHUp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xieqO-0006Jb-Fr; Tue, 29 Dec 2026 16:34:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xieq4-0006HZ-1g
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:34:36 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xieq2-00050k-5a
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 16:34:35 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-38adbe81e8dso8052831eec.1
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 13:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798580072; x=1799184872; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5C7xcb79RBhyVpqymNuSgLTFJ33BgGLpjhnVg3AByQ8=;
 b=SUJsxHUpsTIq2VPeDWfANFfR5HAYsU6kKUOdFLt8D2PuM/+FffBfooqvnYxHMMrPwE
 9wlkvrF3nZTc48TcJpyu5xJ1VQPWRKLKEYXsw8kppvBTzqGgpDUBEI0RrqI3x+5G8EhI
 XBA+UoZdUor8sxgr68MlGRV+neS/auFzEs1eJ8aJy535/StMDKH/Gr1gMC2gaMDUvi04
 t4V837wGLGKsH8RsDoTfAnDiRJHHY4FHyoTV8mKvhyaHtQk4o4FA2IyZU8NdWWW68osB
 /hVqAfbt0pflvhPQYoD6PCQV48vsFKfIMjVopHzZaHbSW9MTauep3vC9MlrMDCIm1IEP
 FKDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798580072; x=1799184872;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=5C7xcb79RBhyVpqymNuSgLTFJ33BgGLpjhnVg3AByQ8=;
 b=WPGkmJ1u35HhGmCvsIHvM45NFJLyUl+Rkc07fm8r6YuqPJIwVnSMJuu/g8VJ8Ks88g
 VMsH5YCuhRdQFgbFLSBov9sYCY2hsArmCAjt6XINDhQ8lw6jJvDaVEVIImFOu5P1NVTg
 ryrVhsTbmyemPV4jo+XPcJrTnRh7b1PxxpiO9JN3o273JkupbGsfSr2LZOsizCA3dlcM
 x2HCzLqOuEfrC9xi+98Hto+FvsEQ/A3SpUFuTU3J7g22qaPqFe27bJFux4YOo6+gmol2
 +RtJK9VbG2z1gIllZXbiBgWZg7NolnUOvjYuUsH76S3Io3QExrBLhirlazlIdIS3KFKU
 vzyA==
X-Forwarded-Encrypted: i=1;
 AL+hErEVduwNOdjRpaGpQYcgRhBVOsGtKFS8SsZQ7d1QPvk9MZS08Y6eXH36cjPrPEIuqj5iKqep5m+xYCTJ@nongnu.org
X-Gm-Message-State: AB4q+uFyxshj6ihy1gP9QNq88ghoGifegcsQZhgVm1HK1R4jq1KJv6AQ
 ubs4Di3m74Ck3mirYCayJEspVaPy6e18rnOFccFJhUTSqaAiq2XuI0ZjmM5E7Ec8ne8MKEWvl+l
 DA5RG57I=
X-Gm-Gg: AZFdTZc80AJXt5GeAPsxsIXYX4sqVukhAROaFu7yY/oqxzR2Kr8M+GxpN5Oh2aLv9/g
 nOlk4VeAkKIb38XizZUe8vkE86t6TbYgyey5g08pd7sdmhlkM/ub3v+ditG1wKGN3fQPw4yMYYP
 FboTQpJjqdvqzp3lBYKJ9XWokNF/lTs8GAnwfqTTSG1mdnGHL0/cRbNYUgknZ8u3kkH15aXE/ae
 +M4qApuPuMOST7BDSHwI2uX0RFGvS9EM21eSMHuR6aQlRMjIb33djNCkI3mWjga9XMhu34E6RRn
 3GxmiJ7ZW/Nf25ZNnxKHqhKjjc7Wx/I8dBIJIsGyqJb39ycHI0A0mUygiU4Ce85fKBWwTxzLaXb
 2nhd6cqiN+uq6ibPnclu58Of86NgMr6hmZnN+VBT6VZo0D9gA6fVEjRlzvWCYmsblJzs0Hjv6vN
 1nffFFXpvlKScNIjXP8vCr1+bEqRPx4Xtuxseh6hk0BvZVW/c2ZJF9spcwrC4vvyALWFy5cmYWI
 rQy02HFdYAmJQjY6RY34cHp08ZKCYSF/d888+95RabvtRQpzd+ZSDZsScSz2bh8vbjD4nRy6T6Q
 GtWBvL9QW1AS2iTxv51D+Md9dTqWk5WKpc1gxEumf2zFnm470ds3Xb/HA0XyLqJjHA==
X-Received: by 2002:a05:7300:80d6:b0:387:43db:4d6 with SMTP id
 5a478bee46e88-38b18345ef5mr39970767eec.5.1798580071935; 
 Tue, 29 Dec 2026 13:34:31 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d217346eesm53342369eec.2.2026.12.29.13.34.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 13:34:30 -0800 (PST)
Message-ID: <d1636c1d-b27a-4fc9-848b-7ed24a8b2b49@linaro.org>
Date: Wed, 30 Dec 2026 08:34:25 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 000/159] Misc HW patches for 2026-12-29
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>,
 qemu-devel@nongnu.org
References: <20261229145532.53540-1-philmd@mailo.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261229145532.53540-1-philmd@mailo.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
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

On 12/30/26 01:52, Philippe Mathieu-Daudé wrote:
> From: Philippe Mathieu-Daudé<philmd@oss.qualcomm.com>
> 
> The following changes since commit d8d713c81edf8f2392b8010c1802ef478d6ac118:
> 
>    Merge tag 'virtio-snd-reject-pr1' ofhttps://gitlab.com/epilys/qemu into staging (2026-12-29 07:36:19 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/philmd/qemu.git tags/hw-misc-20261229
> 
> for you to fetch changes up to 37b28f667160d462d15eacd998e97867ef51b566:
> 
>    hw/pci/pcie_host: Make pcie_host_mmcfg_map/unmap() static (2026-12-29 15:51:36 +0100)
> 
> ----------------------------------------------------------------
> Misc HW patches
> 
> - Remove the deprecated s390-ccw-virtio-5.1 and 5.2 machines
> - Add the 12.0 compat machines
> - Convert many devices from legacy reset to the Resettable interface,
>    and drop the empty tricore_testdevice reset handler
> - Give DMA controllers their own AddressSpace instead of using
>    address_space_memory, most of them through a mandatory link property
> - Fix i8257 transfers in address decrement mode
> - Fix m25p80 write enable latch, page sizes, page program wrapping and
>    erase alignment, and add qtests
> - Fix lsi53c895a software reset, DFIFO, SFBR, GP timer and selection
>    time-out, and add qtests
> - Give DesignWare I2C buses unique names and implement Rx FIFO Not-Empty
> - Fix a stack overflow in qdev_get_fw_dev_path()
> - Remove the dead xen_set_dynamic_sysbus()
> - Make pcie_host_mmcfg_map/unmap() static

Applied, thanks.

r~

