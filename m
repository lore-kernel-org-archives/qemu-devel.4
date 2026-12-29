Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5249606A31F
	for <qemu-devel@archiver.kernel.org>; Tue, 29 Dec 2026 22:06:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mailo.com header.i=@mailo.com header.a=rsa-sha256 header.s=mailo header.b=nEvib2p6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xifKO-0003f4-Cg; Tue, 29 Dec 2026 17:05:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifKM-0003do-1R
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:05:54 -0500
Received: from msg-1.mailo.com ([213.182.54.11] helo=mailo.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@mailo.com>) id 1xifKJ-0000Xk-JA
 for qemu-devel@nongnu.org; Tue, 29 Dec 2026 17:05:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailo.com; s=mailo;
 t=1798581939; bh=908IrVhm2hIkLZmtg31l5kUiJgvYOs+VDRvBPcIWqsY=;
 h=X-EA-Auth:Message-ID:Date:MIME-Version:Subject:To:Cc:References:
 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
 b=nEvib2p66oekfl9+xmwBfjjECa6ZXBWZs5R+D5fakSUg2ssg75Gu856Jmqy7TSEOe
 BMVvaneFcNB7xHHBltqNEaWb98UhS/58enihP0G+eYU9uSlLlTBNtyIGb6Eqc/cSPr
 nM8FTZzeU4ZnYAkXj7yenb9EHG1TRolucL4Cl9q0=
Received: by be1-2.in.mailobj.net [192.168.91.12] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Tue, 29 Dec 2026 23:05:39 +0100 (CET)
X-EA-Auth: P9CDyxs3RKnCIz8qDFJtCg7mjKcRKIfUd4W9n6UKfpQrZ/MOZbmwEfQ6ax1zz2dWJC2GX8Fba7yGFQgzHS7OjQSUnycHl//q
Message-ID: <ec1258bc-f96f-4a35-8722-c42de74f3baf@mailo.com>
Date: Tue, 29 Dec 2026 23:05:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PULL 0/7] LSI53c895 HP-UX fixes
Content-Language: en-US
To: Helge Deller <deller@gmx.de>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@mailo.com>, Helge Deller <deller@kernel.org>, qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Alexander Bulekov <alxndr@bu.edu>,
 Stefan Hajnoczi <stefanha@redhat.com>, Fam Zheng <fam@euphon.net>,
 Paolo Bonzini <pbonzini@redhat.com>, Darren Kenny <darren.kenny@oracle.com>,
 Laurent Vivier <lvivier@redhat.com>
References: <20261229203750.48144-1-deller@kernel.org>
 <9731c425-0bb8-46a1-a09c-f9993a679008@mailo.com>
 <a1ef74b6-a2cc-4cd6-890d-dcf68f86d709@gmx.de>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@mailo.com>
In-Reply-To: <a1ef74b6-a2cc-4cd6-890d-dcf68f86d709@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=213.182.54.11; envelope-from=philmd@mailo.com;
 helo=mailo.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001,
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

On 29/12/26 22:55, Helge Deller wrote:
> Hi Philippe,
> 
> On 12/29/26 22:44, Philippe Mathieu-Daudé wrote:
>> On 29/12/26 21:37, Helge Deller wrote:
>>> From: Helge Deller <deller@gmx.de>
>>>
>>> The following changes since commit 
>>> 9e77297ebc3c0c8aeb1d29b3d8b57d846d6734e7:
>>>
>>>    Merge tag 'pull-tcg-20261229' of https://gitlab.com/rth7680/qemu 
>>> into staging (2026-12-29 22:54:47 +1100)
>>>
>>> are available in the Git repository at:
>>>
>>>    https://github.com/hdeller/qemu-hppa.git tags/lsi53c895-hpux- 
>>> fixes-pull-request
>>>
>>> for you to fetch changes up to fdb9d001deefc1529f7441680f94da1ac59ed3b9:
>>>
>>>    tests/qtest/lsi53c895a: Test SFBR, STIME1 and ISTAT0.SRST 
>>> (2026-12-29 21:30:44 +0100)
>>>
>>> ----------------------------------------------------------------
>>> lsi53c895 HP-UX fixes
>>>
>>> Two fixes for the lsi53c895 driver which were found while testing
>>> HP-UX and MPE on the parisc target.
>>
>> Sorry if I misunderstood, I thought you asked me to merge that
> Oh, sorry! We probably really misunderstood us.
> 
> I'm fine with any solution, either if you merge it through your tree,
> or if Richard or someone pulls it directly into upstream.
> 
>> (now merged so no need for that anymore).
> 
> Please let us be clear here.
> Do I understand you correctly now, that YOU merged it now into some of 
> your trees,
> so this (my) pull request can be ignored?

Yes, IIUC already committed in master as 0f7710768a89..be5a81d4a81d ;)

But better double-check.




