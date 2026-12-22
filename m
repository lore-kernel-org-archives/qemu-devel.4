Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 938AE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 05:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2xNFdS8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfsKk-00041H-37; Tue, 22 Dec 2026 00:22:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xfsKi-00040s-TX
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 00:22:44 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <wxchen0913@gmail.com>)
 id 1xfsKh-0004LI-DN
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 00:22:44 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso490406a91.1
 for <qemu-devel@nongnu.org>; Mon, 21 Dec 2026 21:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797916961; x=1798521761; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SdulX2ipm75slP4lpv9gUrPMIk1m2ua8SlmOM5sSYJQ=;
 b=m2xNFdS8ZkZyw9arZ3ZbU4a+rRrqk/MzsWuTs3iuD0yWJ1i96NHnVusJJCPfXDLME9
 OvNZmk3wVEp3zE97fExIhw6EX6S1jATVbsfVDoHDf6LHUmr6Bkyoui0xcQyXWJar1Ccx
 MPgDt+/+MYpW666x5dKEv3E2NW3HpC5S428URMgjOhWYImf2lMSSrf1atKdpSGHEbjEk
 Y1WLNid/L40LwWLp/yFAtM7HqVzLLlUyWkp0yehBEEUy9Aa184yYrMRO1+q7wxtz+MMl
 7T7TIfu/PQz5pkl4v0venoWkBpbc2DEgnMxCxm7TQmeIzbIu3/Vs+KxfpW44MNK35XpH
 rIVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797916961; x=1798521761;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SdulX2ipm75slP4lpv9gUrPMIk1m2ua8SlmOM5sSYJQ=;
 b=sgsLq5d0XmkHXGJaxV1AoOUFH071RbtXqPJf9WjIH24Qoz3kkYiMD54JZogYP/s+zp
 ZwML0958fEBxK8f8gbAmF3qK//3OoLwnyP3t0id/WfWeJQBpStThy3VC+kDLoL3YPjhB
 /00Vc0P3+PYEjTAarz2nBWxdvyAe7yHVt5OlOVfaCRWhiNIJk+qRdVVlA7Wt3hWcLzv9
 BbeDDWdHJBolG1N5QdvkplWNZ/rm0VvKjpj4XkxZxQDaOMv5J3XUN0Rw7avZpzdg0eiU
 RK4ECVFCweAZ7mPCaLiYo8MFldL1+bvQkCIhuWoqF4DeW5FBBAFxIt42Eehv9264TE9P
 pnSg==
X-Forwarded-Encrypted: i=1;
 AL+hErF4esBdsX4IfM5x6HmmYVMvczFduBiFVN5B2kAPDTp+h21wdfkXUbGmjLFMiMoJaOgQa/MSTWwnBcF7@nongnu.org
X-Gm-Message-State: AB4q+uFa/lXaztwLCHqJlJp0IwQRD+IzpOkbSqbfJrQbFTKuDcEX0cqE
 U9G1cQ4sbnEXR5HCLzr84qKjSY7dBvjFEBwqu79gPiFjlYq1KGDmGqER
X-Gm-Gg: AZFdTZeMQrz6QYzSuR1AUy0ydXpz7w7OUesAzR7O6Oah5PmGmrMGHIdYFJ7w77B4yud
 rTsKLBx9x4mBgzG7FY5758cnXZ2l93dzS0laSEBV0yxHagWbs5W2PRzKFm5d23J51So48af2NKo
 2WDeqA7mnR49TQ1vkiVJNJ2kPP4Bc0a8fRijbqUplYceSEye8iVlZO/lrkrDCyfBf65GXL9uhc7
 uY/MHw4M/DU5opjczvpIK9PqeUt+ObeL4+A1DTYHpN8ZX0e3Lai7z7cczvq0nM4OrQPQsJrFR2+
 KlN2gB36ObYg3vbQoGWVeBIZL5zKo5Mp0EUCaRLITwxkJScM+FETczbzds2JGk2ioPV1FyAa7N+
 Urvv6u0rIiI523hGCOrNOptRciiPzAr0ewqyoTVe9SPTnAY4PLl3fvHTzjyZC1I65N//sa/PU7V
 vziZKrUd6cbfOrh15vTE9+Nmjl1f9kWCz949BOnNow37mYCsAF2NoBEaEOFAIvghorq6kVHLK33
 OfWQPFnAitsSOmIGIa44n1l9NNA23x15InTzu172bPzyTAlSRvMck6bWJh/Wbg4UAqzAJPr6ITm
 21rwWfG0a+el0Iaf6C2HW0MjKL6ckx97QsP4d1zSfQ7pkG08T5ff
X-Received: by 2002:a17:90b:4a89:b0:3bb:89c0:9ebc with SMTP id
 98e67ed59e1d1-3bbbb7cc8f8mr677734a91.34.1797916961370; 
 Mon, 21 Dec 2026 21:22:41 -0800 (PST)
Received: from [127.0.0.1] ([2406:da18:1a83:a300:e55a:8996:260b:de30])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9c41db686sm12682334a91.10.2026.12.21.21.22.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 21 Dec 2026 21:22:40 -0800 (PST)
Message-ID: <b3fb0c3c-7d45-4dac-891d-89cc9b5b8ed8@gmail.com>
Date: Tue, 22 Dec 2026 13:22:33 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/5] target/riscv: fix release ordering in Zalasr
 gen_load_acquire
To: Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>, Weiwei Li
 <liwei1518@gmail.com>, LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Chao Liu <chao.liu@processmission.com>, Tao Tang
 <tangtao1634@phytium.com.cn>, qemu-riscv@nongnu.org
References: <20261219-fix-riscv-memory-ordering-20261211-v1-0-f14e5172d1bb@gmail.com>
 <20261219-fix-riscv-memory-ordering-20261211-v1-3-f14e5172d1bb@gmail.com>
 <a758800a-9f95-4f58-9ebc-5d12f8f0b228@oss.qualcomm.com>
Content-Language: en-US
From: WX Chen <wxchen0913@gmail.com>
In-Reply-To: <a758800a-9f95-4f58-9ebc-5d12f8f0b228@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=wxchen0913@gmail.com; helo=mail-pj1-x1034.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/22/26 00:52, Daniel Henrique Barboza wrote:
>
>
> On 12/18/2026 11:27 PM, WX Chen wrote:
>> The RCsc ordering required by RVWMO Rule 7 was fixed in 
>> gen_store_release.
>
> I think it's worth mentioning you're talking about commit 1f19e0dea1 
> (IIUC).


OK, will do it on v2!

>
>
> Please also add a
>
> Fixes: 26154585c6 ("Add RISCV ZALASR extension")
>
Ok, will do it on v2!

Thanks,
Chen


