Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151A0606A683
	for <qemu-devel@archiver.kernel.org>; Sat,  2 Jan 2027 00:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro-com.20260707.gappssmtp.com header.i=@linaro-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ke6zIWsA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xjn7Q-0002n5-OB; Fri, 01 Jan 2027 19:37:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjn77-0002hh-UA
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 19:36:57 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.com>)
 id 1xjn75-0007AF-OK
 for qemu-devel@nongnu.org; Fri, 01 Jan 2027 19:36:53 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8f22cb83019so4171186b3a.0
 for <qemu-devel@nongnu.org>; Fri, 01 Jan 2027 16:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro-com.20260707.gappssmtp.com; s=20260707; t=1798850210; x=1799455010;
 darn=nongnu.org; 
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CUQBWtQ60HJEQkImwA//rkVetMhNZewS19Uw5s/KODk=;
 b=Ke6zIWsAzLc4wXTzW45jo1jwGNqE8QUuMjzl5ZAeyNihWbrEpKsoe8izNhr8ZpB1Oa
 aTsABwUOtDdBFGPcJjr30hXcX+/D7dv/nnbPu9fHviRK73w0zFKr3mUs2hoVlRD9Lc4l
 YMit4s+jfc3MXAUtleMg0OCNyVEf6dXTsXc/Mx3TwatrVfogA0/XMu8DsIjrkGeKu7v3
 UbMEWr2nzudNw+rmsyAV3upKfQ7b/q35z76DYendeTx2/nO4xKNTcwmrBbacVhBMp0qI
 T6f4ADQ8bhBkVoT7wol9Vlb6l5nkpU3KGjENpYA2WAO9miP5mb8K+QXq+6qcQkR+5p7m
 4KxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798850210; x=1799455010;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=CUQBWtQ60HJEQkImwA//rkVetMhNZewS19Uw5s/KODk=;
 b=VrK7EdGAvXm8nJxziFN0xaBrj9qshSOD7kQqAiydwCR6iAGHO/qkbLtuMxJ6p3cp2W
 BCvTr9n06W1lUmsd6GuoKHALo3ZVDYx1arRD3Yc+MD9PkLUZkZ+JqtKU9tZ4UkRRRtQ7
 nSd7+F2z5f/VSlSPDmleutBlrDbQMbQeAwKsBXYGwtEM6Ju/bvJqIk57grbB4oXjZcPv
 68p1ejxbrXXvB6LzEPLj7CbDpMpWmmX5BzAOMidQBuUCcmnmIiJA6J+uWVoU1v+BX5fM
 GRn1scoGtoiwzXPpA6AW1JpLwmOvRrMSLmvjq4mtKkqk+YQ2//T2cSYLQG90vO24aTaq
 UzIA==
X-Forwarded-Encrypted: i=1;
 AL+hErFw0Fl/rrMkiDXce8Y8YCWUgaVfkgkpnTZogspZ7zK5oCFNSyMUY+2Ky8wBy8JQTgNE9DXXYuBUDza2@nongnu.org
X-Gm-Message-State: AB4q+uH+t1H+6v1mDPnE1UdkLkbsfBBh05y7ZJoN4f8i73z35bPLJn0Q
 EZsdH4PlQeJq0DUpog102cImmF062BNCLtDYVl4LZNwnjoL1NyI5FSqVA75QRbMmH5A=
