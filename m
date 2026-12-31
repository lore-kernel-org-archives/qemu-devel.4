Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4806606A31F
	for <qemu-devel@archiver.kernel.org>; Thu, 31 Dec 2026 02:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=vMOJ2B3t
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xj5Vi-0005PE-Os; Wed, 30 Dec 2026 21:03:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xj5VM-00059M-FQ
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 21:03:09 -0500
Received: from gate-dom.corpit.ru ([195.91.131.166])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>) id 1xj5VJ-0005KQ-L6
 for qemu-devel@nongnu.org; Wed, 30 Dec 2026 21:03:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1798682575; bh=cgtcaAkgdsuPownyLhl7U6WNxcX03j0vO3JxMkH/+Zc=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=vMOJ2B3tr5ZAtpiW9/S7R3GQeuDLSwtj/A0kr1awRcRJlnw2LJYyzcfXvXMAnt2eR
 uCSdWopyCAwLppo5HhT76yLudd7Xwoxd1iQcQ6fn8G9ls4hXRyzDbloTPrCyk0l7cf
 ozBjaC0mEVo0/AK+Pe2H8UJtOyBSH5Z6n7BWHDhlA1MzNXMMVLdq+jivARAVKUuiKv
 8OXhy71HFb3Ro0t2Mvfvfle1sre2tVVmDG6NfdyaOXzXFTibktf7olZh9YCD2V3Pja
 Xpu+KPhqpxKULFETVN+4o5uVviaMiukD9Y5d8bXqM4MvEZ+1iyREdJDj/lmJ/gTyek
 +pMy6pC/pFdcw==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id 837451F8473;
 Thu, 31 Dec 2026 05:02:55 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id 764F04822D7;
 Thu, 31 Dec 2026 05:02:55 +0300 (MSK)
Message-ID: <b2844cc6-9649-45fb-9d0a-e856dd8ff656@tls.msk.ru>
Date: Thu, 31 Dec 2026 05:02:55 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] linux-user: Fix msgrcv() testcase on sparc
To: Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Helge Deller <deller@gmx.de>, TAKANO Mitsuhiro <takano32@gmail.com>,
 =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
References: <20261229215808.52295-1-deller@kernel.org>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261229215808.52295-1-deller@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=195.91.131.166; envelope-from=mjt@tls.msk.ru;
 helo=gate-dom.corpit.ru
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 00:51, Helge Deller wrote:
> From: Helge Deller <deller@gmx.de>
> 
> On sparc msgrcv() calls the ipc() syscall with a very special encoding
> of the parameters. See the sparc_ipc() function in kernel for details.
> This patch fixes the testcase introduced by commit e7ac9cf0354b
> ("linux-user: do not write mtype when msgrcv fails").
> 
> Fixes: e7ac9cf0354b ("linux-user: do not write mtype when msgrcv fails")
> Signed-off-by: Helge Deller <deller@gmx.de>
> Cc: TAKANO Mitsuhiro <takano32@gmail.com>
> Cc: Michael Tokarev <mjt@tls.msk.ru>
> Cc: Alex Bennée <alex.bennee@linaro.org>

Reviewed-by: Michael Tokarev <mjt@tls.msk.ru>

Thanks!

