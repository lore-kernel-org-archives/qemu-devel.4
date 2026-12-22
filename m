Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16983606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ePoK9pZa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxUR-0000ei-5C; Tue, 22 Dec 2026 05:53:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxUG-0000do-GH
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 05:52:56 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxUE-0003Ry-0Y
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 05:52:56 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f5a104417eso5087435ad.0
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 02:52:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797936772; x=1798541572; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=BYZv0n/92Bf/xV+xPnro7A73c3YsdTjj7XLnvC6uzJs=;
 b=ePoK9pZa8zqWGAP7VYzXz5Z4AcckejRtcntn69Bjrxa7vtQB6jVbTjpFcYpquUtdHM
 OiKzENnIEcEilOHn3CANA5d/HkdxX54SP/mPLxuyMij0s3Urkn3xV3cmcU7L9WRk1M4G
 irLAyGNCbRvhaSPLDlj9+E8B8Qt6vcRqRCpsNks2OB0jYuySOnKU7iB9vMS4dg5Ldq9r
 FreszNep0gl7/vZVoub6beh257TYcpo1UKrbni0O/jPHi17BgKtqeLPRbKBCNUIoMhPQ
 KiCDYsPM6S7f/ZFWhxsneywqfwtt28wjSl7o5cQaR9mx0FWkHkBckOKTjjNLMHyLzdM5
 vSFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797936772; x=1798541572;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BYZv0n/92Bf/xV+xPnro7A73c3YsdTjj7XLnvC6uzJs=;
 b=MI1NOs9ynYudvZRt8CclwM1YwenyhXQeXu/IXjfoTg6VgjsepPSNFgv+PQSFCsdII7
 NWOnVY1r3vcgGZhDQIVGK29rEeCKI/84B9gKd1TpHXdYYdvZ9Ig1BugazjMLpeLLkfRn
 3Fzbnr85GkJuS8dbkdMFVcg5n53WjVVihgE/3gWWMCgMIYNk8KUxuArZrLehOCRBg/l2
 uKgspdSEEMI+8ZSrRaN9Z4M+xgfj1WcEnVdfikw9qERarj6QsVPKCxSDmDinHKGxcW5q
 VdHx/95RoqT6j7Czg64DlYO8tpssVOrYbXQfNt93FGc/EsIYGzt9BEGgDlOyS1KjxE2o
 9bDg==
X-Forwarded-Encrypted: i=1;
 AL+hErGYYbYWAGBm4tEjVj9KSn/m0+z0dUj4iUHjDtkUnUSPqCgO1eDnbvgn1Th0aIfz1Lb9Fwrd6WmVOHTo@nongnu.org
X-Gm-Message-State: AB4q+uFjzJClY3JAmq2vx8LEKpbT8QaKTkrDynIYUHMO9XoUi/V7wmmp
 EQ/awHYiJlaMeBD8EUUGl+zYSOFk99K69Q6JLL7ZFnsDGEj5Flt7ySP6TkwQ2v5LKYI=
X-Gm-Gg: AZFdTZffy5coMEeQVoNhlU0P7u1MkdTjQXu9vCZI9rLWS7mtrwRZ3VDW3fpT0asAtoU
 q97x15a1f/75sVVnNjafajRQPEEqhPGR6ZZlm0CCZV6tfBXoQ5X55v+EJZT6Vm9c4IhBwnoAM1H
 IPHZjkSLcNUCNNXdNBe5aGKKoe+Y0OLImo8wLlV57T6S6XId5eTQ3LYmQ0ZqBt1XgHQ5JA+p1Jz
 V5cZFv0qmF4B03+UHi+Goqm1bvMIM/rEOu7/wlhO7k+9Nt1AiflJLuIhCavBbKUAGpjImKTSGeF
 fNx+8D2UERHRPBlzUnQfrdGLgyzktiql6kyAeffMmOQpRf2OwqjFta+lSYxfKkCzfzzENsTQpFj
 /H7NeyGr2j+uG9PwqiDa5dWpv9IxxwhEeTzwyzH+yc6MAoE5PNQ8hr+9Ze1MLj/zxefvPWexO5n
 HiMfNN7w1LqxXtnOzd3xCHV/4bYTJnk9wLGC2ne2iprfTvsBnAOAJ75fj9c+0jGliqeh6E8P+RO
 XrIlQNHpQZnKB1syrV/pVLHOF5Z/b6bKPJwFhwblo0wiPRVphkqkLclB72mCFqOC46yI6/3ig8R
 LRmHUzmn53qXTefqrRmf0NCUWumL5WmsVSwd5jCGtSiUiXKhGE4nXiEYzpWuoTeUd6bTCndpqQP
 6Mo8hqYJ1ToVxgMFB