X-Gm-Gg: AZFdTZfIEke07R8tPrjZwTA9T28tQ2DbTVLm2NbpjgfMPq9yGCR8EeVEugmSkuh0MEw
 CLd2Q0kP+UE7xKfhHsGVYNoi+/7/ZuX4HpR8suBksZfhAa8Vn3jfuOcB0/c78M4FKtzdGhtUxl+
 iXxA8+3Qc4CGctcpkKvzdQ6N8QfrH2mo2HSqTtdLSlRrs6l705Iz5bsuJ5gLEpzSHn2AfA3YGI2
 RyGIy2qRFbFDsQjJnC7KF1GblZPOcCyENalg+SKylGofdR1jRszER+ndGqsQ7mMzqX1iNyKN0Dz
 6HNluIY4NSJ6OWkYB3QC0qTwXZIGMjKpnfGaCa1daPTFP57UmybtFV6lu/AKPm7kyOZs1WUtw7D
 5vccXelttX/Jk2E6z71xjs44GAasqmhYBLhEYfiEP0qpJGl9o19GR9QggWk+WxsumAFwdINaMYT
 miX0uqgoznuBvM4LU5kmU0M6+fEmUYpYd8GbyPN//yrkN0vP60nBIoK7h/+SuezMGEkyWmHu9xo
 +EoDKaiW6Cp67BsX65ufrv/yNGO63CCgdZyoQRgpvIzdJ5/3MACl2fnFvVhM3iX2XuhR9hX7O+Q
 5V12Yow2HYChszqkBReXc3fBoxvAF3Jebuoy1U+s2vN6gGp/hmP6iT4j4Pqz7LHkLkDcWo7MGMy
 TDkFuF/UoAo23JA==
X-Received: by 2002:a05:6a00:3d55:b0:8ef:1487:6d87 with SMTP id
 d2e1a72fcca58-8f274c64d9amr25614665b3a.14.1798850209747; 
 Fri, 01 Jan 2027 16:36:49 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f24628adf7sm29782556b3a.42.2027.01.01.16.36.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 01 Jan 2027 16:36:49 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.com>
X-Google-Original-From: Richard Henderson <richard.henderson@linaro.org>
Message-ID: <aa00c974-ba03-459c-94c9-e3b964894dcb@linaro.org>
Date: Sat, 2 Jan 2027 11:36:45 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] tcg: add ternlog_vec operation
To: Paolo Bonzini <pbonzini@redhat.com>, qemu-devel@nongnu.org
References: <20270101161254.2300884-1-pbonzini@redhat.com>
Content-Language: en-US
In-Reply-To: <20270101161254.2300884-1-pbonzini@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=richard.henderson@linaro.com; helo=mail-pf1-x436.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/2/27 03:12, Paolo Bonzini wrote:
> The PowerPC VSX and x86 AVX512 contain two similar instructions,
> respectively XXEVAL and VPTERNLOGQ, that compute any of the 256 Boolean
> functions of three inputs.
> 
> Right now XXEVAL is implemented quite inefficiently, but the same code
> needed to do it right would be needed for VPTERNLOGQ, so just do it and
> place it in core TCG; then add a new operation ternlog_vec that covers it,
> and that x86 can implement if AVX512VL is available, so that XXEVAL can be
> translated into a single VPTERNLOGQ operation (modulo register allocation).
> 
> About half of the new code is a 256-line (1 KiB) table with the
> implementation of the 256 functions.
> 
> Since I don't have an AVX512 machine, I added a fake implementation of
> VPTERNLOG that uses VEX encoding, and ran qemu-ppc64 nested under
> qemu-x86_64 to test VPTERNLOG generation.
> 
> Paolo
> 
> Paolo Bonzini (5):
>    tests/tcg: add a test for XXEVAL
>    tcg: add lowering of arbitrary ternary boolean functions
>    target/ppc: use tcg_gen_gvec_ternlog for XXEVAL
>    tcg: add ternlog_vec operation
>    tcg/i386: implement ternlog_vec

Nice.

Is the python script that generated the table very big?  Sometimes when 
I'm including a generated table into source, I include it as a 
"generated with" comment nearby.

It would be nice to include the TERNLOG_[ABC] constants in 
tcg-op-gvec-common.h, near the tcg_gen_gvec_ternlog definition.  This 
can then be used for e.g. aarch64 EOR3, rather than open-coding the 
immediate:

void gen_gvec_eor3(unsigned vece, uint32_t d, uint32_t n, uint32_t m,
                    uint32_t a, uint32_t oprsz, uint32_t maxsz)
{
     tcg_gen_gvec_ternlog(d, n, m, a, oprsz, maxsz,
                          TERNLOG_A ^ TERNLOG_B ^ TERNLOG_C);
}

I'm about to go on holiday, so I'll look at it more when I'm back.


r~

