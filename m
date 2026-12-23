Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABB29606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Ig+B/cwU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgPx8-0006VU-Ej; Wed, 23 Dec 2026 12:16:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ernest.borowski.git@proton.me>)
 id 1xgPqP-0002Pl-Gs
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:09:46 -0500
Received: from mail-43167.protonmail.ch ([185.70.43.167])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ernest.borowski.git@proton.me>)
 id 1xgPqK-0000Wc-3W
 for qemu-devel@nongnu.org; Wed, 23 Dec 2026 12:09:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1798045764; x=1798304964;
 bh=B2HerTjR5t8Z+3CBbbuC7iXWgn09xe2zLGa7DRKXvHg=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=Ig+B/cwUuNt4GqeVySiwi/CKEjmgDoMFKLOrBSVoYoEYNJcoEjgxcIun/w8a8e06K
 9uvxF6jMPDcmOc3yBzs/hzZqz2oohEcKl2IZUpzRlaJEF7GxysNtEnaZyE4S3Mf261
 rtkgJdWcAJEUN6oACAxsCF1gVfclHi3Rfz2974dvx1J1l0BEkEOHCtI7xSYkNu0LgG
 614/xyVs7SvEekwUHsWwfY41WxdaRAi7jn4g+i9XayxMqpZtmrygjnz9k6sj9vJIaD
 QmPfh94irlGXMbAmQp/BrD+EiVt8WOkOeaOmbXjO0u/c4XzqMmq5TMlmrV5No3fOC6
 OzmpujGAEAipQ==
Date: Wed, 23 Dec 2026 17:09:15 +0000
To: luca.boccassi@gmail.com
From: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: qemu-devel@nongnu.org, qemu-block@nongnu.org,
 Stefan Hajnoczi <stefanha@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Fam Zheng <fam@euphon.net>, Kenneth Johansson <ken@kenjo.org>
Subject: Re: [PATCH] aio-posix: rearm io_uring watches when GLib is polling
Message-ID: <179804574420.4173445.3293211748755199993.b4-reply@b4>
In-Reply-To: <20261215101559.1887252-1-luca.boccassi@gmail.com>
References: <20261215101559.1887252-1-luca.boccassi@gmail.com>
Feedback-ID: 236360163:user:proton
X-Pm-Message-ID: 24b65ef4b9031b0e53606657e0a883b96a949bb2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.167;
 envelope-from=ernest.borowski.git@proton.me; helo=mail-43167.protonmail.ch
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Wed, 23 Dec 2026 12:16:27 -0500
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I tested this patch with hardware TPM passthrough and can confirm it
fixes the boot hang.

Tested setup:
- ThinkPad T14 Gen 6 (Core Ultra 5 235U), Nuvoton TPM 2.0,
  Linux 7.3.9-arch1-1, edk2-ovmf 202611-1
- QEMU 11.2.0 and master (096b0687e6)
- q35, OVMF with Secure Boot and SMM (OVMF_CODE.secboot.4m, as well as
  OVMF_CODE.4m with an existing variable store), tpm-crb / tpm-tis,
  -tpmdev passthrough on /dev/tpmrm0

Results:
- Without the patch: VM hangs during boot in 11/15 runs with the Secure
  Boot firmware (on both 11.2.0 and master);
  /aio-gsource/event/poll-rearm fails without the fix.
- With the patch: 0/15 hangs across all tested configurations;
  /aio-gsource/event/poll-rearm and the related AIO/thread-pool tests
  pass.

Tested-by: Ernest Borowski <ernest.borowski.git@proton.me>


