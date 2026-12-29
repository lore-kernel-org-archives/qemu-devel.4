Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA01606A335
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 02:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GbAWfwEO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xiNIf-0002h7-Rt; Mon, 28 Dec 2026 21:50:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiNId-0002go-MY
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 21:50:55 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xiNIb-0005sz-UE
 for qemu-devel@nongnu.org; Mon, 28 Dec 2026 21:50:55 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f723cd65f8so25012825ad.0
 for <qemu-devel@nongnu.org>; Mon, 28 Dec 2026 18:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798512652; x=1799117452; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=z9QAj1/v8t5vsdWx9IAW4TcmLRglEkyYrlWedpb5At0=;
 b=GbAWfwEOrFWHJnBgiLXggjIieyGwbUKv8Gevhq9ak/xusF5FprHlcowQ0Uqr7gcLze
 ueBfth0kpyqOeT7aLBjG7bAHpCFXbxq8pIXFGTsh1ulkBa5n9+YdAWnWwUw+z/myEk4O
 IN7RAnROx6ElS2GtfJ5CgaShcgexASBIbLyoS1VsDhQAZMqng0vKOuVU1OpbScdwkwcf
 IXadXMR54P5w3ub9j19H4WCFrR91Yj+a/Mk4d9Y/viS9r+OlYT+ICVU67MIBUkT1K1Uc
 SgYBCZJoA85VR7BnME3ZYE6ElM16f00tNlrOfF8OkDo6aEI9+a0hvIBV/+nmlx6/COxh
 XAfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798512652; x=1799117452;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=z9QAj1/v8t5vsdWx9IAW4TcmLRglEkyYrlWedpb5At0=;
 b=Xx0IIpYDGxsY1j3BWs3RgImG1CK63ViQrWskzwzSdvi4/7MaGGpmpOMVqdotiz1iS+
 lesedYPO+fWR5au8aR9BLLb0ScVkTXUzOef3MXTwHWvwv4tPToL3daypFb9f4wMSpV8G
 bp2C1Xy7QTzn5x2WFxpZ2gB1KyhHoNG5XK+IWmMBckrCVO1Yl2EY+B+SSWAirrdtoatx
 BMPHtbJIuH+IvDXj1lMWI7H/6REAHePvbC+euES3JHfk33cqs3k4G+aVca1ed7ZxDeT3
 QBSo4CtmGtROXTOleuGCGiWLuA1lrdrrEjX1C+xhDErthBRDc8F0PJ9c4DZPc/V/80yQ
 VQvg==
X-Forwarded-Encrypted: i=1;
 AL+hErFMus7r7oaZaTb8h0wU66nUo6V1GeENE554ENedzRExf+JeIPbGR3PCrO9aNcsfEkBVTPaGs5iwwJPD@nongnu.org
X-Gm-Message-State: AB4q+uGb1YgzPEQHwrZUNL1yniombKCHJxSF0OLntP6HvHUA27O85/D/
 zyobQP624cVV3WK5L+7gjPkmGOn6WhNMNIW0+yRcflWSe8OiK3o1dO2h5xmoS2IPS4c=
X-Gm-Gg: AZFdTZdkJnLUWlnySji0ckGr/d2zxvWj6lxfePO8c3XxgYw0ZUx1T/kasRagp+Dqib0
 c7CaBa7/KPW7zY6aroC9ej2AMQyCtav6PpEmtgqUYt/esW/cjWxFm+rCCPsqJqZ1WeiTAsNMJOc
 nYAaeSpIscuWpjzmRQZHl2VcawtGw9zhl9rigWJWmLtzI6YQO1/Thn/c1eM4+IJPZCJoR6O3DmJ
 9XRHvNNzmSbWjBLsJPGqu8souNpCeiltsMrOcpbsq3gYy/paSff7Ye9ArPGQoiHZkBKgkS93sOx
 et46z3frPAmbbnMk3rdcF5UKpUQ86fMawnPwRn7Szy8m8PYcw6CA2DHATH1r1/U6oibSgbHTMdn
 jKuIFSJqrrSjCRubh22lrb8d/Kxmu7BmXV9RWGVC9V1qPPQrFaZ8lVlKeMnUVp0X+5zOA6atpbQ
 WrOBwRvu6IDaGg8HvXfvU+sLh8OOEfubg/mwbvbrD3TYZIxe+sV/n8wlYNfyJb1FvgSGAgKNEI4
 n696tjAwuYjBdjIXi/faovhj0HXmX8qj0EjYrpQMqM4mShrJk6H4IFY+/iCxMuRXt9GHoqtiUBi
 +ovHYSSWzEFxwnhH8hcj1IjzRIS4NO1Z/gf1+d0XsFxdHZ0ikPn6d88l40wNwwoUwg==
X-Received: by 2002:a17:902:db07:b0:2f1:185d:b2b3 with SMTP id
 d9443c01a7336-2f765998d0amr146827425ad.15.1798512652317; 
 Mon, 28 Dec 2026 18:50:52 -0800 (PST)
Received: from [192.168.0.119] ([43.252.115.83])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628adf7sm21750313b3a.42.2026.12.28.18.50.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 28 Dec 2026 18:50:50 -0800 (PST)
Message-ID: <1287a6f3-06bc-4ec0-9ec0-3ec37443c494@linaro.org>
Date: Tue, 29 Dec 2026 13:50:46 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/1] virtio-snd bug fix
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>, qemu-devel@nongnu.org
References: <20261228092958.76882-1-manos.pitsidianakis@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261228092958.76882-1-manos.pitsidianakis@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x629.google.com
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

On 12/28/26 20:29, Manos Pitsidianakis wrote:
> The following changes since commit
> 90f510207ed9b3dbef2ac81bd89fcbe0e8b07093:
> 
>    Merge tag 'target-misc-20261224' ofhttps://github.com/philmd/qemu into staging (2026-12-26 08:58:35 +1100)
> 
> are available in the Git repository at:
> 
>    https://gitlab.com/epilys/qemu.git tags/virtio-snd-reject-pr1
> 
> for you to fetch changes up to 25a74f1ed854305e0c7dc645d9206520b9aa2b7b:
> 
>    virtio-snd: reject period_bytes == 0 (2026-12-28 11:26:35 +0200)

Applied, thanks.

r~

