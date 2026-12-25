Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A6D9606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=M5L8X4wL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xhTtD-00013U-HR; Sat, 26 Dec 2026 10:40:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTt3-00010X-Uz; Sat, 26 Dec 2026 10:40:50 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xhTt2-0002hF-C7; Sat, 26 Dec 2026 10:40:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798160922; bh=FGwAtBX37Ak07cETtDpH/cvtVBxam78xRFdTDnfasi4=;
 h=Date:Subject:From:To:Cc:References:In-Reply-To;
 b=M5L8X4wLaD/99n5QgwdPN/V95ddyQoMOkXNIwhzpM3lLgOI6falqis1+Fc+FDpwbH
 23h0wJbq0HzrE4Y5OlD6LAeti0bucs+9E3JYaisO4a607XK14reDnzo7+DCSHeJUtm
 KFTCxGDgHLN9hP0ca0N7K8JKjfkCBik/mXOvqETovnXxc+afVT6gNkYZzL/GQCiwAh
 OGkN5aNBBMRdETTlY6d3nteN2MoGIah/9f8Yst6mLtv1E+legeNrsiDoZrOV4DfKRR
 2Q4LxCDCqfQRHCeGJEXlBcJk2hkpeQOvG9untpZWuFftxSzy09DH5NB9+CV+5tv2+z
 vesqx1uqHZT7g==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id E08221F36BB;
 Fri, 25 Dec 2026 04:08:42 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id D142C47F87B;
 Fri, 25 Dec 2026 04:08:42 +0300 (MSK)
Message-ID: <ff1fb3cb-6e2e-4f38-8c28-e245406a1567@tls.msk.ru>
Date: Fri, 25 Dec 2026 04:08:42 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 00/91] riscv-to-apply queue
From: Michael Tokarev <mjt@tls.msk.ru>
To: Alistair <alistair@alistair23.me>, alistair23@gmail.com,
 qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261222005122.284896-1-alistair.francis@wdc.com>
 <b4848d71-6d42-4a98-a6ec-f8503899ff85@tls.msk.ru>
 <bdbfc92536cb302de6387342e002e3db6339fe2b.camel@alistair23.me>
 <a3a5f23b-47ae-4bc2-8613-700e5e3df114@tls.msk.ru>
Content-Language: en-US, ru-RU
In-Reply-To: <a3a5f23b-47ae-4bc2-8613-700e5e3df114@tls.msk.ru>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=212.248.84.144; envelope-from=mjt@tls.msk.ru;
 helo=isrv.corpit.ru
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, SPF_HELO_NONE=0.001,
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

Just to show some context, I started writing notes in reply to your
previous email.  These are my attempts only, - I now stashed all
these changes into temporary/wip branches, to be reviewed later
when/if I'll have some time for this.

Thanks,

/mjt


Not picking up to 10.0 (but picked for 11.1 & 11.2)
   30657fca176 target/riscv/kvm: Handle SBI console backend failures
due to missing in 10.0
   1b21518f731 char: rename CharBackend->CharFrontend.
The back-port to 10.0 is stright-forward, but it becomes really
confusing there, - either rename the local variables (fe=>be) or
rename their type, or rename everything and adjust commit message,
or..  Hopefully not a big deal anyway.


Not picking up
   92c8d94b203 hw/riscv/virt: only describe PLIC contexts that exist
because it uses new riscv_cpu_has_supervisor_mode().  Not sure if it's
okay to pick e92368b216f too, without other changes in there, though
e92368b216f itself is trivial.  Also not picking it up especially to
10.0 due to missing
   b3b4a424e2b hw/riscv: add create_fdt_plic() helper
which makes the back-port messy


Not picking up to 10.0 (but picked tor 11.1 & 11.2)
   65c4fe203d2 target/riscv: Apply pointer masking to SSPUSH/SSPOPCHK addresses
because 10.0 lacks
   6ba16ebfacc target/riscv: Fix size of ssp
and multiple other changes of the "Fix size of *" series.  For 11.1 & 11.2,
also picked up
   c2e4ab66980 target/riscv: Factor out pointer-masking address adjustment


Picked up to 11.2 (not needed before)
   987ff194408 hw/riscv/server_platform_ref: fix UART baud rate
with minor context fixup for
   e59aa13ef82 hw/riscv: allow machines to set 'hpm-counters' for riscv-iommu-sys
and for 10.0, with context fixup for
   221e96cb7ae hw/riscv/virt.c: enforce s->memmap use in machine_init()
Also picked up the previous commit,
   5d30da5ebf hw/riscv: make UART FDT helper consider baud rate
which is required for this one.

