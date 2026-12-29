Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74339606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 19:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GBLaCTjn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xicZu-0004pL-9q; Tue, 29 Dec 2026 14:09:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xicZs-0004of-It
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:09:44 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xicZq-00050t-5R
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 14:09:43 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-4f151f8c807so3634287f8f.3
 for <qemu-devel@nongnu.org>; Tue, 29 Dec 2026 11:09:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798571380; cv=none;
 d=google.com; s=arc-20260327;
 b=XVwleobIhf8Syf37k9KeyI0Z6bpAtKct2MePZDeO9qjCIm8SZ0eooaAPs132p0udoJ
 P9IoreF18SNSXNUqSKwb1I/kzYGZwQ0A2Bf8ThQSf4Syy9g16FEpDsydonwdxkG72ray
 fo2ovcOtIwG1IJX+pUWfqH8f130uIf2lldcVWvUNGmLzmenKpUGcPsHpXbjyIv4oG5k0
 dFv8AI8QqT7ngKNXmrVf/VFW/A6U08ySdW5ULQKS0o1VUbDkeY2CAA5mimK9gp0R28dF
 FbXaO/WugidEKyFGPWE9Hl99ZGcRrMfH0VLqf4QF32NXpkMdZ2jBMlGVr62DW5X9fDH0
 cDvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=0Hx32R225ZOvFJzlY7JohQBVUyhfIwyeOU0UgEw6B68=;
 fh=BioY05zffjdDuHFlF5bbNZi94Jz22+4WoMDesops+JE=;
 b=otfP2ycpYnEQ3cXSQGILSvj+yXICrrSdZJ7bvfPi2XCb12j7jAfmgA9l0gEDfoTe4G
 dLP34FIhElDWgrgHe1u660YZzJbeFzVw9QHaEa+CAPaW9uPuwiSyNu+zYrAjmNYd0PnE
 MOxfFGEPTxJJBtHJyRXjfED7+wRE0B9I0Yei3e4fwaFzqoCGkyXznOQwMMSJd6zKxnI9
 qpytp4fKRyY0bR6htl4DXyR2yL/OBDEqH56YyO8zsM3t77Ace679C9C5ueIuhPyIEG9F
 Zhkuz6xP4dD6Mkkb+3pZs1c+tPA31AWk4iJwmPVeEtgsu/sZtulChR+SwGlAPP9pVU8r
 uVog==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798571380; x=1799176180; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0Hx32R225ZOvFJzlY7JohQBVUyhfIwyeOU0UgEw6B68=;
 b=GBLaCTjnbghoNCd3H48xQCQvni8X3UhoQH/TFhPcy0WatupMPwImVr0Y5z6iPJx1+s
 ePGGz3I/ocyTZ4Nw48HNAKvG9KSyOBzsHuA/9xwm1i1rvp5OO5JgVQZOVCTbgl9m6Z2T
 CSikHf2yspa9h2ERJfDiLnWE7wXXz5vnlqgz1dZOEQYMQW2tbM0MJK/IOoJ6N4TeA85j
 JTu3lGz9ZfRQYotjkkWQEtCichpkIi9hfxEgw6/bkPf8ruk43fq/jdzr7hXJtlSsQIpy
 Om/MVkJKZTtTp44q1K/WCQCO4QYDJwHhXv1asS3yhNoXLP4GzAhSf3jWJI8kKuIauioQ
 WQvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798571380; x=1799176180;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0Hx32R225ZOvFJzlY7JohQBVUyhfIwyeOU0UgEw6B68=;
 b=rSjwRJmw5n9RwNRNczT1Njyiqld8D4s7bChsKPYOMfb5dT1VFuBSnrrEF+UbRy4Yoc
 ZWnB/g2PxiSwrFgXEDCxV3KtUnRv3Wpjo2M+EVMJ3arf+TV55M7xvHSmW2WzehMRnfCQ
 2X7OQNjW5E52GpvkNL4WiSedlP46FA6Foj8R0Akgn+QCUV4+QSgP89Cmchixs6rogdrA
 3xxBzI3oHfAi8w3z7LhJlGQx5ygC7Y03n/kUAKlAOl3/mtaVUShZwG1H8mJ+WA9+w1Ft
 722R5ucnrhHWKjMke61Rg/o5KNtihGgy+TG923cJOoTUxc7P2MmFdJYNiqPsBmYTvvWl
 scbA==
