Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6FE606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=Ho+YN6l0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xg9j0-00089V-CQ; Tue, 22 Dec 2026 18:56:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ij-00086X-Ep
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 18:56:43 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xg9ig-0002go-Dx
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 18:56:41 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b8f73b7093so13107157b3.1
 for <qemu-devel@nongnu.org>; Tue, 22 Dec 2026 15:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1797983795; x=1798588595; darn=nongnu.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oZlK5Gy6hyRo9bs5SWDfW2cqiqmiDI0oZ8L44ZWLg3Y=;
 b=Ho+YN6l0X9zCLEEHKJh2j3CvKZlAlZltmWImd1PK70EgICwMNHTe+ybuy1eAsUMw1h
 7Uq9lRDbcG/S145tnE8CUmZX8KLSqC2T9rD6gvJ5tZR6TgyG6TYyZdwzcPLIveLaZ510
 FhQng0L70P9kgP4RJsuGVBcKmHo1IAL46g5dx+XMwyF1wDu1ypG7jTsEmf9UDKCwU8bO
 bSxK2tI09MS0Evs2pAsHePPIspHNjjZafJFlF1n2GqhQccutid74f/lWcAR57vdME19a
 /a29KDc77IcwMMcnk/MeA5HVPOoFO0xS+mbq5nMIgEHZyDqmMECGtvF+ob5FYfCdEGgZ
 lUkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797983795; x=1798588595;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oZlK5Gy6hyRo9bs5SWDfW2cqiqmiDI0oZ8L44ZWLg3Y=;
 b=m3vCcNO8M5OX8ohWSE/h+NdMC0cqFwjjfGO1YD1m+KsZUWCYFewC79v1tq5QwGYwtK
 CDgBOEBrRpiOLFbULrInPMfLr49KiB7G2fGURzihW6avsqPnAs0Gvx/UoIkQIzzB1ags
 WuvynX3dZyByTSWIAhllg9Qe7MshvdQbXfG2bdMDcYxyXAIGv5ZMKuZUmhcECTYJRCXA
 FglE0IKOuiwdRA5KVUa9JoHgpeJebdz3Ki5b+JhxpMMW8oKoOMkPVJt+IJqtLOMEVGIW
 VbtE9EWOiV/HNkTnO4ERZEHFcA1sUSO+bJkf1DacrvTZZVQvS1NZSJtegfVK2uMxiblG
 oC0w==
X-Gm-Message-State: AB4q+uHOq9D16T0LhulFB5adiYtGrErBpReTCEdbwPz8ycc4tnZMQTQ1
 KqnI0x1JhdDTIysCN2hn3uB6J0NLB1/ImlHe12s/WLuVtHhM4TjACkXgMNDzWXarDfY=
X-Gm-Gg: AZFdTZfUvsDVs5XDZCzYZsfFnUznG5URxXqrJ506yaj4sWi17aBPMuklaDkry6PsKKw
 Zrfitzek6WhHKcCw3s+e0aU7nZ0T7/hlNoEfk7ai4ddvHrsno1TywBLNbw4HhlXVfkNJ1oIMu0/
 TT5dnVE0bDJT+bw8SjhzzwVL72V11Uy0ISyuLbE3TOFDVrb5ya5jlxxzXXKKLabqwh9g1Iq/Rl1
 7hyhSF6CCLhUH70okjq8MsCLhUxDDeHh61R8762pAkKSnKyEzEL8iPN3BWTUJZDBNNiVlj5X5vi
 uzlSoamikFYgdjW+/363C3+r0e9HxI01uli0gpIGqWkeQU+Ty2+JuVVeXcCPGmnFw9U8weD3bD0
 3O86/yRfCoQCbegbDlGURkN7BMsi39Y280/ArjnPeCssqJIWGUrpCOrFc7913JOZGgsWqzUNTkM
 zgqfu/4X2CxFv+PmsZLTsYKt7g6J1Cy4nFJEgv3VdmsJwjG4H3CvzNhSk5X/BarlQRLkC3zg3S0
 XTqYBO6gAeGr9ldhZTYntAsoREFp0itGl05hzxMVPpno89ePKexQdI7XBexW5QYKUDcgLP49Jl6
 AKk3rMEWVOPbQrzwyiP4lOtUJMI/IVof6D3nlSh1RVlZ90gbAwJDxBb8bBwK3hroQu2kq5+m0MD
 Mgl0lgtf7SIaCpmq50ZfO9+dALtU/SQ==
X-Received: by 2002:a05:690c:e3cd:b0:8b5:f6bc:d6f4 with SMTP id
 00721157ae682-8b91925c7f9mr12800897b3.56.1797983795100; 
 Tue, 22 Dec 2026 15:56:35 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:378d:d973:2dfe:52ce])
 by smtp.gmail.com with ESMTPSA id
 956f58d0204a3-681e8949b64sm3929255d50.19.2026.12.22.15.56.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 15:56:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 9/9] tests/functional/riscv64: Check Atlantis boot mode
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Portia Stephens <portias@oss.tenstorrent.com>
Cc: qemu-devel@nongnu.org, Hanna Reitz <hreitz@redhat.com>, 
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-riscv@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, Weiwei Li <liwei1518@gmail.com>, 
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>, 
 Chao Liu <chao.liu@processmission.com>, Joel Stanley <joel@jms.id.au>, 
 Michael Ellerman <mpe@kernel.org>, qemu-block@nongnu.org, 
 Kevin Wolf <kwolf@redhat.com>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, Nicholas Piggin <npiggin@gmail.com>, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 Alistair Francis <alistair.francis@wdc.com>
In-Reply-To: <20261222012301.201324-10-portias@oss.tenstorrent.com>
References: <20261222012301.201324-1-portias@oss.tenstorrent.com>
 <20261222012301.201324-10-portias@oss.tenstorrent.com>
Date: Tue, 22 Dec 2026 17:56:11 -0600
Message-Id: <179798377162.625402.3829146742202884967.b4-review@b4>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x1136.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026 11:23:01 +1000, Portia Stephens <portias@oss.tenstorrent.com> wrote:
> The Atlantis machine supports setting the boot mode through a machine
> property. Check that the bootrom image is detecting the correct default
> boot mode, NOR.

Reviewed-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

-- 
Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