X-Received: by 2002:a17:903:230f:b0:2f7:22bf:387 with SMTP id
 d9443c01a7336-2f77213c603mr10313025ad.15.1797936772207; 
 Tue, 22 Dec 2026 02:52:52 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f76c346984sm15665805ad.43.2026.12.22.02.52.50
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 02:52:51 -0800 (PST)
Message-ID: <de816be9-0ed5-41e2-926a-43e275be1221@linaro.org>
Date: Tue, 22 Dec 2026 21:52:47 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/91] riscv-to-apply queue
To: alistair23@gmail.com, qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261222005122.284896-1-alistair.francis@wdc.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/22/26 11:49, alistair23@gmail.com wrote:
> From: Alistair Francis<alistair.francis@wdc.com>
> 
> The following changes since commit 7126e448b1f46beb74021aae970cb4244a546b65:
> 
>    Merge tag 'pull-nbd-2026-12-21' ofhttps://gitlab.com/ebblake/qemu into staging (2026-12-22 07:24:58 +1100)
> 
> are available in the Git repository at:
> 
>    https://github.com/alistair23/qemu.git tags/pull-riscv-to-apply-20261222
> 
> for you to fetch changes up to 3ebfe6033b333b0c118fb7d3658748d1df189fa6:
> 
>    target/riscv: fix exception handling for SIREG2-SIREG6 accesses (2026-12-22 10:48:23 +1000)
> 
> ----------------------------------------------------------------
> RISC-V PR for 12
> 
> * Honor MSI vector masksin IOMMU
> * Use improve performance of vsetivli exits
> * Handle SBI console backend failures
> * Fix Xilinx AXI DMA and Ethernet
> * Add SBI STA register sync and migration support
> * Describe only the PLIC contexts that exist
> * Add in-kernel irqchips save and restore function support
> * Boot the K230 from qemu-machine-images
> * Translate MSI addresses through the IOMMU
> * Save ELP in MPELP for NMIE=0 exceptions
> * Apply pointer masking to SSPUSH/SSPOPCHK
> * Report WRS.NTO opcode in tval on illegal instruction
> * AIA mode is an uint32_t
> * riscv-server-ref refinements
> * Make mstatush.MPELP writable
> * Change mstatus bits to read-only based on modes
> * Fix hideleg write masks
> * Raise access fault for Zicbom MMIO-like accesses
> * Fix msicfgaddrH in split mode
> * Keep cycle overflow deadlines in virtual nanoseconds
> * A large collection of Gitlab issue fixes
> * Add the RCPU to Tenstorrent Atlantis
> * Limit SBI DBCN transfers to 4 KiB
> * Only save vmstate_debug when TCG is enabled
> * Preserve interrupt-pending state under qtest
> * Add SiFive S7-AD CPU model
> * Add K230 DWC SSI Standard PIO support
> * Reject shadow-stack accesses in Bare mode
> * Improve performance of vsetvli
> * Generate access fault if sc comparison fails
> * Fix WPRI handling in mhpmevent CSRs
> * Fix exception handling for SIREG2-SIREG6 accesses

Applied, thanks.

r~

