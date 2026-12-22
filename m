Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BB8606A31A
	for <qemu-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tls.msk.ru header.i=@tls.msk.ru header.a=rsa-sha256 header.s=202602 header.b=svIhbV+u
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xfxIy-00061A-QH; Tue, 22 Dec 2026 05:41:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfxIv-00060K-U7; Tue, 22 Dec 2026 05:41:14 -0500
Received: from isrv.corpit.ru ([212.248.84.144])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjt@tls.msk.ru>)
 id 1xfxIt-0003co-GP; Tue, 22 Dec 2026 05:41:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=tls.msk.ru; s=202602;
 t=1797936066; bh=DE3FDfneZWakhPUUE01Vv527eYxwdEhUlbMxLfbmlRk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=svIhbV+uW+yVmmEvzn8VB6/msbLE8n2ybF6NwC6BeCsXRrJvdiFnhUkSMfhpk3z13
 vljkjjj+UmkdDrRL3JHeeGVKZce9FgEDBvOZBO+OLx3nMO7TWte/AW49eBOAjZOn4v
 HaI+97i/NyIYzaB9fchZfNXOQ9QAHgY9wDecQc+iCX2TLrZb7I4eu4b7NQFY5qrgx+
 qRIvRCoJzCtukNBcQW8Mn7xMfjbkxU+ncaeS6pALB2bOm1WmqImZqL8ckj4WV1n2pG
 VZ2cplqdQFuyzSj8OZg7GJ6hMIScJHDMirwFSl8UDirb41vXhMa0AGL+kmHTDZLmU6
 Z3es8A53okbnA==
Received: from tsrv.corpit.ru (tsrv.tls.msk.ru [192.168.177.2])
 by isrv.corpit.ru (Postfix) with ESMTP id E1F971F24F7;
 Tue, 22 Dec 2026 13:41:06 +0300 (MSK)
Received: from [192.168.177.130] (mjt.wg.tls.msk.ru [192.168.177.130])
 by tsrv.corpit.ru (Postfix) with ESMTP id CFF0A47E36A;
 Tue, 22 Dec 2026 13:41:06 +0300 (MSK)
Message-ID: <dd65e552-f146-48e0-b147-db12e7ae582a@tls.msk.ru>
Date: Tue, 22 Dec 2026 13:41:06 +0300
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] nbd/server: Reject tls-authz without tls-creds
To: Eric Blake <eblake@redhat.com>, qemu-devel@nongnu.org
Cc: Kevin Wolf <kwolf@redhat.com>, Hanna Reitz <hreitz@redhat.com>,
 Vladimir Sementsov-Ogievskiy <vsementsov@yandex-team.ru>,
 "open list:Block layer core" <qemu-block@nongnu.org>,
 QEMU Stable <qemu-stable@nongnu.org>
References: <20261201220009.406226-2-eblake@redhat.com>
Content-Language: en-US, ru-RU
From: Michael Tokarev <mjt@tls.msk.ru>
In-Reply-To: <20261201220009.406226-2-eblake@redhat.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 00:59, Eric Blake wrote:
> qemu-nbd already rejects --tls-authz without --tls-creds on the
> command line. However, the QMP nbd-server-start command was silent
> when requesting tls-authz without tls-creds, even though
> authentication is only possible when coupled with a TLS handshake.
> Although this is only a configuration bug on the part of the user, it
> is worth being noisy about the inconsistent request.
> 
> Reported-by: Kathryn Walker
> Fixes: https://gitlab.com/qemu-project/qemu/-/work-items/5028

work_items, not work-items.

I'm picking this up for the stable qemu series too, for consistency.
Please let me know if I shouldn't.

Thanks,

/mjt

