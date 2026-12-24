Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03673606A333
	for <qemu-devel@archiver.kernel.org>; Thu, 24 Dec 2026 19:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrbLkn64
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgopu-00028y-ON; Thu, 24 Dec 2026 14:50:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <blum@kernel.org>)
 id 1xgnkE-00031e-4U; Thu, 24 Dec 2026 13:40:54 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <blum@kernel.org>)
 id 1xgnkC-0006Bn-GD; Thu, 24 Dec 2026 13:40:53 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 1711E60A52;
 Thu, 24 Dec 2026 18:40:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B8F11F000D9;
 Thu, 24 Dec 2026 18:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798137643;
 bh=J0KKbEA2VGGKpX/1/ymMC9NlWIKhTYtQor7k7xvopcE=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=BrbLkn64e7DF5Z8/VRDK+qWOOu688FIaZ3pnJhM/CRYnPjHcSI2dC/aEImG25J5wK
 OOT0lWhkSKQhu8Nt/xRuoMaapgszheFDn/GEB7WYOh/C9qehk2qWA0qvuTb1ihSdLu
 7yXEtL755HFrWfg7QlNqZCz21Wt4N46vLN7V/eArqHMhD0RXI/ZzG3Xwf3pWO9KhvD
 FJZtaKJ6x1znp6oqw+eaaFXq3rW0GVEeD4gXlb+MOj7iN7IxBRmgpU36jUwreHw2la
 IphFzGQ7f2kOgHOMnBSxU2xMochqSit3TwIxWqQhOIkG1OQZBfrxxW5CEYshApwxhU
 92vICodc+eFoA==
Date: Thu, 24 Dec 2026 19:40:37 +0100
From: Thorsten Blum <blum@kernel.org>
To: Andrey Polivoda <apolivodaa433@gmail.com>
Cc: qemu-devel@nongnu.org, QEMU Stable <qemu-stable@nongnu.org>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: Re: [PATCH] target/i386: Allow execution of INVD and WBINVD only
 when CPL==0
Message-ID: <ay1nJedkjtym4Hbb@kernel.org>
References: <20261108105957.62338-1-apolivodaa433@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261108105957.62338-1-apolivodaa433@gmail.com>
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=blum@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -57
X-Spam_score: -5.8
X-Spam_bar: -----
X-Spam_report: (-5.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 24 Dec 2026 14:50:48 -0500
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 08, 2026 at 08:59:57PM +1000, Andrey Polivoda wrote:
> According to both Volumes 2A and 2D of Intel 64 and IA-32 Architectures
> Software Developer's Manual and Volume 3 of AMD64 Architecture Programmer's
> Manual, INVD and WBINVD are privileged instructions, and therefore an attempt
> to execute them at CPL!=0 should result in a #GP(0) exception being raised.
> 
> Currently, QEMU does not perform a CPL check when decoding these instructions,
> which allows the userspace to freely execute them without a #GP(0).
> This behavior does not match that of the real Intel and AMD hardware.
> 
> This commit fixes this bug by adding the missing CPL check to the decoder
> table entries for these instructions.
> 
> Cc: QEMU Stable <qemu-stable@nongnu.org>
> Cc: Paolo Bonzini <pbonzini@redhat.com>
> Cc: Richard Henderson <richard.henderson@linaro.org>
> Fixes: ae541c0eb47f ("target/i386: convert non-grouped, helper-based 2-byte opcodes")
> Signed-off-by: Andrey Polivoda <apolivodaa433@gmail.com>
> ---
>  target/i386/tcg/decode-new.c.inc | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Reviewed-by: Thorsten Blum <blum@kernel.org>

