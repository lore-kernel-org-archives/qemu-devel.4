Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BC06606A31A
	for <qemu-devel@archiver.kernel.org>; Wed, 23 Dec 2026 02:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m75n/xTE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xgBtA-0000uU-14; Tue, 22 Dec 2026 21:15:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sstabellini@kernel.org>)
 id 1xgBse-0000ll-C6
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 21:15:09 -0500
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <sstabellini@kernel.org>)
 id 1xgBsa-00067B-OS
 for qemu-devel@nongnu.org; Tue, 22 Dec 2026 21:15:03 -0500
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2B8A46154C;
 Wed, 23 Dec 2026 02:14:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0C9C1F000DB;
 Wed, 23 Dec 2026 02:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797992095;
 bh=W2wV/WVpeSRpCtWBh6/3SRsNADGn5nsZY6/gmQZIrZ4=;
 h=Date:From:To:cc:Subject:In-Reply-To:References;
 b=m75n/xTExFQtTnotxeA8SvGMprWQZBsSI7KcpgWPjCcOmDd9Czz7AhyWCR2iGG8Ow
 Ien/YT74fVjkA64KxtNsXIkhDXsUyO0n4FzzizIdu42j1pz14RmJ0hjiNcfeC6GB9U
 CGZliF1x4+CuOELbaBeQyEDxFYcwU8FdPp89ikXBmkbUcYqp321VrooYMFJE0I5xwZ
 50u/uoLPWPrsxJLX0AI8cH3XcG/CCrN7MHlvCpyLPG/w5Y2E4wtBEeRhdUyjL8MbRr
 xs3XKBivEGH0gUI44D85LmHaQh6HZ/Q+rl5+pKKj3ZE8V+34nYg/uQw4AxAbPrWU8D
 9KnpPUqRdn08A==
Date: Tue, 22 Dec 2026 18:14:54 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
cc: qemu-devel@nongnu.org, Stefano Stabellini <sstabellini@kernel.org>, 
 Markus Armbruster <armbru@redhat.com>, xen-devel@lists.xenproject.org, 
 Anthony PERARD <anthony@xenproject.org>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>
Subject: Re: [RFC PATCH] hw/xen: Remove dead xen_set_dynamic_sysbus()
In-Reply-To: <20261215213322.71121-1-philmd@oss.qualcomm.com>
Message-ID: <3269ccf2-acff-edc1-bc1b-ec556c4d7c2f@kernel.org>
References: <20261215213322.71121-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1967137287-1797992095=:287239"
Received-SPF: pass client-ip=2600:3c04:e001:324:0:1991:8:25;
 envelope-from=sstabellini@kernel.org; helo=tor.source.kernel.org
X-Spam_score_int: -54
X-Spam_score: -5.5
X-Spam_bar: -----
X-Spam_report: (-5.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1967137287-1797992095=:287239
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Tue, 15 Dec 2026, Philippe Mathieu-Daudé wrote:
> Since commit b1b68e1094af ("xen: Add only xen-sysdev to
> dynamic sysbus device list") xen_set_dynamic_sysbus()
> allows only TYPE_XENSYSDEV, and then with commit
> 74c505c6fde4 ("xen-sysdev: Remove user_creatable flag")
> that type can only be used internally by xen_be_init(),
> so the allow list entry is dead. No machine allowed
> TYPE_XENBACKEND either. Remove the function.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>
--8323329-1967137287-1797992095=:287239--