X-Gm-Message-State: AB4q+uE7O2/S9ti8aScHDLd+0x28uFwtkEfHGLrc5n0FanZ/mw9V9Tux
 tfnN7UGL12D+fuW2tqX0Hz0vH5YQMsEl9Z5GhEMJpTvbU3c7Tvn8Iuy3ID4ymUcdQIJ27yzpgsF
 6f87Jq1V4OOPG5RAl2AV3sRgdg+CHvySIfrHhHlWKsQ==
X-Gm-Gg: AZFdTZfDcKJAet7J3llVJ9p7vxwHQSKc/L7jJLBm/mjGDQiMa73mU/LipkuswK7uSWN
 JAkzvYwPQ2dY5m0D7p2Q8cLqKafQ2JNRA+aM+cJ65C16mkQ7mCmUtoCUU5q7qrk9Z6fbtGdsgEj
 TO+s4E30TkvqOxNUR8+3UWCDlgMF3b6nNQQFrYgVnupJj/css1FsIqQY6OLJsOruNmm+0/g0V6Z
 28GRKxSqXvYbGjypGdUu2MpeLpnUJc46H2FS42VdjTkL+RtW+iM0PWsHxJF8xLCF3x+rq+dN/++
 YD6JTmaYbL+8WTUXwvEQOoaWtXlYW1wrKcv+lVvyPuqRYgNYjfAXXywIsZUN317d1qN0lgVeNtJ
 zcopMyaT2kGdUxWPNDD5WD7kMHWXqBhzV4Ev4lA2oyhyOvYeIr6tBsNvHl/BnLGbgSSqFiKwNZg
 Mmks6D5s9M1s6CthzsJEOWIAzwj2Yv7f/McQlk8PFsnyL5ZkzbaVlxgqcMMCh8QzJ7UVROEyQYk
 Dci6bM5e/iXGb89cREi/Lu4kJ4QhWVsP1QtjoCv4Q==
X-Received: by 2002:a05:6000:2f85:b0:4f1:5934:f328 with SMTP id
 ffacd0b85a97d-4f15934f5a7mr21392812f8f.32.1798571379787; Tue, 29 Dec 2026
 11:09:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202-fix-4998-v1-1-c903b2e6a465@linaro.org>
 <35fe8714-d964-42fd-a45e-37da64eefe93@tls.msk.ru>
In-Reply-To: <35fe8714-d964-42fd-a45e-37da64eefe93@tls.msk.ru>
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Date: Tue, 29 Dec 2026 21:09:13 +0200
X-Gm-Features: Aa3M54oN1ZYvyO-QFqDIwod4ztUc4QYVgN1UgOJOPaiw-khHHep2xNNf-96cYT4
Message-ID: <CAAjaMXYhmMnjLY8V4LP3zAvrj_Dn5Hae-ZpxnLQkQfbftr+XYw@mail.gmail.com>
Subject: Re: [PATCH] virtio-snd: reject period_bytes == 0
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Jim MacArthur <jim.macarthur@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x42f.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 8:18=E2=80=AFPM Michael Tokarev <mjt@tls.msk.ru> wr=
ote:
>
> On 12/2/26 12:49, Manos Pitsidianakis wrote:
> > Fixes: 9a0f03f81575168283e56dab51bc0f0a13894092 ("virtio-snd: period_by=
tes divides buffer_bytes")
> > Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4998
>
> Should the previous commit, 9a0f03f81575, be back-ported to the older
> stable releases too, with this follow-up fix?
>
> Additionally, there were other changes in this area, such as:
>

Hi Michael, no, none of these are really necessary for stable.

If 9a0f03f81575168283e56dab51bc0f0a13894092 got in a stable release,
this patch would be useful for stable too, but not necessary.

> 259b58e68ed virtio-snd: cap maximum buffer_bytes to half a GiB
> 0d9843799c7 virtio-snd: don't allocate pcm_info zero-count buf
> c50c39370cf virtio-snd: reject invalid feats in set_pcm_params
> 3d9c8c41d03 virtio-snd: add pcm_state_to_str()
> 21f87695e60 virtio-snd: convert virtio_error to error_report
>
> (the latter two are due to the fact the former changes use
> error_report).  But this grows quite fast, because the latter
> needs some prior changes too.  Sigh.
>
> Thanks,
>
> /mjt

--=20
Manos Pitsidianakis
Emulation and Virtualization Engineer at Linaro Ltd

